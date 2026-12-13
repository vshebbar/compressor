C MEMBER NAME  INVOLP
      SUBROUTINE INVOLP(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PRESSURE DROP WITH VOLUME
C
#include "/home/edscan/src/ELEIIHCO"
      LOGICAL DUMMY,SSERCH,SERCH,FCFL
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      PD(IND)    = PDD(IND)
      DESGN(IND) =.FALSE.
  100 CALL BLOCIN(IND)
      IF(VOL(IND).LE.1.) VOL(IND) = 1.
      FCFL       = .FALSE.
      PTURB      = .005*PD(IND)
      IF(TIME.GT.0.) PTURB=DMAX1(DABS(TAUF(IND)*T),.01d0)
      TD(IND)    = TI(IND)
      DUMMY      = SSERCH(82,15,3,IMAX,PTURB)
      IF(TIME.GT.0.) GOTO 150
      FI(IND)    = FGES(NSYS) + FSUM(IND,2)
      FOLI(IND)  = FI(IND) - FSUM(IND,1)
      if (foli(ind) .lt. 0.) then
         fges(nsys) = fsum(ind,1)
         foli(ind)  = 0.
         fi(ind)    = fges(nsys) + fsum(ind,2)
      end if
      DELP(IND)  = DPDC(IND)*VI(IND)*(FOLI(IND)/CV(IND))**2
      PD(IND)    = PI(IND) - DELP(IND)
      IF(PD(IND).LT..01) PD(IND) = .01
      DTC(IND)   = PD(IND)*SQF*VOL(IND)/ZD(IND)/R(IND)/TD(IND)
  150 VX         = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      FOLD(IND)  = FGES(NSYS)
      FD(IND)    = FGES(NSYS) + FSUM(IND,2)
  200 DELP(IND)  = PI(IND) - PD(IND)
      CALL MOLWT(IND,VX,FOLI(IND))
      CALL VHTXFR(IND,VX,FOLI(IND))
      IF(TIME.LE.0.) GOTO 250
      IF(DELP(IND).LE.0.) DELP(IND) = 0.
      FOLI(IND)    = CV(IND)*DSQRT(DELP(IND)/VI(IND)/DPDC(IND))
  250 QI(IND)    = FOLI(IND)*VI(IND)
      FI(IND)    = FOLI(IND) + FSUM(IND,1)
      IF(CALCZ(IND))ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      FERR       =(FI(IND)-FD(IND))/S
      VMCAL      = TRINT(IND,FERR,DTC(IND))
      IF(TIME.EQ.0.) GO TO 300
      PEXC       =VMCAL*ZD(IND)*R(IND)*TD(IND)/VOL(IND)/SQF
      LEH        = ((PD(IND)-PEXC)/.001)
      FCFL = SERCH(82,LEH,PD(IND),PEXC)
      IF(.NOT.FCFL) GO TO 200
 300  CONTINUE
      QD(IND)    = FD(IND)*VD(IND)
      DL(IND)    = ZD(IND)*R(IND)*TD(IND)*FERR/VOL(IND)/SQF
      RETURN
      END
