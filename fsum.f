C MEMBER NAME  FSUM
      SUBROUTINE FSUM$S(IND,IN)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     FLOW SUMMING JUNCTION
C
#include "ELEIIHCO"
      INTEGER I,J
      SUMQ       = 0.
      IF(IN.EQ.2) GO TO 100
      DO 10    I = 1,20
   10 SUMQ       = SUMQ + FIT(I,IND)
      FSUM(IND,IN) = SUMQ
      RETURN
  100 CONTINUE
      DO 20    J = 1,20
   20 SUMQ       = SUMQ + FDT(J,IND)
      FSUM(IND,IN) = SUMQ
      RETURN
      END
