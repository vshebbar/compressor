C MEMBER NAME  TIMINV
      FUNCTION TIMINV(IND,X,TAU)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C          INVERSE TIME CONSTANT FUNCTION.
C
#include "ELEIIHCO"
      TIMR(2,IND)= X
      IF(TIME.EQ.0.) XT(1,IND) = X
      IF(TIME.EQ.0.) TIMR(1,IND) = X
      Z1         = -T/TAU
      IF(Z1.LT.-150.) EXPZ1 = 0.
      IF(Z1.GE.-150.) EXPZ1 = EXP(Z1)
      Z2         = (1. - EXPZ1)*TAU/T
      IF(Z2.LT..1) Z2 = 0.
      XT(2,IND)  = (TIMR(2,IND) - TIMR(1,IND)*EXPZ1
     2                - XT(1,IND)*(Z2 - EXPZ1))/(1. - Z2)
      TIMINV     = XT(2,IND)
      RETURN
      END
