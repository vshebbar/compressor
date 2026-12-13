C MEMBER NAME  PUMP
      SUBROUTINE PUMP(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     CENTRIFUGAL PUMP FOR LUBE OIL SYSTEM
C
#include "ELEIIHCO"
      REAL*8 DAT(1020,20)
      INTEGER IND,NDAT   ,IDAT(100)
      DATA        NDAT/0/,IDAT     /100*0/
      IF(.NOT.DESGN(IND)) GO TO 100
      IF(IDAT(IND).GT.0) GO TO 10
      NDAT       = NDAT + 1
      IDAT(IND)  = NDAT
      INCO(NDAT) = IND
      NCO(NDAT)  = IND
      CALL REDAT(DAT(1,NDAT))
   10 DESGN(IND) = .FALSE.
      TD(IND)    = TI(IND)
  100 CONTINUE
      PI(IND)    = PID(IND)
      IF(RPM(IND).LE.0.) RPM(IND)=.00001
      PDR        =(PD(IND)-PI(IND))*(RPMD(IND)/RPM(IND))**2/.380847
      QR         = UNIVC(IND,DAT(1,IDAT(IND)),PDR)
      IX         = 2 + 2*DAT(1,IDAT(IND))
      GHPR       = UNIVC(IND+100,DAT(IX,IDAT(IND)),PDR)
      GHP(IND)   = GHPR*(RPM(IND)/RPMD(IND))**2
      QI(IND)    = QR * RPM(IND)/RPMD(IND)
      IF(QI(IND).LE.0.) QI(IND)=.001
      QD(IND)    = QI(IND)
      QDOT       = 2545.*GHP(IND)/S
      TD(IND)    = TI(IND)+QDOT/.5/(QI(IND)*DENS(TD(IND),PD(IND),
     .             PFLO(IND))*231.)
      RETURN
      END
