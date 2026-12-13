C MEMBER NAME  COMBIN
      SUBROUTINE COMBIN(IND,IND1,IND2,IND3,IND4)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       FLOW MIX FROM MULTIPLE SUB-SYSTEMS
C
C     INPUT
C        IND - COMPONENT NUMBER
C        IND1, IND2, IND3, IND4 - SUB-SYSTEM NUMBERS
#include "ELEIIHCO"
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DESGN(IND)= .FALSE.
  100 CALL BLOCIN(IND)
      PD(IND)    = PI(IND)
      FI(IND)    = 0.
      FCPT       = 0.
      FWG        = 0.
      IF (IND1 .EQ. 0) GOTO 110
      INDX       = NCO(IND1)
      CPG(INDX)  = R(INDX)*XK(INDX)/(BT*(XK(INDX)-1.))
      FCPT       = FD(INDX)*CPG(INDX)*TI(INDX)
      FWG        = FD(INDX)*WG(INDX)
      FI(IND)    = FD(INDX)
  110 IF (IND2 .EQ. 0) GOTO 120
      INDX       = NCO(IND2)
      CPG(INDX)  = R(INDX)*XK(INDX)/(BT*(XK(INDX)-1.))
      FCPT       = FCPT + FD(INDX)*CPG(INDX)*TI(INDX)
      FWG        = FWG + FD(INDX)*WG(INDX)
      FI(IND)    = FI(IND) + FD(INDX)
  120 IF (IND3 .EQ. 0) GOTO 130
      INDX       = NCO(IND3)
      CPG(INDX)  = R(INDX)*XK(INDX)/(BT*(XK(INDX)-1.))
      FCPT       = FCPT + FD(INDX)*CPG(INDX)*TI(INDX)
      FWG        = FWG + FD(INDX)*WG(INDX)
      FI(IND)    = FI(IND) + FD(INDX)
  130 IF (IND4 .EQ. 0) GOTO 140
      INDX       = NCO(IND4)
      CPG(INDX)  = R(INDX)*XK(INDX)/(BT*(XK(INDX)-1.))
      FCPT       = FCPT + FD(INDX)*CPG(INDX)*TI(INDX)
      FWG        = FWG + FD(INDX)*WG(INDX)
      FI(IND)    = FI(IND) + FD(INDX)
  140 FD(IND)    = FI(IND)
      IF(WGCHG(IND) .AND. FI(IND) .NE. 0.) WG(IND) = FWG / FI(IND)
      IF(WG(IND).NE.WGD(IND)) R(IND)=1545./WG(IND)
      CPG(IND)   = R(IND)*XK(IND)/(BT*(XK(IND)-1.))
      IF (FI(IND) .NE. 0.) TI(IND) = FCPT / (CPG(IND) * FI(IND))
      TD(IND)    = TI(IND)
      IF (CALCZ(IND))
     .   ZI(IND)   = ZCALC(PI(IND)/PC(IND),TI(IND)/CT(IND))
      ZD(IND)    = ZI(IND)
      VI(IND)    = ZI(IND)*R(IND)*TI(IND)/(PI(IND)*SQF)
      VD(IND)    = VI(IND)
      QI(IND)    = VI(IND)*FI(IND)
      QD(IND)    = QI(IND)
      RETURN
      END
