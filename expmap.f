C MEMBER NAME  EXPMAP
      SUBROUTINE EXPMAP(MAPNO, DAT, LOC, fpdes, ccsdes, tcsdes, efdes)
      IMPLICIT REAL*8 (A-H,O-Z)
      REAL*8 DAT(1020), FPDES, CCSDES, TCSDES, EFDES, TCSOL
      INTEGER MAPNO, NY, I, IY, NX, IX, LOC
      REAL*8 TCSOLT
#if defined(sun) || defined(linux)
      IF(MAPNO.GT.0) READ(10,REC=MAPNO)
#else
      IF(MAPNO.GT.0) READ(10'MAPNO)
#endif
     .   FPDES, CCSDES, TCSDES, EFDES, DAT 
      IF(MAPNO.LE.0) READ(5,*) FPDES, CCSDES, TCSDES, EFDES, DAT
      NY = DAT(1)
      I = 3
      DO 20 IY = 1, NY
        DAT(I-1) = DAT(I-1)/CCSDES
        NX = DAT(I)
        DO 10 IX = 1, NX
          DAT(I+IX+NX) = DAT(I+IX+NX)/FPDES
   10   CONTINUE
   20 I = I+2+2*NX
      LOC = I-1
      I = LOC+2
      NY = DAT(LOC)
      DO 40 IY = 1, NY
        DAT(I-1) = DAT(I-1)/CCSDES
        NX = DAT(I)
        TCSOL = TCSDES*TCSOLT(DAT(I-1))
        DO 30 IX = 1, NX
          DAT(I+IX) = DAT(I+IX)/TCSOL
          DAT(I+IX+NX) = DAT(I+IX+NX)/EFDES
   30   CONTINUE
   40 I = I+2+2*NX
      RETURN
      END
