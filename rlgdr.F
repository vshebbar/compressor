C MEMBER NAME  RLGDR
      FUNCTION RLGDR(IND,X,TAU)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     RAMP FORMULA LAG DERIVATIVE SYSTEM PROGRAM SEE TR-331 PAGE 33
C     USAGE:   OUTPUT = RLGDR(IND,X,TAU)
C     WHERE:   IND = INDEX NUMBER
C              X   = INPUT
C              TAU = TIME CONSTANT VALUE
C
C             *********************
C             *                   *
C  (INPUT) *  *                   *     * (OUTPUT)
C     X     * *         S         *      * RLGDR
C     ********* ----------------- *********
C           * *  (TAU) S   +   1  *      *
C          *  *                   *     *
C             *                   *
C             *********************
C
C
C
C
#include "ELEIIHCO"
       XT(2,IND)= X*(1./TAU)
      IF(TIME.EQ.0.0)  XT(1,IND) = XT(2,IND)
      IF(TIME.EQ.0.0) TIMR(1,IND) = XT(2,IND)
               Z1= -T/TAU
               Z2= (1.-EXP(Z1))*TAU/T
      TIMR(2,IND)= TIMR(1,IND)*EXP(Z1)+XT(2,IND)*(1.-Z2)+XT(1,IND)*
     C(Z2-EXP(Z1))
            RLGDR=  XT(2,IND) - TIMR(2,IND)
      RETURN
      END
