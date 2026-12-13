C MEMBER NAME  NODE
      SUBROUTINE NODE(IND,INDI,INDO)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SUMMING NODE POINT FOR LUBE SYSTEM
C
#include "ELEIIHCO"
      REAL*8 ONE(100)
      DATA ONE     /100*1./
      QI(IND)    = SUM(QD,ONE,INDI,INDO)
      QDTD       = SUM(QD,TD,INDI,INDO)
      TI(IND)    = QDTD/QI(IND)
      PI(IND)    = PD(IND-1)
      QD(IND)    = QI(IND)
      PD(IND)    = PI(IND)
      TD(IND)    = TI(IND)
      RETURN
      END
