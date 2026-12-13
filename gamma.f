C MEMBER NAME  GAMMA
      FUNCTION GAMMA(PIN,HIN)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     (INPUTS)
C               **************
C            *  *            *
C     PIN     * *            *
C     ***********            *
C             * *  FUNCTION  *       * (OUTPUT)
C            *  *            *        * GAMMA
C               *            ***********
C            *  *            *        *
C     HIN     * *   GAMMA    *       *
C     ***********            *
C             * *            *
C            *  *            *
C               **************
C
C     ISENTROPIC GAMMA CALCULATION (FROM JOHN CLAYDON) FOR STEAM
C     USAGE: OUTPUT = GAMMA(PIN,TIN)
C     WHERE: PIN    = PRESSURE INPUT
C            HIN    = ENTHALPY INPUT
C            OUTPUT = ISENTROPIC EXPONENT (GAMMA)
C
      DIMENSION DUMMY(15)
      REAL*4 P,H,T,S,V,X,DUMMY
      COMMON P,H,T,S,V,X,DUMMY
      P     = PIN
      CALL PSL
      CALL PT
      IF(.99*HIN.GT.H) GO TO 5
      V2    = V
      P2    = P
      P1    = P2 * 1.1
      P     = P1
      CALL PS
      V1    = V
      GO TO 10
    5 H     = HIN
      CALL PH
      P2    = PIN
      V2    = V
      P1    = 1.1 * PIN
      P     = P1
      CALL PS
      V1    = V
   10 GAMMA =(DLOG(P2/P1))/(DLOG(V1/V2))
      RETURN
      END
