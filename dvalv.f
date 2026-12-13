C MEMBER NAME  DVALV
      SUBROUTINE DVALV(IND,INDC,FX,TX,PX)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PROCESS VALVE FLOW RATE CALCULATION
C
C  INPUT---
C     IND    - COMPONENT NUMBER OF VALVE
C     INDC   - CONTROLLER NUMBER FOR VALVE
C     TX     - INLET TEMPERATURE (DEG R)
C     PX     - INLET PRESSURE (PSIA)
C  OUTPUT---
C     FX     - MASS FLOW (LB/MIN)
#include "ELEIIHCO"
      DIMENSION FPMAX(100),AREAV(100)
      LOC1       = IND
      LOC2       = IND + 100
      LOC3       = IND + 200
      IF(.NOT.DESGN(IND)) GO TO 100
      FPMAX(IND) = ((2./(DK(IND)+1.))**((DK(IND)+1.)/(2.*(DK(IND)-1.)))
     .           *DSQRT(DK(IND)*GC/(RD(IND)*ZID(IND))))
      FP         = FPARM(LOC1,LOC2,LOC3,PRD(IND),DK(IND))*FPMAX(IND)
      AREAV(IND) = FID(IND)*DSQRT(TID(IND))/FP/PID(IND)/S/SQF
      IF(DESGN(IND)) RETURN
  100 IF(R(IND).EQ.RD(IND).AND..NOT.CALCZ(IND)) GO TO 200
      FPMAX(IND) =((2./(XK(IND)+1.))**((XK(IND)+1.)/(2.*(XK(IND)-1.))))
     .           *DSQRT(XK(IND)*GC/(R(IND)*ZI(IND)))
  200 continue
      if (indc .gt. 0) then
         parea = pareac(indc)
      else
         parea = cv(ind)
      end if
      if (pr(ind) .ge. 1.0 .or. parea .le. 0.) then
         fx      = 0.
      else if (ccv(ind) .ne. 0. .and. cc1(ind) .ne. 0.) then
* use Cv and C1 to calculate flow
         c2      = .4880993836430255 + xk(ind) * (.4821640129135491 +
     &      xk(ind) * -.08292692272501634)
         x = 59.64 / (cc1(ind) * c2) * sqrt(1. - pr(ind))
         if (x .gt. 1.5708) then
            sx   = 1.
         else
            sx   = sin(x)
         end if
         xcv = ccv(ind) * parea
         scfh    = sqrt(520. * 28.97 / (wg(ind) * tx)) * cc1(ind) *
     &      c2 * xcv * px * sx
         zv      = zd(ind)
         if(calcz(ind)) zv=zcalc(px/pc(ind),tx/ct(ind))
         q       = scfh * (14.7 * tx * zv) / (px * 520 * 1 * 60)
         vv      = zv*r(ind)*tx/(px*sqf)
         fx      = q / vv
      else
         AREA       = PAREA*AREAV(IND)
CCC      PD(IND)    = PR(IND)*PX
         FP         = FPARM(LOC1,LOC2,LOC3,PR(IND),XK(IND))*FPMAX(IND)
         FX         = FP*AREA*PX*S*SQF/DSQRT(TX)
      end if
      RETURN
      END
