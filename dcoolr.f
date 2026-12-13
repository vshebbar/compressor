C MEMBER NAME  DCOOLR
      SUBROUTINE DCOOLR(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     VOLUME WITH PRESSURE AND TEMPERATURE DROPS-HT XFR ONLY
C
#include "ELEIIHCO"
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DESGN(IND) = .FALSE.
  100 CALL BLOCIN(IND)
      FI(IND)    = FD(IND-1)
      FD(IND)    = FI(IND)*PFLO(IND)
      CALL HETXFR(IND)
      IF(U(IND).EQ.0.) TD(IND) = TDD(IND)
c when critical point is specified, prevent cooler outlet temperature 
c from entering subcooled liquid range
      if (pc(ind) .gt. 0. .and. ct(ind) .gt. 0.) then
         rp      = pd(ind) / pc(ind)
         acf     = .1524
         tmin    = tsat(rp,ct(ind),acf) ! saturation temperature at cooler exit pressure
         if (td(ind) .lt. tmin) td(ind) = tmin
      end if
      IF(TID(IND).EQ.TDD(IND)) TD(IND)=TI(IND)
      IF(WGCHG(IND)) GO TO 200
      WG(IND)    = WGD(IND)
      R(IND)     = RD(IND)
      XK(IND)    = DK(IND)
  200 IF(WG(IND).NE.WGD(IND)) R(IND) = 1545./WG(IND)
      FLAVG      = SFLAVG(IND)
      DELP(IND)  = DPDC(IND)*FLAVG**2*VI(IND)/CV(IND)
      PD(IND)    = PI(IND) - DELP(IND)
      IF(PD(IND).LT..01) PD(IND)    = .01
      IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      QD(IND)    = VD(IND)*FD(IND)
      RETURN
      END
