C MEMBER NAME  ASURGE
      SUBROUTINE ASURGE(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SURGE LINE CALCULATION FOR THE AXIAL COMPRESSOR - STATOR VANES
C
      INTEGER I,J
      DIMENSION RPMCD(100),WACSD(100)
#include "ELEIIHCO"
      REAL*8 ROR(7)
      REAL*8 QOQ(7)
      REAL*8 SQV(8)
      REAL*8 SQQ(8)
      DATA ROR   /0.,.6,.7,.8,.9,1.,1.25/
      DATA QOQ   /0.,.4775,.565,.672,.7725,.923,1.295/
      DATA SQV   /-1.,0.,.1,.2,.4,.6,.8,1./
      DATA SQQ   /1.138,1.,.974,.948,.894,.814,.723,.644/
      DATA NPASS/0/
      IF(NPASS.GT.0) GO TO 100
      RPMCD(IND) = RPMD(IND)/DSQRT(TID(IND))
      WACSD(IND) = FID(IND)*DSQRT(RD(IND)*TID(IND))/PID(IND)
  100 NPASS      = 1
      RPMC       = RPM(IND)/DSQRT(TI(IND))/RPMCD(IND)
      DO 10 I = 2,6
      IF(RPMC.LE.ROR(I)) GO TO 20
   10 CONTINUE
      I          = 7
   20 QSURG      = QOQ(I-1)+(QOQ(I)-QOQ(I-1))*(RPMC - ROR(I-1))/
     .                                       (ROR(I)- ROR(I-1))
      DO 30 J = 2,7
      IF(SVA(IND).LE.SQV(J)) GO TO 40
   30 CONTINUE
      J          = 8
   40 SVASG      = SQQ(J-1)+(SQQ(J)-SQQ(J-1))*(SVA(IND)-SQV(J-1))/
     .                                        (SQV(J)  -SQV(J-1))
      QNSG       = QSURG*SVASG*WACSD(IND)
      FSG        = QNSG *PI(IND)/DSQRT(R(IND)*TI(IND))
      QSSG(IND)  = FSG * VI(IND)
      RETURN
      END
