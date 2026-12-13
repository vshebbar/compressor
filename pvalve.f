C MEMBER NAME  PVALVE
      SUBROUTINE PVALVE(IND,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PROCESS VALVE PRESSURE CALCULATION BASED ON FLOW PARAMETER
C
#include "ELEIIHCO"
      DIMENSION FPMAX(100),AREAV(100),PRFAC(100)
      LOC1       = IND
      LOC2       = IND + 100
      LOC3       = IND + 200
      IF(.NOT.DESGN(IND)) GO TO 100
      VOL(IND)   = 0.
      CALL SETIN(IND)
      FPMAX(IND) = ((2./(DK(IND)+1.))**((DK(IND)+1.)/(2.*(DK(IND)-1.)))
     .           *DSQRT(DK(IND)*GC/(RD(IND)*ZID(IND))))
      FP         = DSQRT((2.*DK(IND)*GC/ZID(IND)/RD(IND)/(DK(IND)-1.))
     .             *(PRD(IND)**(2./DK(IND))-PRD(IND)**((DK(IND)+1.)/
     .             DK(IND))))
      PRFAC(IND) =(2./(DK(IND)+1.))**(DK(IND)/(DK(IND)-1.))
      IF(PRD(IND).LE.PRFAC(IND)) FP = FPMAX(IND)
      AREAV(IND) = FID(IND)*DSQRT(TID(IND))/FP/PID(IND)/S/SQF
      DESGN(IND) = .FALSE.
  100 CALL BLOCIN(IND)
      IF(FI(NCO(NSYS)).LE.0.) GOTO 110
      IF(TIME.EQ.0. .AND. FI(NCO(NSYS)).EQ.FSUM(NCO(NSYS),2)
     . .AND. IND.EQ.INCO(NSYS)) FGES(NSYS) = FSUM(NCO(NSYS),2)
  110 IF(IND.EQ.INCO(NSYS)) FI(IND)=FGES(NSYS)
      IF(IND.GT.INCO(NSYS)) FI(IND)=FD(IND-1)
      IF(IND.EQ.INCO(NSYS)) QI(IND) = FI(IND)*VI(IND)
      FD(IND) = FI(IND)
      if (ccv(ind) .eq. 0. .or. cc1(ind) .eq. 0.) then
      IF(R(IND).EQ.RD(IND).AND..NOT.CALCZ(IND)) GO TO 200
      FPMAX(IND) =((2./(XK(IND)+1.))**((XK(IND)+1.)/(2.*(XK(IND)-1.))))
     .            *DSQRT(XK(IND)*GC/(R(IND)*ZI(IND)))
      PRFAC(IND) =(2./(XK(IND)+1.))**(XK(IND)/(XK(IND)-1.))
  200 AREA       = PAREAC(INDC)*AREAV(IND)
      AREA       = DMAX1(1D-2,AREA)
      FPR        = FI(IND)*DSQRT(TI(IND))/AREA/PI(IND)/S/SQF/FPMAX(IND)
      PRV        = FPRM2(LOC1,LOC2,LOC3,FPR,XK(IND))
      PRV        = DMAX1(PRV,PRFAC(IND))
      PD(IND)    = PRV*PI(IND)
	  pr(ind)    = prv
      else
* use Cv and C1 to calculate flow
         c2      = .4880993836430255 + xk(ind) * (.4821640129135491 +
     &      xk(ind) * -.08292692272501634)

         q = qi(ind)
         scfh = qi(ind) * (pi(ind) * 520. * 1 * 60) /
     &      (14.7 * ti(ind) * zi(ind))
         xcv = ccv(ind) * pareac(indc)
		 if (xcv .le. 1e-9) xcv = 1e-9
         sx = scfh / (cc1(ind) * c2 * xcv * pi(ind) *
     &      sqrt(520. * 28.97 / (wg(ind) * ti(ind) * zi(ind))))
         if (sx .le. 1) then
            x = asin(sx)
         else
            x = 1.5708 + 1e3 * (sx - 1)
         end if
         delp(ind) = pi(ind) * ((x * c2 * cc1(ind)) / 59.64) ** 2
         pd(ind) = pi(ind) - delp(ind)
         if (pd(ind) .lt. 0.1) then
            pd(ind) = 0.1
            delp(ind) = pi(ind) - pd(ind)
         end if
		 pr(ind) = pd(ind) / pi(ind)
      end if
      TD(IND)    = TI(IND)
      IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/PD(IND)/SQF
      QD(IND)    = VD(IND)*FD(IND)
      CALL TAUCAL(IND)
      RETURN
      END
