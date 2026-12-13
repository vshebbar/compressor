C MEMBER NAME  SNDORD
      FUNCTION SNDORD(IND,X,WN,ZE)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SECOND ORDER SYSTEM PROGRAM SEE TR-331 PAGE 26
C     USAGE:   OUTPUT = SNDORD(IND,X,WN,ZE)
C     WHERE:   IND = INDEX NUMBER
C              X   = INPUT
C              WN  = SYSTEM NATURAL FREQUENCY
C              ZE  = SYSTEM DAMPING RATIO
C
C             ***********************
C             *                     *
C  (INPUT) *  *          1          *     * (OUTPUT)
C     X     * * ------------------- *      * SNDORD
C     *********    2                *********
C           * *   S   + 2(ZE)S + 1  *      *
C          *  *  ---2    ----       *     *
C             *   WN      WN        *
C             ***********************
C
C
C
#include "ELEIIHCO"
        XI(3,IND)= X
      IF(TIME.GT.0.0) GO TO 600
        XI(2,IND)= X
        XI(1,IND)= X
      SNDO(2,IND)= X
      SNDO(1,IND)= X
  600 Z1 = XI(3,IND)+2.*XI(2,IND)+XI(1,IND)-2.*SNDO(2,IND)-SNDO(1,IND)
      Z2 = SNDO(1,IND)
      Z3 = 2.*SNDO(2,IND)-SNDO(1,IND)
      Z4 = (2./T)**2 + 4.*ZE*WN/T + WN**2
      SNDO(3,IND)= WN**2*Z1 + 4.*ZE*WN*Z2/T + (2./T)**2*Z3
      SNDO(3,IND)= SNDO(3,IND)/Z4
           SNDORD= SNDO(3,IND)
      RETURN
      END
