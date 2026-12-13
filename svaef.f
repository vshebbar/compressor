C MEMBER NAME  SVAEF
      REAL*8 FUNCTION SVAEF(DPDCS)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     ZERO STATOR VANE ANGLE FUNCTION - EFFICIENCY
C
      INTEGER I
      REAL*8 DPO(16)
      REAL*8 EFO(16)
      DATA DPO    / 0.,.15,.24,.34, .5, .6, .7, .8, .9, 1.,1.1,1.2,1.3,
     A             1.4,1.61,2./
      DATA EFO    / .625, .655, .675, .700, .787, .841, .895, .935,
     A              .967,1.000,1.020,1.020, .995, .943, .800, .540/
      DO 10 I = 2,15
      IF(DPDCS.LE.DPO(I)) GO TO 20
   10 CONTINUE
      I       = 16
   20 SVAEF   = EFO(I-1)+(EFO(I)-EFO(I-1))*(DPDCS-DPO(I-1))/
     .                                    (DPO(I)-DPO(I-1))
      RETURN
      END
