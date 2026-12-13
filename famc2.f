# 1 "famc2.F"
C MEMBER NAME  FAMC2
      SUBROUTINE FAMC2(IND,DAT,XIN,YIN,ZOUT,WOUT,xmin)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     READ FAMILY OF CURVES Z(X,Y) AND W(X,Y) - BASED ON FAMC.
C       FOR EACH Y THERE ARE CURVES DEFINING Z(X) AND W(X).
C       RESULTS ARE LINEARLY INTERPOLATED IN BOTH X AND Y DIRECTIONS.
C       "NO. OF X'S" AND "NO. OF Y'S" MAY BE AS LOW AS 1.
C       X AND Y VALUES MUST BE IN INCREASING ORDER. ( Y(1)<Y(2), ETC. )
C
C     DATA IS STORED AS FOLLOWS:  ( ALL VALUES ARE REAL*8 NUMBERS )
C       NO. OF Y'S,
C       Y(1),NO. OF X'S,X(1,1),X(1,2)...,X(1,?),
C                       Z(1,1),Z(1,2)...,Z(1,?),
C                       W(1,1),W(1,2)...,W(1,?),
C       Y(2),NO. OF X'S,X(2,1),X(2,2)...,X(2,?),
C                       Z(2,1),Z(2,2)...,Z(2,?),
C                       W(2,1),W(2,2)...,W(2,?),
C         . . .
C       Y(?),NO. OF X'S,X(?,1),X(?,2)...,X(?,?),
C                       Z(?,1),Z(?,2)...,Z(?,?),
C                       W(?,1),W(?,2)...,W(?,?).
C
C      09/13/84 (CJC) CONVERT IN-ROW SEARCH FROM LINEAR TO BINARY
C
      INTEGER IND,NY,IY,I1,K1,N1,I2,K2,N2
      INTEGER HI,LO
      REAL*8 DAT(3),XIN,YIN,F1,F2,FOUT,Z1,Z2,ZOUT,W1,W2,WOUT
C I1 POINTS TO LAST Y .LE. YIN
C I2 POINTS TO FIRST Y .GE. YIN
C K1 POINTS TO LAST X .LE. XIN IN ROW I1
C K2 POINTS TO LAST X .LE. XIN IN ROW I2
      NY = DAT(1)
      IY = 2
      I1 = 2
      N1 = DAT(3)
      I2 = 4+3*N1
      x1 = xin
      x2 = xin
      IF(NY.LE.1) GO TO 40
   10   IF(IY.GE.NY) GO TO 20
         IF(YIN.LE.DAT(I2)) GO TO 20
          I1 = I2
          N1 = DAT(I1+1)
          I2 = I1+2+3*N1
          IY = IY+1
        GO TO 10
   20   IF(YIN.NE.DAT(I2)) GO TO 30
          I1 = I2
          N1 = DAT(I1+1)
   30   CONTINUE
        if (i2 .ne. i1) then
          xmin1 = dat(i1+2)
          xmax1 = dat(i1+1+n1)
          n2 = dat(i2+1)
          xmin2 = dat(i2+2)
          xmax2 = dat(i2+1+n2)
          fout = (yin-dat(i1))/(dat(i2)-dat(i1))
          if(fout.lt.0.) fout = 0.
          if(fout.gt.1.) fout = 1.
          xmin = xmin1 + fout * (xmin2 - xmin1)
          xmax = xmax1 + fout * (xmax2 - xmax1)
          if (xmax .gt. xmin) then
            fx = (xin - xmin) / (xmax - xmin)
*           if(fx.lt.0.) fx = 0.
*           if(fx.gt.1.) fx = 1.
            x1 = xmin1 + fx * (xmax1 - xmin1)
            x2 = xmin2 + fx * (xmax2 - xmin2)
          endif
        endif
   40 K1 = I1+2
      IF(N1.LE.1) GO TO 70
CB        KMAX = I1+N1
CB   50   IF(K1.GE.KMAX) GO TO 60
CB         IF(x1.LE.DAT(K1+1)) GO TO 60
CB          K1 = K1+1
CB        GO TO 50
CB   60   IF(x1.EQ.DAT(K1+1)) K1 = K1+1
        xmin1 = dat(k1)
        LO = K1
        HI = I1+N1
   50   IF(HI.LE.LO) GO TO 60
          K1 = (HI + LO) / 2
          IF(x1.LT.DAT(K1+1)) GO TO 55
          LO = K1 + 1
        GO TO 50
   55     HI = K1
        GO TO 50
   60   K1 = LO
        IF(x1.EQ.DAT(K1+1)) K1 = K1+1
   70 IF(N1.LE.1) GO TO 80
       IF(x1.EQ.DAT(K1)) GO TO 80
        F1 = (x1-DAT(K1))/(DAT(K1+1)-DAT(K1))
        IF(F1.LT.0.) F1 = 0.
        Z1 = DAT(K1+N1)+(DAT(K1+N1+1)-DAT(K1+N1))*F1
        IF(F1.GT.1.) F1 = 1.
        W1 = DAT(K1+N1+N1)+(DAT(K1+N1+N1+1)-DAT(K1+N1+N1))*F1
      GO TO 90
   80   Z1 = DAT(K1+N1)
        W1 = DAT(K1+N1+N1)
   90 IF(NY.LE.1) GO TO 150
       IF(YIN.EQ.DAT(I1)) GO TO 150
        N2 = DAT(I2+1)
        K2 = I2+2
        IF(N2.LE.1) GO TO 120
CB          KMAX = I2+N2
CB  100     IF(K2.GE.KMAX) GO TO 110
CB           IF(x2.LE.DAT(K2+1)) GO TO 110
CB            K2 = K2+1
CB          GO TO 100
CB  110     IF(x2.EQ.DAT(K2+1)) K2 = K2+1
          xmin2 = dat(k2)
          LO = K2
          HI = I2+N2
  100     IF(HI.LE.LO) GO TO 110
            K2 = (HI + LO) / 2
            IF(x2.LT.DAT(K2+1)) GO TO 105
            LO = K2 + 1
          GO TO 100
  105       HI = K2
          GO TO 100
  110     K2 = LO
          IF(x2.EQ.DAT(K2+1)) K2 = K2+1
  120   IF(N2.LE.1) GO TO 130
         IF(x2.EQ.DAT(K2)) GO TO 130
          F2 = (x2-DAT(K2))/(DAT(K2+1)-DAT(K2))
          IF(F2.LT.0.) F2 = 0.
          Z2 = DAT(K2+N2)+(DAT(K2+N2+1)-DAT(K2+N2))*F2
          IF(F2.GT.1.) F2 = 1.
          W2 = DAT(K2+N2+N2)+(DAT(K2+N2+N2+1)-DAT(K2+N2+N2))*F2
        GO TO 140
  130     Z2 = DAT(K2+N2)
          W2 = DAT(K2+N2+N2)
  140   FOUT = (YIN-DAT(I1))/(DAT(I2)-DAT(I1))
        IF(FOUT.LT.0.) FOUT = 0.
        IF(FOUT.GT.1.) FOUT = 1.
        ZOUT = Z1+(Z2-Z1)*FOUT
        WOUT = W1+(W2-W1)*FOUT
        xmin = xmin1+(xmin2-xmin1)*fout
      GO TO 160
  150   ZOUT = Z1
        WOUT = W1
        xmin = xmin1
  160 if (xmin .gt. 0. .and. xin .lt. xmin) then
C increase head and work by 0.1% from surge to zero flow to stabilize calculations left of surge line
         r = 1.001 - 0.001 * xin / xmin
         wout = r * wout
         zout = r * zout
      end if
      RETURN
      END
