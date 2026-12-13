C MEMBER NAME  VALV
      SUBROUTINE VALV(INDX,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     VALVE FOR BYPASS IN LUBE OIL SYSTEM
C
#include "ELEIIHCO"
      IND        = IABS(INDX)
      IF(.NOT.DESGN(IND)) GO TO 100
      CV(IND)    = QID(IND)/SQRT((PID(IND)-PDD(IND))/WGD(IND))
      DESGN(IND) = .FALSE.
  100 CONTINUE
      TI(IND)    = TD(IND-1)
      PI(IND)    = PD(IND-1)
      PD(IND)    = PI(IND)
      RAT        = SQRT(VICOS(TID(IND))/VICOS(TI(IND)))
      IF(INDX.GT.0) PDR=PD(IND)
      IF(INDX.LT.0) PDR=PDD(IND)
      QI(IND)    = RAT*CV(IND)*PAREAC(INDC)*SQRT((PI(IND)-PDR)/
     .             WGD(IND))
      TD(IND)    = TI(IND)
      IF(INDX.LT.0) QI(IND)=-QI(IND)
      QD(IND)    = QI(IND)
      RETURN
      END
