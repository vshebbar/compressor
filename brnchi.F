C MEMBER NAME  BRNCHI
      SUBROUTINE BRNCHI(IND,IN1,IN2,IN3,IN4)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     MULTIPLE PATHS TO HEADER
C
#include "ELEIIHCO"
      FX1        = 0.
      FX2        = 0.
      FX3        = 0.
      FX4        = 0.
      IF(IN1.EQ.0) GO TO 100
      CALL SYSTEM
      FX1        = FOLD(IN1)
  100 IF(IN2.EQ.0) GO TO 200
      CALL XSYSTM
      FX2        = FOLD(IN2)
  200 IF(IN3.EQ.0) GO TO 300
      CALL YSYSTM
      FX3        = FOLD(IN3)
  300 IF(IN4.EQ.0) GO TO 400
      CALL ZSYSTM
      FX4        = FOLD(IN4)
  400 CONTINUE
      FI(IND)    = FX1 + FX2 + FX3 + FX4 + .1
      RETURN
      END
