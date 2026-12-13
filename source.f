C MEMBER NAME  SOURCE
      SUBROUTINE SOURCE(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     FLOW SOURCE REFERENCE POINT
C
#include "ELEIIHCO"
      IF(.NOT.DESGN(IND)) GO TO 100
      XK(IND)   = DK(IND)
      RD(IND)   = 1545./WGD(IND)
      WG(IND)   = WGD(IND)
      R(IND)    = RD(IND)
      DESGN(IND)= .FALSE.
  100 CONTINUE
      CPG(IND)  = R(IND)*XK(IND)/(BT*(XK(IND)-1.))
      PI(IND)   = PID(IND)
      TI(IND)   = TID(IND)
      ZI(IND)   = ZID(IND)
      VI(IND)   = (ZI(IND) * R(IND) * TI(IND)) / (PI(IND) * SQF)
      PD(IND)   = PI(IND)
      TD(IND)   = TI(IND)
      ZD(IND)   = ZI(IND)
      VD(IND)   = VI(IND)
      RETURN
      END
