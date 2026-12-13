C MEMBER NAME  DERIV
      FUNCTION DERIV(IND,X)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     TIME DERIVATIVE PROGRAM SEE TR-331 PAGE 9
C     USAGE:   OUTPUT = DERIV(IND,X)
C     WHERE:   IND = INDEX NUMBER
C              X   = INPUT
C
C
C             *****************
C             *               *
C  (INPUT) *  *               *     * (OUTPUT)
C     X     * *               *      * DERIV
C     *********       S       *********
C           * *               *      *
C          *  *               *     *
C             *               *
C             *****************
C
C
C
C
#include "ELEIIHCO"
      XT(2,IND)= X
      IF(TIME.EQ.0.0) XT(1,IND) = X
          DERIV= (XT(2,IND) - XT(1,IND))/T
      RETURN
      END
