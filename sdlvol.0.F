C MEMBER NAME  SDLVOL
      SUBROUTINE SDLVOL(IND,INDL,INDS,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SIDE STREAM VOLUME
C
C IND - COMPONENT NUMBER
C INDL - SIDELOAD VALVE NUMBER
C INDS - SIDELOAD STREAM SOURCE
C INDC - CONTROLLER NUMBER FOR SIDELOAD VALVE
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      NX(INDL,IND)= INDS
      DESGN(IND)  = .FALSE.
  100 XKSV        = XK(IND)
      CALL BLOCIN(IND)
      XK(IND)     = XKSV
      FOLI(IND)   = FD(IND-1)
      PD(IND)     = PI(IND)
      IF(TIME.EQ.0.) TD(IND) = TI(IND)
      FI(INDS)    = FEX(IND)
      PD(INDS)    = PD(IND)
	  if (fex(ind) .lt. 0.) td(inds) = td(ind)
      CALL STREAM(INDS,INDC)
      IF(TRACER(NSYS)) WRITE(IOUT,2000) FI(IND),FI(INDS),PI(INDS)
 2000 FORMAT(T7,'FI=',F8.2,T30,'FSL=',F8.2,T53,'PSL=',F8.2)
      if (fex(ind) .ge. 0.) then
         FIT(INDL,IND)= FEX(IND)
         FDT(INDL,IND)= 0.
      else
         FIT(INDL,IND)= 0.
         FDT(INDL,IND)= -fex(ind)
      end if
      CALL FSUM$S(IND,1)
      CALL FSUM$S(IND,2)
      FI(IND)      = FOLI(IND) + FSUM(IND,1)
      IF(TIME.EQ.0.) FD(IND) = FI(IND)
      VD(IND)      = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      CALL MOLWT(IND,VD(IND),FOLI(IND))
      CALL VHTXFR(IND,VD(IND),FOLI(IND))
            IF(CALCZ(IND))ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
            VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      IF(TIME.EQ.0.) DTC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     .                        TD(IND))
      QD(IND)      = VD(IND)*FD(IND)
            FOLD(IND)    = FD(IND) - FSUM(IND,2)
      RETURN
      END
