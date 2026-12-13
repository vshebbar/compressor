C MEMBER NAME  EXPORT
      SUBROUTINE EXPORT(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       EXTRACTION PORT
C
#include "/home/edscan/src/ELEIIHCO"
      IF(.NOT.DESGN(IND)) GO TO 100
      U(IND)   = 1.
      WGD(IND) = 18.
      PC(IND)  = 3206.2
      CT(IND)  = 1165.4
      CALL SETIN(IND)
C     DFPR(IND)=(FID(IND) - FDD(IND))/DSQRT(PID(IND)/VID(IND))
      DFPR(IND)=(FID(IND)-FDD(IND))/DSQRT((PID(IND)-PST(IND))/VID(IND))
      DESGN(IND)= .FALSE.
  100 CALL BLOCIN(IND)
      PI(IND)  = PEX(IND)
      PD(IND)  = PI(IND)
      TD(IND)  = TI(IND)
C     IF(FEX(IND).EQ.0.)
C    2     FD(IND)  = FI(IND) - DFPR(IND)*DSQRT(PD(IND)/VI(IND))*CV(IND)
C     IF(FEX(IND).NE.0.) FD(IND) = FI(IND) - FEX(IND)*CV(IND)
      FEXC     = FEX(IND)
      IF(FEXC.EQ.0..and. pd(ind) .gt. pst(ind))
     1   FEXC = DFPR(IND)*DSQRT((PD(IND)-PST(IND))/VI(IND))
      FEXC     = FEXC * CV(IND)
      IF(FEXC.GT.FI(IND)) FEXC = FI(IND)
      FD(IND)  = FI(IND+1) + FEXC
      VX       = VI(IND)*TD(IND)/TI(IND)
      WGI(IND) = WG(IND)
      CALL VHTXFR(IND,VX,FI(IND))
      FD(IND)  = FI(IND) - FEXC
      IF(BACK) FD(IND) = FI(IND+1)
      IF (.NOT. CALCZ(IND)) ZD(IND)  = ZI(IND)
      IF (CALCZ(IND)) ZD(IND) = ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      QD(IND)  = VD(IND)*FD(IND)
      CALL TAUCAL(IND)
      RETURN
      END
