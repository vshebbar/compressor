C MEMBER NAME  UNIVC
      FUNCTION UNIVC(IND,XDAT,XINP)
      IMPLICIT REAL*8 (A-H,O-Z)
C                                       UNIVARIATE CURVE READING PROGRAM
C         *****************************
C         *                           * USAGE:
C         *                           * OUTPUT=UNIVC(IND,XDAT,XINP)
C         *                           * WHERE: IND = INDEX NUMBER
C         *      *                    *       XDAT = DATA ARRAY NAME
C         *      *                    *       XINP = INPUT X VALUE
C         *      *                    *
C (INPUT) *      *     .....          *
C      *  *      *    .     .         *        * (OUTPUT)
C XINP  * *      *   .       .        *         * UNIVC
C ********* Y(N) *  .         .       ************
C       * *      *             .      *         *
C      *  *      *                    *        *
C         *      *                    *
C         *      *                    * NOTE: DATA MUST BE DIMENSIONED
C         *      *****************    *       AND STORED AS FOLLOWS:
C         *             X(N)          * DATA XDAT/NO. OF X'S,X(1),X(2),
C         *                           * ...X(N),Y(1),Y(2),...Y(N)/
C         *                           *
C         *****************************
C
C      09/13/84 (CJC) CONVERT SEARCH FROM LINEAR TO BINARY
C
      DIMENSION XDAT(1),JJ(2000)
      INTEGER LOW, HIGH, MID
      DATA JJ/2000*2/
CCC            TRACE 100
CCC            REWIND 8
CCC            IF (IND .EQ. 2000) CALL ATTDEV(1, 7, 2, 60)
CCC            IF (IND .NE. 2000) CALL ATTDEV(1, 7, 4, 60)
      IDAT   = XDAT(1) + .01
      JN     = JJ(IND)
      if (jn .gt. idat .or. jdat .le. 1) jn = (idat + 2) / 2
C CHECK IF BELOW PREVIOUS RANGE
      IF(XINP.LT.XDAT(JN)) GO TO 10
C CHECK IF ABOVE PREVIOUS RANGE
      IF(XINP.GT.XDAT(JN+1)) GO TO 20
C IN PREVIOUS RANGE
      GO TO 60
C BELOW PREVIOUS RANGE: DO BINARY SEARCH BELOW
   10 LOW    = 2
      HIGH   = JN - 1
      GO TO 30
C ABOVE PREVIOUS RANGE: DO BINARY SEARCH ABOVE
   20 LOW    = JN + 1
      HIGH   = IDAT
   30 IF (HIGH .LE. LOW) GO TO 50
      MID    = (HIGH + LOW) / 2
      IF (XINP .LT. XDAT(MID+1)) GO TO 40
      LOW    = MID + 1
      GO TO 30
   40 HIGH   = MID
      GO TO 30
   50 JN     = LOW
      IF (JN .LT. 2) JN = 2
      IF (JN .GT. IDAT) JN = IDAT
   60 MM     = JN + IDAT
      DEL    = (XINP-XDAT(JN))/(XDAT(JN+1)-XDAT(JN))
      UNIVC  = XDAT(MM) + (XDAT(MM+1)-XDAT(MM))*DEL
      JJ(IND)= JN
      RETURN
      END
