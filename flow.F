C MEMBER NAME  FLOW
      SUBROUTINE FLOW(INDX)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     DUMMY LOAD FLOW
C
#include "ELEIIHCO"
      IND        = IABS(INDX)
      QI(IND)    = QID(IND)
      IF(INDX.LT.0) QI(IND) = -QI(IND)
      QD(IND)    = QI(IND)
      TI(IND)    = TD(IND-1)
      TD(IND)    = TI(IND)
      PI(IND)    = PD(IND-1)
      PD(IND)    = PI(IND)
      RETURN
      END
