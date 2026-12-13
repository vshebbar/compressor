C MEMBER NAME  PCOMPR
      SUBROUTINE PCOMPR(IND,TITLE,NTITLE)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PLOT COMPRESSOR MAP AS READ BY COMPRS
C
#include "ELEIIHCO"
C
      INTEGER NTITLE
CCC      LOGICAL*1 TITLE(NTITLE)
	  CHARACTER*(*) TITLE
C
      INTEGER NRPM   ,NQI
      REAL*8 RPMF(9)
      REAL*8 QIF(13)
      REAL*8 RP(9),Q(15,9),H(15,9),E(15,9),XS(4),ZS(4),WS(4)
      REAL*8 HSG(11),QSG(11),QST(11),HST(11),ESG(11),EST(11)
      DATA    NRPM/9/,NQI/13/
      DATA RPMF   /.3,.4,.5,.6,.7,.8,.9,1.,1.1/
      DATA QIF    /-.1,0.,.1,.2,.3,.4,.5,.6,.7,.8,.9,1.,1.1/
C
      R(IND) = RD(IND)
      TI(IND) = TID(IND)
      ZI(IND) = ZID(IND)
C
      DO 40 IRPM = 1,NRPM
        RPM(IND) = RPMD(IND)*RPMF(IRPM)
        RP(IRPM) = RPM(IND)
        CALL COMPRS(IND)
        QSG(IRPM) = QSSG(IND)
        QST(IRPM) = QSST(IND)
        DO 30 IQI = 1,NQI
          QI(IND) = (QST(IRPM)-QSG(IRPM))*QIF(IQI)+QSG(IRPM)
          Q(IQI,IRPM) = QI(IND)
          CALL COMPRS(IND)
          H(IQI,IRPM) = HD(IND)
          E(IQI,IRPM) = EF(IND)
          IF(QIF(IQI).EQ.0.) HSG(IRPM) = HD(IND)
          IF(QIF(IQI).EQ.1.) HST(IRPM) = HD(IND)
          IF(QIF(IQI).EQ.0.) ESG(IRPM) = EF(IND)
          IF(QIF(IQI).EQ.1.) EST(IRPM) = EF(IND)
          IF(IQI.EQ.1 .AND. IRPM.EQ.1) GO TO 10
            XS(1) = AMIN1(Q(IQI,IRPM),XS(1))
            XS(2) = AMAX1(Q(IQI,IRPM),XS(2))
            ZS(1) = AMIN1(H(IQI,IRPM),ZS(1))
            ZS(2) = AMAX1(H(IQI,IRPM),ZS(2))
            WS(1) = AMIN1(E(IQI,IRPM),WS(1))
            WS(2) = AMAX1(E(IQI,IRPM),WS(2))
          GO TO 20
   10       XS(1) = Q(IQI,IRPM)
            XS(2) = Q(IQI,IRPM)
            ZS(1) = H(IQI,IRPM)
            ZS(2) = H(IQI,IRPM)
            WS(1) = E(IQI,IRPM)
            WS(2) = E(IQI,IRPM)
   20     CONTINUE
   30   CONTINUE
   40 CONTINUE
      CALL SCALE(XS,7.5,2,1)
      CALL SCALE(ZS,5.,2,1)
      CALL SCALE(WS,5.,2,1)
C
      CALL STACK(8.5,11.,.5,.5)
      CALL AXIS(0.,0.,'INLET VOLUME FLOW  CFM',-22,7.,0.,XS(3),XS(4))
      CALL AXIS(0.,0.,'HEAD  FT',8,4.,90.,ZS(3),ZS(4))
      CALL AXIS(0.,5.,'EFFICIENCY',10,4.,90.,WS(3),WS(4))
      CALL SYMBOL(0.,10.35,.105,TITLE,0.,NTITLE)
      CALL SYMBOL(0.,10.195,.105,'N RPM',0.,5)
      CALL SYMBOL(0.,10.045,.105,'SYMBOL',0.,6)
C
      DO 50 IRPM = 1,NRPM
        CALL NUMBER(.1+.75*FLOAT(IRPM),10.195,.105,RP(IRPM),0.,1)
        CALL SYMBOL(.15+.75*FLOAT(IRPM),10.1,.105,IRPM-1,0.,-1)
        Q(NQI+1,IRPM) = XS(3)
        Q(NQI+2,IRPM) = XS(4)
        H(NQI+1,IRPM) = ZS(3)
        H(NQI+2,IRPM) = ZS(4)
        E(NQI+1,IRPM) = WS(3)-5.*WS(4)
        E(NQI+2,IRPM) = WS(4)
        CALL SYMBOL((QSG(IRPM)-XS(3))/XS(4),(HSG(IRPM)-ZS(3))/ZS(4),
     .   .105,IRPM-1,0.,-1)
        CALL LINE(Q(1,IRPM),H(1,IRPM),NQI,1,0,0)
        CALL SYMBOL((QST(IRPM)-XS(3))/XS(4),(HST(IRPM)-ZS(3))/ZS(4),
     .   .105,IRPM-1,0.,-1)
        CALL SYMBOL((QST(IRPM)-XS(3))/XS(4),(EST(IRPM)-WS(3))/WS(4)+5.,
     .   .105,IRPM-1,0.,-1)
        CALL LINE(Q(1,IRPM),E(1,IRPM),NQI,1,0,0)
        CALL SYMBOL((QSG(IRPM)-XS(3))/XS(4),(ESG(IRPM)-WS(3))/WS(4)+5.,
     .   .105,IRPM-1,0.,-1)
   50 CONTINUE
C
      QSG(NRPM+1) = XS(3)
      QST(NRPM+1) = XS(3)
      QSG(NRPM+2) = XS(4)
      QST(NRPM+2) = XS(4)
      HSG(NRPM+1) = ZS(3)
      HST(NRPM+1) = ZS(3)
      HSG(NRPM+2) = ZS(4)
      HST(NRPM+2) = ZS(4)
      ESG(NRPM+1) = WS(3)-5.*WS(4)
      EST(NRPM+1) = WS(3)-5.*WS(4)
      ESG(NRPM+2) = WS(4)
      EST(NRPM+2) = WS(4)
C
      CALL DASHLN(QSG,HSG,NRPM,1)
      CALL DASHLN(QST,HST,NRPM,1)
      CALL DASHLN(QSG,ESG,NRPM,1)
      CALL DASHLN(QST,EST,NRPM,1)
C
      CALL GRID(0.,0.,.5,.5,15,20)
C
      RETURN
      END
