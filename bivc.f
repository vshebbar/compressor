C MEMBER NAME  BIVC
      FUNCTION BIVC(IND,XDAT,XINP,YINP)
      IMPLICIT REAL*8 (A-H,O-Z)
C                                        BIVARIATE CURVE READING PROGRAM
C (INPUT) ******************************
C      *  *                            * USAGE:
C YINP  * *                            * OUTPUT=BIVC(IND,XDAT,XINP,YINP)
C *********                            * WHERE: IND = INDEX NUMBER
C       * *       *     .....          *       XDAT = DATA ARRAY NAME
C      *  *       *    .     .         *       XINP = INPUT X VALUE
C         *       *   .       .        *       YINP = INPUT Y VALUE
C         *       *  .  .....  .       *
C         *       *    .     .  . Y(M) *        * (OUTPUT)
C         *       *   .       .        *         * BIVC
C         * Z(N*M)*  .  .....  .       ************
C         *       *    .     .  . Y(2) *         *
C         *       *   .       .        *        *
C (INPUT) *       *  .         .       *
C      *  *       *             . Y(1) * NOTE: DATA MUST BE DIMENSIONED
C XINP  * *       *****************    *       AND STORED AS FOLLOWS:
C *********              X(N)          * DATA XDAT/NO. OF X'S,X(1),X(2),
C       * *                            * ...,X(N), NO. OF Y'S,Y(1),Y(2),
C      *  *                            * ...,Y(M),Z(1,1),Z(2,1),...,
C         ****************************** Z(N,1),Z(1,2),Z(2,2),...,Z(N,2)
C                                        ,...,Z(1,M),Z(2,M),...,Z(N,M) /
C
C
      DIMENSION XDAT(1),JJB(2,200)
      DATA JJB/400*2/
      IDAT     = XDAT(1) + .01
      IYDAT    = XDAT(IDAT + 2) + .01
      JN       =JJB(1,IND)
      IF(XINP.LT.XDAT(JN)) GO TO 31
      DO 41 I=JN,IDAT
      IF(XDAT(I+1).GE.XINP) GO TO 51
   41 CONTINUE
      I        = IDAT
   51 JY       =JJB(2,IND)
      IF(YINP.LT.XDAT(JY+IDAT+1)) GO TO 32
      DO 42 J=JY,IYDAT
      IF(XDAT(IDAT+J+2).GE.YINP) GO TO 52
   42 CONTINUE
      J        = IYDAT
   52 DELX     = (XINP-XDAT(I))/(XDAT(I+1)-XDAT(I))
      MM       = IDAT + J + 1
      DELY     = (YINP-XDAT(MM))/(XDAT(MM+1)-XDAT(MM))
      NZ       = IDAT + IYDAT + 2
      NZ1      = (J-2)*IDAT + I - 1 + NZ
      NZ2      = (J-1)*IDAT + I - 1 + NZ
      NZ3      = (J-2)*IDAT + I + NZ
      NZ4      = (J-1)*IDAT + I + NZ
      ZI1      = XDAT(NZ1) + (XDAT(NZ2)-XDAT(NZ1))*DELY
      ZI2      = XDAT(NZ3) + (XDAT(NZ4)-XDAT(NZ3))*DELY
      BIVC     = ZI1 + (ZI2-ZI1)*DELX
      JJB(1,IND)= I
      JJB(2,IND)= J
      RETURN
   31 DO 61 IX=2,IDAT
      I        = IDAT - IX + 2
      IF(XDAT(I).LE.XINP) GO TO 51
   61 CONTINUE
      I        = 2
      GO TO 51
   32 DO 62 IY=2,IYDAT
      J        = IYDAT - IY + 2
      IF(XDAT(IDAT+J+1).LE.YINP) GO TO 52
   62 CONTINUE
      J        = 2
      GO TO 52
      END
