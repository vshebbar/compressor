C MEMBER NAME  ACCM
      SUBROUTINE ACCM(INDX)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     ACCUMULAOTR MODEL - VOL(IND)=GALLONS,PID(IND)=PRECHG. PRESS.
C
#include "ELEIIHCO"
      REAL*8 AMASS(100)
      DATA AMASS     /100*0./
      IND        = IABS(INDX)
      IF(.NOT.DESGN(IND)) GO TO 100
      PIGD       = PID(IND) +14.7
      VCUIN      = VOL(IND)*231.
      AMASS(IND) = PIGD*VCUIN*12./55.1786/TID(IND)
      DESGN(IND) = .FALSE.
  100 CONTINUE
      TI(IND)    = TD(IND-1)
      PI(IND)    = PD(IND-1)
      PD(IND)    = PI(IND)
      PIG        = PI(IND) + 14.7
      VOLBL      = 55.1786*TI(IND)*AMASS(IND)/PIG/12.
      VOLOL      = VOL(IND)*231. - VOLBL
      HD(IND)    = VOLOL/231.
      IF(HD(IND).LE.0.) HD(IND) = 0.
      IF(TIME.EQ.0.) TIMR(1,IND) = HD(IND)
      TIMR(2,IND)= HD(IND)
      QI(IND)    =(HD(IND) - TIMR(1,IND))*S/T
      IF(INDX.LT.0) QI(IND)=-QI(IND)
      QD(IND)    = QI(IND)
      TD(IND)    = TI(IND)
      RETURN
      END
