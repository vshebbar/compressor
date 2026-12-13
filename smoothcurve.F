	implicit real*8 (a-h,o-z)
	character*1024 fname

	call plots(0, 0, 8)
	call stack(11., 8.5, 1., 1.)

	iarg = 1
	call getarg( iarg, fname )
	if (fname(1:1) .eq. ' ') then
		print *, 'Enter map file name'
		read (5, 10) fname
		call plotit(fname)
	else
		do while (fname(1:1) .ne. ' ')
			call plotit(fname)
			iarg = iarg + 1
			call getarg( iarg, fname)
		end do
	end if
	call estack
	call plot(0., 0., 999)
	stop
10	format ( a )
	end

	subroutine plotit(fname)
	character*(*) fname
	real*8 dat(1020)

	open (5, file=fname, status='old', form='formatted')
	read (5, *) qdes, rpmdes, hddes, wkdes, dat
	open (5, FILE='/dev/tty', form='formatted')
	nc = nlen$a(fname, len(fname))
	if (wkdes .lt. hddes) then
		call pfamc2(dat, fname, nc, 'ICFM', 4, 'RPM', 3, 'HD', 4, 'EFF', 3, 1)
		call eff2wk(dat)
	end if
	call pfamc2(dat, fname, nc, 'ICFM', 4, 'RPM', 3, 'HD', 4, 'WRK', 3, 1)
	return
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
C MEMBER NAME  PFAMC2
      SUBROUTINE PFAMC2(DAT,T,NT,XT,NXT,YT,NYT,ZT,NZT,WT,NWT,NYD)
C
C     PLOT A FAMC2 FAMILY OF CURVES
C
      REAL*8 DAT(1)
      INTEGER NT,NXT,NYT,NZT,NWT,NYD
CCC      LOGICAL*1 T(NT),XT(NXT),YT(NYT),ZT(NZT),WT(NWT)
      CHARACTER*(*) T(1),XT(1),YT(1),ZT(1),WT(1)
C
      REAL X,Z,W,XS(4),ZS(4),WS(4),XP(32),ZP(32),WP(32)
      INTEGER NY,IY,NX,IX,ID
C
      NY = DAT(1)
      ID = 3
      DO 30 IY = 1,NY
        NX = DAT(ID)
        DO 20 IX = 1,NX
          X = DAT(ID+IX)
          Z = DAT(ID+IX+NX)
          W = DAT(ID+IX+2*NX)
          IF(IX.EQ.1 .AND. IY.EQ.1) GO TO 10
            XS(1) = AMIN1(XS(1),X)
            XS(2) = AMAX1(XS(2),X)
            ZS(1) = AMIN1(ZS(1),Z)
            ZS(2) = AMAX1(ZS(2),Z)
            WS(1) = AMIN1(WS(1),W)
            WS(2) = AMAX1(WS(2),W)
          GO TO 20
   10       XS(1) = X
            XS(2) = X
            ZS(1) = Z
            ZS(2) = Z
            WS(1) = W
            WS(2) = W
   20   CONTINUE
   30 ID = ID+2+3*NX
      CALL SCALE(XS,7.5,2,1)
      CALL SCALE(ZS,5.,2,1)
      CALL SCALE(WS,5.,2,1)
      call newpen(3)
      CALL STACK(8.5,11.,.5,.5)
      call newpen(1)
      CALL AXIS(0.,0.,XT,-NXT,7.,0.,XS(3),XS(4))
      CALL AXIS(0.,0.,ZT,NZT,4.,90.,ZS(3),ZS(4))
      CALL AXIS(0.,5.,WT,NWT,4.,90.,WS(3),WS(4))
      call newpen(3)
      CALL SYMBOL(0.,10.35,.105,T,0.,NT)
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
  110   CONTINUE
        XP(NX+1) = XS(3)
        XP(NX+2) = XS(4)
        ZP(NX+1) = ZS(3)
        ZP(NX+2) = ZS(4)
        WP(NX+1) = WS(3)-5.*WS(4)
        WP(NX+2) = WS(4)
        CALL fLINE(XP,ZP,-NX,1,1,IY-1)
        CALL fLINE(XP,WP,-NX,1,1,IY-1)
  120 ID = ID+2+3*NX
      call newpen(1)
      CALL GRID(0.,0.,.5,.5,15,20)
      RETURN
      END
