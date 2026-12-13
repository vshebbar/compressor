C MEMBER NAME  INVOLV
      SUBROUTINE INVOLV(IND,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     INLET VOLUME WITH OPTIONAL THROTTLING VALVE
C
      LOGICAL DUMMY,SSERCH,SERCH,FCFL,SDL,first
#include "/home/edscan/src/ELEIIHCO"
      REAL*8 VMIC(100)
      DATA VMIC     /100*0./
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      if (indc .gt. 0) then
         CALL PVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
         CALL DVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
      end if
      DESGN(IND) = .FALSE.
  100 insave = inco(nsys)
      inco(nsys) = ind
      CALL BLOCIN(IND)
      inco(nsys) = insave
      SDL = JCON(NSYS).EQ.5 .OR. JCON(NSYS).EQ.6
      IF(VOL(IND) .LE. 1.) VOL(IND)=1.
      FCFL       = .FALSE.
      IF(TIME.EQ.0.) TD(IND) = TI(IND)
      IF(TIME.EQ.0.) PD(IND) = PI(IND)
      if (indc .gt. 0) then
         IF(TIME.EQ.0. .AND. PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
         IF(TIME.EQ.0. .AND. A(IND).EQ.1.0) PD(IND)=PST(IND)
C
C     A(IND) = 1.0 IS FOR CHOKED FLOW IN VALVE
C     PST(IND) MUST BE SET TO A KNOWN STARTING VALUE
C     OF DOWNSTREAM PRESSURE
C
         IF(TIME.EQ.0.AND.PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
      end if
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
      if (indc .gt. 0.) then
         IF(PAREAC(INDC).EQ.0) FOLI(IND)=.0
      else
         IF(cv(ind).EQ.0) FOLI(IND)=.0
      end if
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
      if (indc .eq. 0 .and. foli(ind) .eq. 0.) pd(ind) = pi(ind)
  190 IF(indc .gt. 0 .and. A(IND).EQ.1.0) GO TO 400
      IF((SDL .OR. TIME.EQ.0.).AND.FOLI(IND).GT..0) then
         if (indc .gt. 0) then
            CALL PVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
         else
            PD(IND)=PI(IND)-DPDC(IND)*FOLI(IND)**2*VI(IND)/CV(IND)**2
         end if
      end if
      IF(PD(IND) .LT. .01) PD(IND) = .01
  400 IF(FOLI(IND).EQ..0.AND.TIME.EQ.0.) FGES(NSYS)=FSUM(IND,1)
      IF(FGES(NSYS).LT..0) FGES(NSYS) = .0
      FD(IND)    = FGES(NSYS)
  200 if (.not. sdl .or. time .gt. 0.) then
         CALL MOLWT(IND,VD(IND),FOLI(IND))
         CALL VHTXFR(IND,VD(IND),FOLI(IND))
      end if
  201 IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
C FOLI IS FIXED FOR SIDELOAD TYPE CONFIGURATION in steady-state
      if (indc .gt. 0) then
         PR(IND)    = PD(IND)/PI(IND)
         IF(PR(IND).GE.1.0) PR(IND)=1.0
         IF(PR(IND).LE.0.000001) PR(IND)=.000001
         IF(TIME.GT.0.)
     .    CALL DVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
      else
         DELP(IND)  = PI(IND) - PD(IND)
         IF(DELP(IND).LE.0.) DELP(IND)=0.
         IF(TIME.GT.0.)
     .    FOLI(IND)=CV(IND)*DSQRT(DELP(IND)/(VI(IND)*DPDC(IND)))
      end if
      FI(IND)    = FOLI(IND) + FSUM(IND,1)
      if (sdl .and. time .eq. 0.) then
         CALL MOLWT(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
         CALL VHTXFR(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
      end if
      IF(TIME.EQ.0.) VMIC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     .                         TD(IND))
      QI(IND)    = FOLI(IND)*VI(IND)
      FERR       =(FI(IND)-FD(IND))/S
      IF(TIME.EQ.0.) FERR = 0.
      VMCAL      = TRINT(IND,FERR,VMIC(IND))
      if (time .ne. 0.) goto 205
      if (.not. first) goto 300
      first      = .false.
      go to 201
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
insave = inco(nsys)
      inco(nsys) = ind
      CALL BLOCIN(IND)
      inco(nsys) = insave
      SDL = JCON(NSYS).EQ.5 .OR. JCON(NSYS).EQ.6
      IF(VOL(IND) .LE. 1.) VOL(IND)=1.
      FCFL       = .FALSE.
      IF(TIME.EQ.0.) TD(IND) = TI(IND)
      IF(TIME.EQ.0.) PD(IND) = PI(IND)
      if (indc .gt. 0) then
         IF(TIME.EQ.0. .AND. PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
         IF(TIME.EQ.0. .AND. A(IND).EQ.1.0) PD(IND)=PST(IND)
C
C     A(IND) = 1.0 IS FOR CHOKED FLOW IN VALVE
C     PST(IND) MUST BE SET TO A KNOWN STARTING VALUE
C     OF DOWNSTREAM PRESSURE
C
         IF(TIME.EQ.0.AND.PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
      end if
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
     * FOLI(IND)=DMAX1(FGES(NSYS)-FSUM(IND,1),0D0)
      IF(SDL .and. time .eq. 0.) FOLI(IND) = FEX(IND)
      if (indc .gt. 0.) then
         IF(PAREAC(INDC).EQ.0) FOLI(IND)=.0
      else
         IF(cv(ind).EQ.0) FOLI(IND)=.0
      end if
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
      if (indc .eq. 0 .and. foli(ind) .eq. 0.) pd(ind) = pi(ind)
  190 IF(indc .gt. 0 .and. A(IND).EQ.1.0) GO TO 400
      IF((SDL .OR. TIME.EQ.0.).AND.FOLI(IND).GT..0) then
         if (indc .gt. 0) then
            CALL PVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
         else
            PD(IND)=PI(IND)-DPDC(IND)*FOLI(IND)**2*VI(IND)/CV(IND)**2
         end if
      end if
      IF(PD(IND) .LT. .01) PD(IND) = .01
  400 IF(FOLI(IND).EQ..0.AND.TIME.EQ.0.) FGES(NSYS)=FSUM(IND,1)
      IF(FGES(NSYS).LT..0) FGES(NSYS) = .0
      FD(IND)    = FGES(NSYS)
  200 if (.not. sdl .or. time .gt. 0.) then
         CALL MOLWT(IND,VD(IND),FOLI(IND))
         CALL VHTXFR(IND,VD(IND),FOLI(IND))
      end if
  201 IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
C FOLI IS FIXED FOR SIDELOAD TYPE CONFIGURATION in steady-state
      if (indc .gt. 0) then
         PR(IND)    = PD(IND)/PI(IND)
         IF(PR(IND).GE.1.0) PR(IND)=1.0
         IF(PR(IND).LE.0.000001) PR(IND)=.000001
         IF(TIME.GT.0.)
     *    CALL DVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
      else
         DELP(IND)  = PI(IND) - PD(IND)
         IF(DELP(IND).LE.0.) DELP(IND)=0.
         IF(TIME.GT.0.)
     *    FOLI(IND)=CV(IND)*DSQRT(DELP(IND)/(VI(IND)*DPDC(IND)))
      end if
      FI(IND)    = FOLI(IND) + FSUM(IND,1)
      if (sdl .and. time .eq. 0.) then
         CALL MOLWT(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
         CALL VHTXFR(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
      end if
      IF(TIME.EQ.0.) VMIC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     *                         TD(IND))
      QI(IND)    = FOLI(IND)*VI(IND)
      FERR       =(FI(IND)-FD(IND))/S
      IF(TIME.EQ.0.) FERR = 0.
      VMCAL      = TRINT(IND,FERR,VMIC(IND))
      if (time .ne. 0.) goto 205
      if (.not. first) goto 300
      first      = .false.
      go to 201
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
