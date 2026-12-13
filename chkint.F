C MEMBER NAME  CHKINT
      SUBROUTINE CHKINT(NK)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SET INTEGER VARIABLES TO ARRAY AFTER NAMELIST
C
#include "ELEIIHCO"
      DIMENSION NK(500)
      DO 10    I =1,10
   10 NK(I)      = NIT(I)
      DO 40    L =1,10
   40 NK(L+10)   =JCON(L)
      DO 50    M =1,10
   50 NK(M+20)   =INCO(M)
      DO 60    N =1,10
   60 NK(N+30)   = NCO(N)
      DO 70   II =1,10
   70 NK(II+40)  =INTB(II)
      DO 80   JJ =1,10
   80 NK(JJ+50)  = NTB(JJ)
      DO 90   KK =1,100
   90 NK(KK+60)  =ICONFG(KK)
      DO 100  LL =1,100
  100 NK(LL+160) =ICONT(LL)
      DO 200  MM =1,100
  200 NK(MM+260) = LCONT(MM)
      NK(362)    = IOL
      NK(363)    = IMAX
      RETURN
      END
