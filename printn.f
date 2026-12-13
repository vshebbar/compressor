C MEMBER NAME  PRINTN
      SUBROUTINE PRINTN(NI,NK)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PRINT INTEGER VARIABLES
C
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      DIMENSION NI(500),NK(500)
      CHARACTER*4 IPRM(1000)
      INTEGER ID(500)
      DATA IPRM/10*'    ', 10*'    ', 10*'    ', 10*'    ', 10*'    ', 
     1          10*'    ', 100*'  IC', 100*'   I', 100*'   L', '   I', 
     2          '    ', '    ', 137*'    ', 
     3          10*' NIT', 10*'JCON', 10*'INCO', 10*' NCO', 10*'INTB', 
     4          10*' NTB', 100*'ONFG', 100*'CONT', 100*'CONT', 'TRAN', 
     5          ' IOL', 'IMAX', 137*'    '/
      DATA ID  /10*1,      10*4,      10*5,      10*6,      10*7,
     1          10*8,      100*1,      100*2,     100*3,     140*0 /
      DO 100   J = 1,60
      IF(NK(J).EQ.NI(J)) GO TO 102
      JJ         = J -(ID(J)-1)*10
      WRITE (IOUT,1000) IPRM(J),IPRM(J+500),JJ,NK(J)
 1000 FORMAT(' ',T25,A4,A4,T34,'(',I2,')=',T40,I2)
  102 CONTINUE
  100 CONTINUE
      DO 200   K =61,360
      IF(NK(K).EQ.NK(K)) GO TO 202
      KK         = K -(ID(K)-1)*100 - 80
      WRITE (IOUT,1001) IPRM(K),IPRM(K+500),KK,NK(K)
 1001 FORMAT(' ',T25,A4,A4,T34,'(',I2,')=',T40,I2)
  202 CONTINUE
  200 CONTINUE
      DO 400   M =361,500
      IF(NK(M).EQ.NI(M)) GO TO 402
      WRITE (IOUT,1003) IPRM(M),IPRM(M+500),NK(M)
 1003 FORMAT(' ',T25,A4,A4,T34,'    =',T40,I2)
  402 CONTINUE
  400 CONTINUE
      RETURN
      END
