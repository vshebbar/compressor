C MEMBER NAME  SERV
      SUBROUTINE SERV(IND,INDS)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SERVOACTUATOR DYNAMICS - MOOG CALCULATIONS - CONSTANT LAND DELTA P
C
      LOGICAL DUMMY,SSERCH,SERCH,FCFL
#include "ELEIIHCO"
      FCFL       = .FALSE.
      TI(IND)    = TD(INDS)
      PI(IND)    = PD(INDS) - PST(IND)
      PIGD       = PID(IND) + 14.7
      PIG        = PI(IND) + 14.7
      XKA        = DTC(IND)/VID(IND)
      IF(TIME.EQ.0.) DL(IND) = TAUF(IND)
      IF(QID(IND).LE.0.) QID(IND)=A(IND)*DK(IND)*S/5./TAUF(IND)/231.
      QNL        = QID(IND)*SQRT(PIGD/(PIGD-DLPD(IND)))*231./S
      XKQ        = QNL*SQRT((PIG-PDD(IND))/PIGD)/DTC(IND)
      XKP        = 1./A(IND)
      XKF        = VID(IND)/DK(IND)
      DUMMY      = SSERCH(83,15,3,IMAX,1D-1)
      IF(TIME.EQ.0.) XINT=VI(IND)/XKF
      IF(TIME.EQ.0.)  VIX=VI(IND)
      IF(TIME.GT.0.) VIX = VD(IND)
      RAT        = SQRT(VICOS(TID(IND))/VICOS(TI(IND)))
  100 ER         = VI(IND)-VIX
      QI(IND)    = XKQ*TIMCC(IND,ER *XKA,TAUF(IND))*RAT
      SMG(IND)   = TRINT(IND,QI(IND)*XKP,XINT)
      VD(IND)    = SMG(IND)*XKF
      LEH        = ((VIX-VD(IND))/(4.*TOL))
      FCFL       = SERCH(83,LEH,VIX,VD(IND))
      IF(TIME.EQ.0.) FCFL=.TRUE.
      IF(.NOT.FCFL) GO TO 100
      PD(IND)    =(PIG - PDD(IND))/2. - 14.7
      QI(IND)    = ABS(QI(IND))
      QI(IND)    = QI(IND)*S/231. + QDD(IND)
      QD(IND)    = QI(IND)
      TD(IND)    = TI(IND)
      RETURN
      END
