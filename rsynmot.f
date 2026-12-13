C MEMBER NAME  RSYNMOT
      SUBROUTINE RSYNMOT(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SYNCHRONOUS MOTOR with induction (startup) capability
C
C  INPUT---
C     IND - COMPONENT NUMBER
#include "/home/edscan/src/ELEIIHCO"
      REAL*8 LOSS
      COMMON /IOUT/ IOUT
      REAL*8 DAT(1020,20)
      INTEGER IND,NDAT   ,IDAT(100)
      real*4 stdmot(30)
      DATA        NDAT/0/,IDAT    /100*0/
      data stdmot/
     &   0.000, 0.100, 0.200, 0.300, 0.400, 0.500, 0.600, 0.700,
     &          0.750, 0.800, 0.850, 0.900, 0.950, 0.985, 1.000,
     &   0.791, 0.796, 0.805, 0.812, 0.817, 0.817, 0.810, 0.791,
     &          0.780, 0.754, 0.714, 0.658, 0.558, 0.463, 0.460/
      IF (DESGN(IND)) then
         IF (IDAT(IND) .le. 0) then
            NDAT = NDAT + 1
            IDAT(IND) = NDAT
            CALL REDAT(DAT(1,NDAT))
            if (dat(1,ndat) .eq. 0) then
               write (iout, 900) ind
               dat(1,ndat) = 15
               do i = 1,15
                  dat(i+1,ndat) = stdmot(i)
                  dat(i+16,ndat) = stdmot(i+15)
               end do
            end if
         end if
         DESGN(IND) = .TRUE.
      end if
C ADJUST HORSEPOWER FOR BRG & WINDAGE LOSSES
      arpmd    = abs(rpmd(ind))
      LOSS     = BRGL(IND)*(RPM(IND)/arpmd)**2+
     .           WIND(IND)*(RPM(IND)/arpmd)**3
      if (rpmd(ind) .lt. 0.) then ! in induction (startup) mode
         X$ = RPM(IND) / arpmd
         if (x$ .lt. 1. .or. time .eq. 0.) then
            if (dat(1,idat(ind)) .gt. 2) then
               TORR = UNIVC(IND,DAT(1,IDAT(IND)),X$)
            else
               torr = famc(ind, dat(1,idat(ind)), x$, 0.01 * pi(ind)) ! use pi to indicate voltage %
            end if
            TOR(IND) = TORR * GHPD(IND) * BH / (2 * PY * arpmd)
            GHP(IND) = TOR(IND) *2 * PY * RPM(IND) / BH - loss
            RETURN
         end if
         rpmd(ind) = arpmd
      end if
      if (ghpd(ind) .ne. 0 .and. xstg(ind) .ne. 0) then
         if (time .eq. 0) then ! dynams will calculate GHP for the synchronous motor
C IF MOTOR IS NOT TRIPPED, CALCULATE POWER REQUIRED FROM IT
            ghp(ind) = 0.
            PWRREQ   = 0.
            DO I = 1,NPART
               IF(ISHAFT(I).eq.ISHAFT(IND)) then
                  PWRREQ = PWRREQ + GHP(I)
                  rpm(i) = arpmd
               end if
            end do
            GHP(IND) = -PWRREQ
         end if
      else
         ghp(ind) = -ghpd(ind) - loss
      end if
      TOR(IND) = BH * GHP(IND) / (2. * PY * RPM(IND))
      PR(IND) = LOSS + GHP(IND)
      RETURN
  900 format(' WARNING: Using standard motor curve for component ', i3)
      END
