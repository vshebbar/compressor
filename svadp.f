# 1 "svadp.F"
C MEMBER NAME  SVADP
      REAL*8 FUNCTION SVADP(WACR)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     ZERO STATOR VANE ANGLE FUNCTION - DELTA P
C
      INTEGER I
      REAL*8 WCO(12)
      REAL*8 WDP(12)
      DATA WCO    /0., .710, .840, .890, .950, .980,1.000,1.010,1.020,
     *          1.025,1.040,2.000/
      DATA WDP    /1.595,1.400,1.350,1.300,1.200,1.100,1.000, .900,
     *              .800, .600,   0.,   0./
      DO 10 I = 2,11
      IF(WACR.LE.WCO(I)) GO TO 20
   10 CONTINUE
      I       = 12
   20 SVADP   = WDP(I-1)+(WDP(I)-WDP(I-1))*(WACR - WCO(I-1))/
     *                                    (WCO(I)- WCO(I-1))
      RETURN
      END
