C MEMBER NAME  INVOLM
      SUBROUTINE INVOLM(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     INLET VOLUME
C
      LOGICAL DUMMY,SSERCH,SERCH,FCFL,SDL,first
#include "/home/edscan/src/ELEIIHCO"
      REAL*8 VMIC(100)
      DATA VMIC     /100*0./
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DESGN(IND) =.FALSE.
  100 CALL BLOCIN(IND)
      SDL = JCON(NSYS).EQ.5 .OR. JCON(NSYS).EQ.6
      IF(VOL(IND).LE.1.) VOL(IND)=1.0
      FCFL       =.FALSE.
      IF(TIME.EQ.0.) TD(IND) = TI(IND)
      IF(TIME.EQ.0.) PD(IND) = PI(IND)
      IF(TIME.EQ.0.AND.PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
C NO LONGER AUTO-ITERATION at steady-state FOR SIDELOAD TYPE CONFIGURATION
      if (time .eq. 0.) then
         first      = .true.
      else
         pturb      =.005*pd(ind)
         if (sdl .and. time .eq. 0.) then
            dummy   = sserch(82,7,3,imax,pturb)
         else
            dummy   = sserch(82,15,3,imax,pturb)
         end if
      end if
C FOLI IS FIXED FOR SIDELOAD TYPE CONFIGURATION
      IF(.NOT. SDL .AND. TIME.EQ.0.)
     . FOLI(IND)=DMAX1(FGES(NSYS)-FSUM(IND,1),0D0)
      IF(SDL .and. time .eq. 0.) FOLI(IND) = FEX(IND)
      IF(CV(IND).EQ.0) FOLI(IND)=.0
      IF(.NOT. SDL) GO TO 190
C FIX FGES FOR SIDELOAD CONFIGURATION
      IF(TIME.EQ.0.) FGES(NSYS) = FOLI(IND) + FSUM(IND,1)
C CALCULATE INLET CONDITIONS
  180 if (dh(ind) .ge. 0.) then ! dh >= 0 specifies superheat in degrees; dh < 0 is -1 * temperature
         ACF = .1524
         TI(IND)   = TSAT(PI(IND)/PC(IND),CT(IND),ACF) + dh(ind)
      else
         ti(ind) = -dh(ind)
      end if
      IF(CALCZ(IND)) ZI(IND)=ZCALC(PI(IND)/PC(IND),TI(IND)/CT(IND))
      VI(IND)    = ZI(IND)*R(IND)*TI(IND)/(PI(IND)*SQF)
      if (foli(ind) .eq. 0.) pd(ind) = pi(ind)
  190 IF(TIME.EQ.0. .AND. FOLI(IND).GT..0)
     . PD(IND)=PI(IND)-DPDC(IND)*FOLI(IND)**2*VI(IND)/CV(IND)**2
      IF(PD(IND) .LT. .01) PD(IND) = .01
      IF(FOLI(IND).EQ..0.AND.TIME.EQ.0.) FGES(NSYS)=FSUM(IND,1)
      IF(FGES(NSYS).LT..0) FGES(NSYS) = .0
      FD(IND)    = FGES(NSYS)
  200 DELP(IND)  = PI(IND) - PD(IND)
      IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      IF(DELP(IND).LE.0.) DELP(IND)=0.
C FOLI IS FIXED FOR SIDELOAD TYPE CONFIGURATION in steady-state
      IF(TIME.GT.0.)
     . FOLI(IND)=CV(IND)*DSQRT(DELP(IND)/(VI(IND)*DPDC(IND)))
      FI(IND)    = FOLI(IND) + FSUM(IND,1)
      CALL MOLWT(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
      CALL VHTXFR(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
      IF(TIME.EQ.0.) VMIC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     .           TD(IND))
      QI(IND)    = FOLI(IND)*VI(IND)
      FERR       =(FI(IND)-FD(IND))/S
      IF(TIME.EQ.0.) FERR=0.
      VMCAL      = TRINT(IND,FERR,VMIC(IND))
      if (time .ne. 0.) goto 205
      if (.not. first) goto 300
      first      = .false.
      go to 200
  205 PEXC       = VMCAL*ZD(IND)*R(IND)*TD(IND)/(VOL(IND)*SQF)
      LEH        = ((PD(IND)-PEXC)/(.2*TOL))
*     IF(SDL) GO TO 210
C ITERATE ON PD FOR NON-SIDELOAD CONFIGURATION
      FCFL       = SERCH(82,LEH,PD(IND),PEXC)
      IF (PD(IND) .LT. .01) PD(IND) = .01
      IF(.NOT.FCFL) GO TO 200
*     GO TO 300
C ITERATE ON PI FOR SIDELOAD CONFIGURATION - TI MUST BE RECALCULATED
* 210 FCFL       = SERCH(82,LEH,PI(IND),PD(IND)-PEXC)
*     if (pi(ind) .lt. 0.01) pi(ind) = 0.01
*     IF(.NOT.FCFL) GO TO 180
  300 CONTINUE
      QD(IND)    = VD(IND)*FD(IND)
      RETURN
      END
