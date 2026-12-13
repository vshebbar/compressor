C MEMBER NAME  HEADER
      SUBROUTINE HEADER(IND,J1,J2)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     LARGE VOLUME CONNECTING PARALLEL TRAINS
C
#include "ELEIIHCO"
      LOC        = 100 + IND
      LOC1       = 200 + IND
      LOC2       = 300 + IND
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DESGN(IND) = .FALSE.
  100 CONTINUE
      IF(IND.EQ.1) GO TO 400
      TDC        = 0.0
      WDC        = 0.0
      XDC        = 0.0
      DO 200   I = J1,J2
      TDC        = TDC + TD(NCO(I))*FOLD(NCO(I))
      WDC        = WDC + WG(NCO(I))*FOLD(NCO(I))
  200 XDC        = XDC + XK(NCO(I))*FOLD(NCO(I))
      IF(FI(IND).LE..3) GO TO 400
      TIC        = TDC / FI(IND)
      WGC        = WDC / FI(IND)
      XKC        = XDC / FI(IND)
      TI(IND)    = TIC
  400 PD(IND)    = PI(IND)
C     TEMPORARY FOR EDSCAN TEST
      IF(FI(IND).LE..3.AND.IND.NE.1) TIC=TD(IND-1)
      IF(FI(IND).LE..3.AND.IND.NE.1) WGC=WG(IND-1)
      IF(FI(IND).LE..3.AND.IND.NE.1) XKC=XK(IND-1)
C
      IF(IND.EQ.1) TIC = TI(IND)
      IF(WGCHG(IND)) GO TO 300
      WGC        = WGD(IND)
      XKC        = DK(IND)
  300 TD(IND)    = TIMCC(LOC,TIC,TAUF(IND))
      WG(IND)    = TIMCC(LOC1,WGC,TAUF(IND))
      XK(IND)    = TIMCC(LOC2,XKC,TAUF(IND))
      IF(WG(IND).NE.WGD(IND))    R(IND) = 1545./WG(IND)
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/PD(IND)/SQF
      CALL TAUCAL(IND)
      RETURN
      END
