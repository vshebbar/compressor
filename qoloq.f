C MEMBER NAME QOLOQ
      REAL*8 FUNCTION QOLOQ(RPMOR)
	  IMPLICIT REAL*8 (A-H,O-Z)
C     OPERATING LINE FUNCTION:
C       RPMOR  = SPEED/DESIGN SPEED
C       QOLOQ = VOLUME FLOW/DESIGN VOLUME FLOW
C
C      09/13/84 (CJC) CONVERT FROM LINEAR SEARCH TO BINARY SEARCH
C
      REAL*8 RPMOR
      INTEGER I,LO,HI
      REAL*8 ROR(10)
      REAL*8 QNOQN(10)
      DATA I/0/
      DATA ROR    /0.00,.1 ,.2  ,.3     ,.4  ,.573   ,.75  ,.9     ,1.,
     &   1.2 /
      DATA QNOQN  /0.08,.2 ,.32 ,.466667,.585,.761257,.8936,.957778,1.,
     &   1.05833/
C          FIRST TIME: DO FULL BINARY SEARCH
      IF (I .EQ. 0) GOTO 10
C          BINARY SEARCH BELOW (I)
      IF (RPMOR.LT.ROR(I)) GOTO 20
C          FOUND IT: DON'T SEARCH
      IF (RPMOR.LE.ROR(I+1)) GOTO 50
C          ELSE BINARY SEARCH ABOVE (I+1)
   10 LO = I + 1
      HI = 9
      GOTO 30
   20 LO = 1
      HI = I - 1
   30 IF(HI.LE.LO) GOTO 50
        I = (HI + LO) / 2
        IF(RPMOR.LT.ROR(I+1)) GOTO 40
          LO = I + 1
          GOTO 30
   40     HI = I
          GOTO 30
   50 QOLOQ = qnoqn(LO)+(qnoqn(LO+1)-qnoqn(LO))*(RPMOR-ROR(LO))/
     1                                         (ROR(LO+1)-ROR(LO))
      QOLOQ = QOLOQ * RPMOR
      RETURN
      END
RN
      END
