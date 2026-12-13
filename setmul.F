C MEMBER NAME  SETMUL
      SUBROUTINE SETMUL(NCOMP,NSTRT1,NSTRT2,J1,J)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     MULTI-TRAIN SETTING OF DESIGN PARAMETERS
C
#include "ELEIIHCO"
      DO 300   K = 1,NCOMP
      KK         = K + NSTRT1 - 1
      IK         = K + NSTRT2 - 1
      PID(KK)    = PID(IK)
      PDD(KK)    = PDD(IK)
      TID(KK)    = TID(IK)
      TDD(KK)    = TDD(IK)
      ZID(KK)    = ZID(IK)
      ZDD(KK)    = ZDD(IK)
      WGD(KK)    = WGD(IK)
      GHPD(KK)   = GHPD(IK)
      HDD(KK)    = HDD(IK)
      EFD(KK)    = EFD(IK)
      RPMD(KK)   = RPMD(IK)
      VOL(KK)    = VOL(IK)
      FID(KK)    = FID(IK)
      FDD(KK)    = FDD(IK)
      U(KK)      = U(IK)
      A(KK)      = A(IK)
      TCI(KK)    = TCI(IK)
      PFLO(KK)   = PFLO(IK)
      DK(KK)     = DK(IK)
      CPC(KK)    = CPC(IK)
      QSTD(KK)   = QSTD(IK)
      QSGD(KK)   = QSGD(IK)
      XSTG(KK)   = XSTG(IK)
      FC(KK)     = FC(IK)
      CV(KK)     = CV(IK)
      PC(KK)     = PC(IK)
      CT(KK)     = CT(IK)
      FEX(KK)    = FEX(IK)
      PEX(KK)    = PEX(IK)
      DO 100   N = 1,10
      VPFLO(KK,N)= VPFLO(IK,N)
      VCUTI(KK,N)= VCUTI(IK,N)
  100 VCUTO(KK,N)= VCUTO(IK,N)
      SVA(KK)    = SVA(IK)
      PR(KK)     = PR(IK)
      PST(KK)    = PST(IK)
      PI(KK)     = PI(IK)
      PD(KK)     = PD(IK)
      TI(KK)     = TI(IK)
      TD(KK)     = TD(IK)
      ZI(KK)     = ZI(IK)
      ZD(KK)     = ZD(IK)
      WG(KK)     = WG(IK)
      XK(KK)     = XK(IK)
      MAP(KK)    = MAP(IK)
      ICONFG(KK) = ICONFG(IK)
      WGCHG(KK)  = WGCHG(IK)
  300 CONTINUE
      RETURN
      END
