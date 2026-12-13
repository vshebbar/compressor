C MEMBER NAME  FAMC
      FUNCTION FAMC(IND,DAT,XIN$,YIN$)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       FAMILY OF CURVES READING FUNCTION  (RAB 3-8-78)
C
C (INPUT) ******************************
C      *  *                            * USAGE:
C YIN   * *                            *  OUTPUT = FAMC(IND,DAT,XIN,YIN)
C *********                            * WHERE: IND = INDEX (NOT USED)
C       * *       *     .....          *        DAT = DATA ARRAY NAME
C      *  *       *    .     .         *        XIN = INPUT X VALUE
C         *       *   .       .        *        YIN = INPUT Y VALUE
C         *       *  .  .....  .       *
C         *       *    .     .  . Y(?) *        * (OUTPUT)
C         *       *   .       .        *         * FAMC
C         *  Z(?) *  .  .....  .       ************
C         *       *    .     .  . Y(2) *         *
C         *       *   .       .        *        *
C (INPUT) *       *  .         .       *
C      *  *       *             . Y(1) *
C XIN   * *       *****************    *
C *********              X(?)          *
C       * *                            *
C      *  *                            *
C         ******************************
C
C    DATA IS STORED AS FOLLOWS:
C      NO. OF Y'S,
C      Y(1),NO. OF X'S,X(1,1),X(1,2)...,X(1,?),Z(1,1),Z(1,2)...,Z(1,?),
C      Y(2),NO. OF X'S,X(2,1),X(2,2)...,X(2,?),Z(2,1),Z(2,2)...,Z(2,?),
C        . . .
C      Y(?),NO. OF X'S,X(?,1),X(?,2)...,X(?,?),Z(?,1),Z(?,2)...,Z(?,?)
C
C      09/13/84 (CJC) CONVERT IN-ROW SEARCH FROM LINEAR TO BINARY
C
      INTEGER IND,NY,IY,I1,K1,N1,I2,K2,N2
      INTEGER HI,LO
      REAL*8 DAT(3),XIN,YIN,Z1,Z2
      XIN = XIN$
      YIN = YIN$
C I1 POINTS TO LAST Y .LE. YIN
C I2 POINTS TO FIRST Y .GE. YIN
C K1 POINTS TO LAST X .LE. XIN IN ROW I1
C K2 POINTS TO LAST X .LE. XIN IN ROW I2
      NY = DAT(1)
      IY = 2
      I1 = 2
      N1 = DAT(3)
      I2 = 4+2*N1
      IF(NY.LE.1) GO TO 40
   10   IF(IY.GE.NY) GO TO 20
         IF(YIN.LE.DAT(I2)) GO TO 20
          I1 = I2
          N1 = DAT(I1+1)
          I2 = I1+2+2*N1
          IY = IY+1
        GO TO 10
   20   IF(YIN.NE.DAT(I2)) GO TO 30
          I1 = I2
          N1 = DAT(I1+1)
   30   CONTINUE
   40 K1 = I1+2
      IF(N1.LE.1) GO TO 70
CB        KMAX = I1+N1
CB   50   IF(K1.GE.KMAX) GO TO 60
CB         IF(XIN.LE.DAT(K1+1)) GO TO 60
CB          K1 = K1+1
CB        GO TO 50
CB   60   IF(XIN.EQ.DAT(K1+1)) K1 = K1+1
        LO = K1
        HI = I1+N1
   50   IF(HI.LE.LO) GO TO 60
          K1 = (HI + LO) / 2
          IF(XIN.LT.DAT(K1+1)) GO TO 55
          LO = K1 + 1
        GO TO 50
   55     HI = K1
        GO TO 50
   60   K1 = LO
        IF(XIN.EQ.DAT(K1+1)) K1 = K1+1
   70 IF(N1.LE.1) GO TO 80
       IF(XIN.EQ.DAT(K1)) GO TO 80
        Z1 = DAT(K1+N1)+(DAT(K1+1+N1)-DAT(K1+N1))*(XIN-DAT(K1))/
     .                                          (DAT(K1+1)-DAT(K1))
      GO TO 90
   80   Z1 = DAT(K1+N1)
   90 IF(NY.LE.1) GO TO 150
       IF(YIN.EQ.DAT(I1)) GO TO 150
        N2 = DAT(I2+1)
        K2 = I2+2
        IF(N2.LE.1) GO TO 120
CB          KMAX = I2+N2
CB  100     IF(K2.GE.KMAX) GO TO 110
CB           IF(XIN.LE.DAT(K2+1)) GO TO 110
CB            K2 = K2+1
CB          GO TO 100
CB  110     IF(XIN.EQ.DAT(K2+1)) K2 = K2+1
          LO = K2
          HI = I2+N2
  100     IF(HI.LE.LO) GO TO 110
            K2 = (HI + LO) / 2
            IF(XIN.LT.DAT(K2+1)) GO TO 105
            LO = K2 + 1
          GO TO 100
  105       HI = K2
          GO TO 100
  110     K2 = LO
          IF(XIN.EQ.DAT(K2+1)) K2 = K2+1
  120   IF(N2.LE.1) GO TO 130
         IF(XIN.EQ.DAT(K2)) GO TO 130
          Z2 = DAT(K2+N2)+(DAT(K2+1+N2)-DAT(K2+N2))*(XIN-DAT(K2))/
     .                                            (DAT(K2+1)-DAT(K2))
        GO TO 140
  130     Z2 = DAT(K2+N2)
  140   FAMC = Z1+(Z2-Z1)*(YIN-DAT(I1))/(DAT(I2)-DAT(I1))
      GO TO 160
  150   FAMC = Z1
  160 RETURN
      END
