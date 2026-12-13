C MEMBER NAME  SETCON
      SUBROUTINE SETCON(NC1,NC2,NSTRT1,NSTRT2,J1,J)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     MULTI-TRAIN SETTING OF CONTROL PARAMETERS
C
#include "ELEIIHCO"
      DO 200   K = 1,NC1
      KK         = NC1 * (J-J1) + K + NSTRT1
      IK         = K + NSTRT1
      SETP(KK)   = SETP(IK)
      PROP(KK)   = PROP(IK)
      REST(KK)   = REST(IK)
      DERT(KK)   = DERT(IK)
      POPEN(KK)  = POPEN(IK)
      CLIM(KK)   = CLIM(IK)
      RANGH(KK)  = RANGH(IK)
      RANGL(KK)  = RANGL(IK)
      SBIAS(KK)  = SBIAS(IK)
      PBIAS(KK)  = PBIAS(IK)
      RATIO(KK)  = RATIO(IK)
      BIAS(KK)   = BIAS(IK)
      DIFFD(KK)  = DIFFD(IK)
      SMR(KK)    = SMR(IK)
      TAUV(KK)   = TAUV(IK)
      CTID(KK)   = CTID(IK)
      CPID(KK)   = CPID(IK)
      CTDD(KK)   = CTDD(IK)
      CPDD(KK)   = CPDD(IK)
      TAUD(KK)   = TAUD(IK)
      SDIDV(KK)  = SDIDV(IK)
      SDEDV(KK)  = SDEDV(IK)
      PDIDV(KK)  = PDIDV(IK)
      PDEDV(KK)  = PDEDV(IK)
      ICONT(KK)  = ICONT(IK)
      LCONT(KK)  = LCONT(IK)
      QDES(KK)   = QDES(IK)
  200 CONTINUE
      DO 300   K = 1,NC2
      KK         = NC2 * (J-J1) + K + NSTRT2
      IK         = K + NSTRT2
      VMW(KK)    = VMW(IK)
      VPID(KK)   = VPID(IK)
      VPDD(KK)   = VPDD(IK)
      VK(KK)     = VK(IK)
      VTID(KK)   = VTID(IK)
      VFID(KK)   = VFID(IK)
  300 CONTINUE
      RETURN
      END
