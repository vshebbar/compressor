# 1 "dpfl.F"
C MEMBER NAME  DPFL
      REAL*8 FUNCTION DPFL(RPMOR)
      IMPLICIT REAL*8 (A-H,O-Z)
C     OPERATING LINE FUNCTION
C       RPMOR = SPEED/DESIGN SPEED
C        DPFL = DELTA P/DESIGN DELTA P
      REAL*8 ROR(12)
      REAL*8 POP(12)
      INTEGER I
      DATA ROR    /0.,.1,.2,.3,.4,.5,.6,.7,.8,.9,1.,1.25/
      DATA POP    /0.,.025,.05,.085,.125,.175,.24,.33,.48,.695,1.,1.79/
      DO 10 I = 2,11
      IF(RPMOR.LE.ROR(I)) GO TO 20
   10 CONTINUE
      I       = 12
   20 DPFL    = POP(I-1)+(POP(I)-POP(I-1))*(RPMOR-ROR(I-1))/
     *                                    (ROR(I)-ROR(I-1))
      RETURN
      END
