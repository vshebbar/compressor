#define NDIVOL 11
C MEMBER NAME  FVHTXFR
      SUBROUTINE FVHTXFR(IND,VX,FX)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     VOLUME HEAT TRANSFER
C
C      09/13/84 (CJC) CONVERT TO NON-ITERATIVE CALCULATION PROCEDURE
C      04/21/86 (CJC) ALWAYS CALCULATE AND PREVENT DIVISION BY ZERO
C
#include "/home/edscan/src/ELEIIHCO"
      if (ind .gt. 10) then
         call vhtxfr(ind, vx, fx)
         return
      end if
      call hidden(ind, vx, fx, pi, ti, fi, nx, pd, td, fit, time,
     &   fsum, vol, fd, fi2, vti, vtd, vpi, vpd, vqi, vqd, popen, nvalv,
     &   zd, pdd(NDIVOL), ef(ind), fid)
      if (ncont .lt. nvalv) ncont = nvalv
      return
      end
      subroutine hidden(ind, vx, fx, pi, ti, fi, nx, pd, td, fit, time,
     &   fsum, vol, fd, fi2, vti, vtd, vpi, vpd, vqi, vqd, popen, nvalv,
     &   zd, pdis, xliq, fid, calcz)
      integer ind, nx(20,100), nvalv
      real*8 vx, fx
      real*8 pi(100), ti(100), fi(100), pd(100), td(100), fit(20,100),
     &   time, dhdt, trin, omass, dht, fsum(100,2), vol(100), fd(100),
     &   fi2(20), vti(20), vtd(20), vpi(20), vpd(20), vqi(20), vqd(20),
     &   popen(20), zd(100), pdis, xliq, fid(100)
      logical calcz(100)
      real*8 zv
      common /zvol/ zv(100)
#include "/home/svsrc/gaspro/eleifkbk"
      logical first, done, serch
      integer names(1)
      real fracs(1)
      integer ilv(100)
      real*8 cvl(100), tliq, pliq, sg
      data ilv/100*0/, cvl/100*0./, tliq/0./, pliq/0./, sg/0./
      data first/.true./
      data names/3/, fracs/1./
* handle lines without quench
      if (first) then
         call gasdeg('DUMMY', 'BWR', 'PRINT', 'MIX', 0, 0, 1, names,
     &      fracs)
         tliq = 138.8 + 459.69
         pliq = 330
         ilv(1) = 5
         cvl(1) = 20
         ilv(9) = 6
         cvl(9) = 57
         if (tliq .eq. 0.) then
            if (pliq .eq. 0.) pliq = pdis
            call pbubt
            tliq = t
         else
            t = tliq
            call tbubp
            if (pliq .lt. p) pliq    = p
*           if (pliq .lt. pdis) then
*              pliq = pdis
*              call ptrg
*           end if
         end if
         hliq    = h
         vliq    = v
         if (sg .eq. 0.) sg = 0.01834559 / vliq
         first = .false.
      end if
      if (ilv(ind) .eq. 0. .or. cvl(ind) .eq. 0.) then
         call vhtxfr(ind, vx, fx)
         return
      end if
      call drygas(.true.) ! main inlet stream should be vapor
      p          = pi(ind)
      t          = ti(ind)
      call ptrg
      call drygas(.false.)
      fcpt       = fx * h
      sfcpt      = 0.
*     add in proportionate liquid flow
      il = ilv(ind)
      if (pliq .gt. pd(ind)) then
         q = popen(il) * cvl(ind) * sqrt((pliq - pd(ind)) / sg) ! flow in gallons/min
      else
         q = 0
      endif
      fliq = q * 231. / 1728. / vliq ! convert from gpm to cfm to lb/min
*     fill in data for liquid valve
      fit(il,ind) = fliq
      nx(il,ind) = 199 ! mark as liquid line
      if (nvalv .lt. il) nvalv = il
      fi2(il) = fit(il,ind)
      vti(il) = TLIQ
      vpi(il) = pliq
      vqi(il) = fi2(il) * vliq
      vpd(il) = pd(ind)
      p = pliq
      h = hliq
      call phrg
      p = vpd(il)
      if (p .le. 0.) p = pi(ind)
      call phrg
      vpd(il) = p
      vqd(il) = fi2(il) * v
      vtd(il) = t
      call drygas(.true.) ! sidestreams and recycle should be all vapor
      do i = 1,20
         if (nx(i,ind) .gt. 0) then
            if (fit(i,ind) .gt. 0.) then
               if (nx(i,ind) .le. 100) then
                  p = pi(nx(i,ind))
                  t = td(nx(i,ind))
                  if (p .eq. 0. .or. t .eq. 0.) then
                     p = pi(ind)
                     t = ti(ind)
                  end if
                  call ptrg
               else
                  h = hliq
               end if
               sfcpt = sfcpt + fit(i,ind) * h
            end if
         end if
      end do
      call drygas(.false.)
      if (time .ne. 0. .and. vol(ind) .ne. 0.) then
         xmass      = TRIN(IND, (FX+FSUM(IND,1))/60d0, 0D0)
         OMASS      = TRIN(IND, (FX+FSUM(IND,1)-FD(IND))/60d0, 0D0)
         DHDT       = (FCPT + SFCPT) / 60d0
         DHT        = TRIN(IND+100,DHDT,0D0)
         p          = pd(ind)
         pv         = p * vol(ind) * 144. / (omass * 778.1693)
         u          = (dht - (xmass - omass) * pv) / xmass
         h          = u + pv
         call phrg
         if (xm .lt. 1.) then
            call pdewt
         end if
         tout       = t
         DHDT       = (FCPT + SFCPT - FD(IND) * h) / 60d0
         DHT        = TRIN(IND+100,DHDT,0D0)
         u          = dht / omass
         if (h .ne. u + pv) then
            h          = u + pv
            call phrg
            if (abs(tout - t) .gt. 0.01) then
               print *, ind, pd(ind), tout, t
               stop 998
            end if
         end if
         TD(IND)    = t
      else
         TD(IND) = TI(IND)
         FT         = FX + FSUM(IND,1)
         IF (FT.NE.0. .AND. FCPT+SFCPT.NE.0.) then
            h = (fcpt + sfcpt) / ft
            p = pd(ind)
            call phrg
            td(ind) = t
         end if
         p          = pd(ind)
         t          = td(ind)
         call ptrg
         zd(ind)    = zm
         calcz(ind) = .false.
         OMASS      = VOL(IND) / v
         DUMMY      = TRIN(IND, 0D0, OMASS)
         u          = h - p * v * 144. / 778.1693
         DHT        = TRIN(IND+100,0D0,OMASS*u)
      end if
      zv(ind)    = zm
      xliq       = 1. - xm
      return
      END
      real*8 function sqcont(indc, indm, setpt)
C
C     simplified quench controller
C
C  INPUT---
C     INDC - QUENCH CONTROLLER/VALVE NUMBER
C     INDM - COMPONENT WHOSE INLET TEMP IS MEASURED (IF > 0)
C            HOT GAS RECYCLE VALVE NUMBER FOR MIX TEMP CALC (IF < 0)
C     SETPT - TEMPERATURE SETPOINT
      implicit real*8 (a-h,o-z)
#include "/home/edscan/src/ELEIIHCO"
      if (indm .ge. 0) then
         tm = ti(indm)
      else
         if (fi2(-indm) + fi2(indc) .gt. 0.) then
            fr = fi2(-indm)
            if (vti(-indm) .ne. 0. .and. fr .eq. 0.) fr = 1e-8
            tm = tmix(vpi(-indm), vti(-indm), fr,
     &         vpi(indc), vti(indc), fi2(indc), vpd(indc))
         else
            tm = vti(-indm)
         end if
         setp(-indm) = tm
      end if
      vic = 0.
      setp(indc) = setpt
      rangl(indc)= 460 + 32. - 180.
      rangh(indc)= 460 + 32. + 180.
      out        = pidc(indc, setp(indc), tm, vic)
      sqcont     = timcc(400+indc, out, tauv(indc))
      return
      end
      real*8 function tmix(p1, t1, f1, p2, t2, f2, pf)
      real*8 p1, t1, f1, p2, t2, f2, pf
#include "/home/svsrc/gaspro/eleifkbk"
      if (f2 .eq. 0.) then
         tmix = t1
      else
         p = p1
         t = t1
         call ptrg
         h1 = h
         p = p2
         t = t2
         call ptrg
         h2 = h
         h = (f1 * h1 + f2 * h2) / (f1 + f2)
         p = pf
         call phrg
         tmix = t
      end if
      return
      end
      real*8 function tcalc(px, hx)
      real*8 px, hx
#include "/home/svsrc/gaspro/eleifkbk"
      p = px
      h = hx
      call phrg
      tcalc = t
      return
      end
