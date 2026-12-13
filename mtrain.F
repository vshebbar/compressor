C MEMBER NAME  MTRAIN
      SUBROUTINE MTRAIN(IND,J1,J2,N1,N2,N3,N4)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     MULTIPLE PARALLEL TRAINS
C
#include "ELEIIHCO"
      IZ         = METHC(IND+40) + 1
      DO 100   I = J1,J2
      IX         = I * METHC(IND + 22)+METHC(IND+40)
      METHC(I)   = IND
      IF(INCO(IZ).GT.1) PI(INCO(IX))=PD(INCO(IZ)-1)
      IF(INCO(IZ).GT.1) TI(INCO(IX))=TD(INCO(IZ)-1)
      IF(INCO(IZ).GT.1) ZI(INCO(IX))=ZD(INCO(IZ)-1)
      IF(INCO(IZ).GT.1) WG(INCO(IX))=WG(INCO(IZ)-1)
      IF(INCO(IZ).GT.1) XK(INCO(IX))=XK(INCO(IZ)-1)
  100 IF(INCO(IZ).GT.1)  R(INCO(IX))= R(INCO(IZ)-1)
      CALL SETSYS(IND,J1,J2)
      DO 200   I = J1,J2
      IF(I.LE.N1)             CALL SYSTEM(I)
      IF(I.LE.N2.AND.I.GT.N1) CALL XSYSTM(I)
      IF(I.LE.N3.AND.I.GT.N2) CALL YSYSTM(I)
  200 IF(I.LE.N4.AND.I.GT.N3) CALL ZSYSTM(I)
      FIC        = 0.
      FDC        = 0.
      QIC        = 0.
      QDC        = 0.
      DO 300   I = J1,J2
      IX         = I * METHC(IND + 22)+METHC(IND+40)
      FIC        = FIC + FI(INCO(IX))
      FDC        = FDC + FOLD(NCO(IX))
      QIC        = QIC + QI(INCO(IX))
  300 QDC        = QDC + QD(NCO(IX))
      IY         = (J2-J1+1) * METHC(IND+25) + METHC(IND+43)
      IF(INCO(IZ).GT.1) QD(INCO(IZ)-1) = QIC
      IF(INCO(IZ).GT.1) FD(INCO(IZ)-1) = FIC
      QI(NTB(IY)+1) = QDC
      FI(NTB(IY)+1) = FDC
      RETURN
      END
