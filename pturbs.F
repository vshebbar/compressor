C MEMBER NAME  PTURBS
      SUBROUTINE PTURBS(IND,TITLE,NTITLE)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PLOT TURBINE MAP AS READ BY TURBS
C
#include "ELEIIHCO"
C
      INTEGER NTITLE
CCC      LOGICAL*1 TITLE(NTITLE)
      INTEGER TITLE(1)
C
      INTEGER NRPM   ,NFI
      REAL*8 RPMF(9)
      REAL*8 FIF(9)
      REAL*8 RP(9),F(11,9),G(11,9),E(11,9),XS(4),ZS(4),WS(4)
      DATA    NRPM/9/,NFI/9/
      DATA RPMF   /.3,.4,.5,.6,.7,.8,.9,1.,1.1/
      DATA FIF   /.3,.4,.5,.6,.7,.8,.9,1.,1.1/
C
      DO 40 IRPM = 1,NRPM
        RPM(IND) = RPMD(IND)*RPMF(IRPM)
        RP(IRPM) = RPM(IND)
        DO 30 IFI = 1,NFI
          FI(IND) = FIF(IFI)*FID(IND)
          F(IFI,IRPM) = FI(IND)
          CALL TURBS(IND)
          G(IFI,IRPM) = GHP(IND)
          E(IFI,IRPM) = EF(IND)
          IF(IFI.EQ.1 .AND. IRPM.EQ.1) GO TO 10
            XS(1) = AMIN1(F(IFI,IRPM),XS(1))
            XS(2) = AMAX1(F(IFI,IRPM),XS(2))
            ZS(1) = AMIN1(G(IFI,IRPM),ZS(1))
            ZS(2) = AMAX1(G(IFI,IRPM),ZS(2))
            WS(1) = AMIN1(E(IFI,IRPM),WS(1))
            WS(2) = AMAX1(E(IFI,IRPM),WS(2))
          GO TO 20
   10       XS(1) = F(IFI,IRPM)
            XS(2) = F(IFI,IRPM)
            ZS(1) = G(IFI,IRPM)
            ZS(2) = G(IFI,IRPM)
            WS(1) = E(IFI,IRPM)
            WS(2) = E(IFI,IRPM)
   20     CONTINUE
   30   CONTINUE
   40 CONTINUE
      CALL SCALE(XS,7.5,2,1)
      CALL SCALE(ZS,5.,2,1)
      CALL SCALE(WS,5.,2,1)
C
      CALL STACK(8.5,11.,.5,.5)
      CALL AXIS(0.,0.,'INLET WEIGHT FLOW  LBM',-22,7.,0.,XS(3),XS(4))
      CALL AXIS(0.,0.,'GAS HORSEPOWER',14,4.,90.,ZS(3),ZS(4))
      CALL AXIS(0.,5.,'EFFICIENCY',10,4.,90.,WS(3),WS(4))
      CALL SYMBOL(0.,10.35,.105,TITLE,0.,NTITLE)
      CALL SYMBOL(0.,10.195,.105,'N RPM',0.,5)
      CALL SYMBOL(0.,10.045,.105,'SYMBOL',0.,6)
C
      DO 50 IRPM = 1,NRPM
        CALL NUMBER(.1+.75*FLOAT(IRPM),10.195,.105,RP(IRPM),0.,1)
        CALL SYMBOL(.15+.75*FLOAT(IRPM),10.1,.105,IRPM-1,0.,-1)
        F(NFI+1,IRPM) = XS(3)
        F(NFI+2,IRPM) = XS(4)
        G(NFI+1,IRPM) = ZS(3)
        G(NFI+2,IRPM) = ZS(4)
        E(NFI+1,IRPM) = WS(3)-5.*WS(4)
        E(NFI+2,IRPM) = WS(4)
        CALL LINE(F(1,IRPM),G(1,IRPM),NFI,1,1,IRPM-1)
        CALL LINE(F(1,IRPM),E(1,IRPM),NFI,1,1,IRPM-1)
   50 CONTINUE
C
      CALL GRID(0.,0.,.5,.5,15,20)
C
      RETURN
      END
