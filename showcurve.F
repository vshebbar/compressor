	implicit real*8 (a-h,o-z)
	character*1024 fname
	integer pcal

	call plots(0, 0, 8)
	call stack(11., 8.5, 1., 1.)

	iarg = 1
	pcal = 0
	ictl = 0
	call getarg( iarg, fname )
	if (fname(1:1) .eq. ' ') then
		print *, 'Enter map file name'
		read (5, 10) fname
		call plotit(fname, pcal, ictl)
	else
		do while (fname(1:1) .ne. ' ')
			if (fname .eq. '-pcal') then
				pcal = 1
			else if (fname .eq. '-nogrid') then
				ictl = and(ictl, -2) + 1
			else if (fname .eq. '-grid') then
				ictl = and(ictl, -2)
			else if (fname .eq. '-wkonly') then
				ictl = and(ictl, -7) + 2
			else if (fname .eq. '-efonly') then
				ictl = and(ictl, -7) + 4
			else if (fname .eq. '-both') then
				ictl = and(ictl, -7)
			else
				call plotit(fname, pcal, ictl)
			end if
			iarg = iarg + 1
			call getarg( iarg, fname)
		end do
	end if
	call estack
	call plot(0., 0., 999)
	stop
10	format ( a )
	end

	subroutine plotit(fname, pcal, ictl)
	character*(*) fname
	integer pcal
	real*8 dat(1020)
	character*80 title

	open (5, file=fname, status='old', form='formatted')
*	read (5, *) qcal, rpmcal, hdcal, wkcal, dat
	read (5, fmt='(a)') title
	title(80:80) = '/'
	qmin = 0
	qmax = 0
	wkmin = 0
	wkmax = 0
	read (title, *) qcal, rpmcal, hdcal, wkcal, qmin, qmax, wkmin, wkmax
	read (5, *) dat
	open (5, FILE='/dev/tty', form='formatted')
	nc = nlen$a(fname, len(fname))
	if (nc .gt. 80) nc = 80
	write (6, 10) fname(1:nc)
	read (5, 20) title
	if (title(1:1) .eq. ' ') title = fname
	nc = nlen$a(title, len(title))
	nogrid = and(ictl, 1)
	if (wkcal .lt. hdcal) then
		if (and(ictl, 2) .eq. 0) call pfamc2(dat, title, nc, 'ICFM', 4, 'RPM', 3, 'HD (ft-lb/lb)', 13, 'EFF', 3, 1, qcal, rpmcal, hdcal, wkcal, pcal, nogrid, qmin, qmax, 0., 0.)
		if (and(ictl, 4) .eq. 0) then
			call eff2wk(dat)
			call pfamc2(dat, title, nc, 'ICFM', 4, 'RPM', 3, 'HD (ft-lb/lb)', 13, 'WRK (ft-lb/lb)', 14, 1, qcal, rpmcal, hdcal, hdcal / wkcal, pcal, nogrid, qmin, qmax, wkmin, wkmax)
		end if
	else
		if (and(ictl, 4) .eq. 0) call pfamc2(dat, title, nc, 'ICFM', 4, 'RPM', 3, 'HD (ft-lb/lb)', 13, 'WRK (ft-lb/lb)', 14, 1, qcal, rpmcal, hdcal, wkcal, pcal, nogrid, qmin, qmax, wkmin, wkmax)
		if (and(ictl, 2) .eq. 0) then
			call wk2eff(dat)
			call pfamc2(dat, title, nc, 'ICFM', 4, 'RPM', 3, 'HD (ft-lb/lb)', 13, 'EFF', 3, 1, qcal, rpmcal, hdcal, hdcal / wkcal, pcal, nogrid, qmin, qmax, 0., 0.)
		end if
	end if
	call view
	return
10	format ( ' Enter title for plot (default is "', a, '")' )
20	format ( a )
	end
	subroutine eff2wk(dat)
	real*8 dat(1020)
	ny = dat(1)
	i = 3
	do iy = 1,ny
		nx = dat(i)
		do ix = 1,nx
			if (dat(i+ix+2*nx) .ne. 0.) then
				wk = dat(i+ix+nx) / dat(i+ix+2*nx)
			end if
			dat(i+ix+2*nx) = wk
		end do
		i = i + 2 + 3 * nx
	end do
	return
	end
	subroutine wk2eff(dat)
	real*8 dat(1020)
	ny = dat(1)
	i = 3
	do iy = 1,ny
		nx = dat(i)
		do ix = 1,nx
			dat(i+ix+2*nx) = dat(i+ix+nx) / dat(i+ix+2*nx)
		end do
		i = i + 2 + 3 * nx
	end do
	return
	end
C MEMBER NAME  PFAMC2
      SUBROUTINE PFAMC2(DAT,T,NT,XT,NXT,YT,NYT,ZT,NZT,WT,NWT,NYD,
     &   xcal, ycal, zcal, wcal, pcal, nogrid, xmin, xmax, wmin,
     &   wmax)
C
C     PLOT A FAMC2 FAMILY OF CURVES
C
      REAL*8 DAT(1)
      INTEGER NT,NXT,NYT,NZT,NWT,NYD
CCC      LOGICAL*1 T(NT),XT(NXT),YT(NYT),ZT(NZT),WT(NWT)
      CHARACTER*(*) T(1),XT(1),YT(1),ZT(1),WT(1)
C
      REAL X,Z,W,XS(4),ZS(4),WS(4),XP(64),ZP(64),WP(64)
      INTEGER NY,IY,NX,IX,ID
      integer pcal
      character*8 date1, time1
      character*19 isodate

      call date(date1)
      call time(time1)
      isodate = '20' // date1(7:8) // '-' // date1(1:2) // '-' //
     &   date1(4:5) // ':' // time1
C
      NY = DAT(1)
      ID = 3
      xs(1) = xcal
      xs(2) = xcal
      zs(1) = zcal
      zs(2) = zcal
      ws(1) = wcal
      ws(2) = wcal
      DO 30 IY = 1,NY
        NX = DAT(ID)
        DO 20 IX = 1,NX
          X = DAT(ID+IX)
          Z = DAT(ID+IX+NX)
          W = DAT(ID+IX+2*NX)
          if (z .lt. 0.) then
             z = 0.
*            dat(id+ix+nx) = 0
          end if
          if (w .lt. 0.) then
             w = 0.
*            dat(id+ix+2*nx) = 0
          end if
*         IF(IX.EQ.1 .AND. IY.EQ.1) GO TO 10
            XS(1) = AMIN1(XS(1),X)
            XS(2) = AMAX1(XS(2),X)
            ZS(1) = AMIN1(ZS(1),Z)
            ZS(2) = AMAX1(ZS(2),Z)
            WS(1) = AMIN1(WS(1),W)
            WS(2) = AMAX1(WS(2),W)
*         GO TO 20
*  10       XS(1) = X
*           XS(2) = X
*           ZS(1) = Z
*           ZS(2) = Z
*           WS(1) = W
*           WS(2) = W
   20   CONTINUE
   30 ID = ID+2+3*NX
      if (xmin .ne. 0) xs(1) = xmin
      if (xmax .ne. 0) xs(2) = xmax
      if (wmin .ne. 0) ws(1) = wmin
      if (wmax .ne. 0) ws(2) = wmax
      CALL SCALE(XS,7.5,2,1)
      CALL SCALE(ZS,5.,2,1)
      CALL SCALE(WS,5.,2,1)
      call newpen(3)
      CALL STACK(8.5,11.,.5,.5)
      call newpen(1)
      CALL AXIS(0.,0.,XT,-NXT,7.,0.,XS(3),XS(4))
      CALL AXIS(0.,0.,ZT,NZT,4.,90.,ZS(3),ZS(4))
      CALL AXIS(0.,5.,WT,NWT,4.,90.,WS(3),WS(4))
      if (nogrid .eq. 0.) CALL GRID(0.,0.,.5,.5,15,20)
      call newpen(3)
      CALL SYMBOL(0.,10.35,.105,T,0.,NT)
      call symbol(0.,-.5,.105,isodate,0.,19)
      CALL SYMBOL(0.,10.195,.105,YT,0.,NYT)
      CALL SYMBOL(0.,10.045,.105,'SYMBOL',0.,6)
      ID = 3
      DO 120 IY = 1,NY
        Y = DAT(ID-1)
        CALL NUMBER(.1+.75*FLOAT(IY),10.195,.105,Y,0.,NYD)
        CALL SYMBOL(.15+.75*FLOAT(IY),10.1,.105,IY-1,0.,-1)
        NX = DAT(ID)
        DO 110 IX = 1,NX
          XP(IX) = DAT(ID+IX)
          ZP(IX) = DAT(ID+IX+NX)
          WP(IX) = DAT(ID+IX+2*NX)
          if (wp(ix) .lt. 0.) then
            xp(ix) = xp(ix-1)
            zp(ix) = zp(ix-1)
            wp(ix) = wp(ix-1)
          end if
  110   CONTINUE
        XP(NX+1) = XS(3)
        XP(NX+2) = XS(4)
        ZP(NX+1) = ZS(3)
        ZP(NX+2) = ZS(4)
        WP(NX+1) = WS(3)-5.*WS(4)
        WP(NX+2) = WS(4)
        CALL LINE(XP,ZP,NX,1,1,IY-1)
        CALL LINE(XP,WP,NX,1,1,IY-1)
  120 ID = ID+2+3*NX
      call newpen(1)
      if (pcal .ne. 0.) then
         px = (xcal - xs(3)) / xs(4)
         py = (zcal - zs(3)) / zs(4)
         call calpt(px, py, 0.25, ycal, .105, nyd)
         py = (wcal - ws(3)) / ws(4) + 5.
         call calpt(px, py, 0.25, ycal, .105, nyd)
      end if
      call plot(7.5, 10., 3)
      call plot(7.5, 10., 2)
      RETURN
      END
      subroutine calpt(px, py, size, ycal, ht, nyd)
      real px, py, size, ycal, ht
      integer nyd
      call plot(px-size, py, 3)
      call plot(px+size, py, 2)
      call plot(px, py-size, 2)
      call plot(px, py+size, 2)
      call plot(px, py-size, 2)
      call plot(px-size, py, 2)
      call plot(px, py+size, 2)
      call plot(px+size, py, 2)
      call number(px+size+0.5*ht, py-0.5*ht, ht, ycal, 0., nyd)
      return
      end
