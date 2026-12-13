C MEMBER NAME  SETIN
      SUBROUTINE SETIN(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       DESIGN POINT INPUT SUBROUTINE
C
#include "ELEIIHCO"
      IF(ZID(IND).EQ.0.OR.PC(IND).NE.0.) CALCZ(IND) = .TRUE.
      IF(CALCZ(IND)) ZID(IND) = ZCALC(PID(IND)/PC(IND),TID(IND)/CT(IND))
      IF(CALCZ(IND)) ZDD(IND) = ZCALC(PDD(IND)/PC(IND),TDD(IND)/CT(IND))
      IF(VID(IND).NE.0.) CALCZ(IND) = .FALSE.
	  if (xk(ind) .eq. 0.) XK(IND)  = DK(IND)
      RD(IND)  = 1545./WGD(IND)
      WG(IND)  = WGD(IND)
      IF (IND .GT. 1) RX = RD(IND-1)
      IF (IND .EQ. 1 .OR. IND .EQ. INTB(NSYS)) RX = RD(IND)
      VID(IND) = (ZID(IND)*RX*TID(IND))/(PID(IND)*SQF)
      QID(IND) = VID(IND)*FID(IND)
      TRD(IND) = TDD(IND)/TID(IND)
      PRD(IND) = PDD(IND)/PID(IND)
      if (pdd(ind) .ne. 0. .and. tdd(ind) .ne. 0.) then
         VDD(IND) = (ZDD(IND)*RD(IND)*TDD(IND))/(PDD(IND)*SQF)
         QDD(IND) = VDD(IND)*FDD(IND)
         VRD(IND) = VID(IND)/VDD(IND)
      end if
      DPDC(IND) = 0.
      IF(((1.-PRD(IND))*PID(IND)).LT.0.) GO TO 100
      FLOSQ    =(SFLAVG(IND))**2
      IF(FLOSQ.GT.0.) DPDC(IND)= (PID(IND)-PDD(IND))/(FLOSQ*VID(IND))
  100 ZI(IND)  = ZID(IND)
      ZD(IND)  = ZDD(IND)
      RETURN
      END
