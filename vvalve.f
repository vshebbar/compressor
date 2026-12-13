C MEMBER NAME  VVALVE
      SUBROUTINE VVALVE(IND,NVI,NVO,NIC,NOC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PARALLEL VALVE SYSTEM FOR PVALVE TYPE APPLICATION
C
#include "ELEIIHCO"
      LOGICAL DUMMY,SSERCH,SERCH,FCONV
      REAL*8 FPZ(100)
      DATA FPZ     /100*0./
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DO 110   I = NVI,NVO
      VPID(I)    = PID(IND)
      VPDD(I)    = PDD(IND)
      VMW(I)     = WGD(IND)
      VTID(I)    = TID(IND)
      VK(I)      = DK(IND)
  110 CONTINUE
      FPZ(IND)   = .1
      DESGN(IND) = .FALSE.
  100 CALL BLOCIN(IND)
      FCONV      = .FALSE.
      DUMMY      = SSERCH(88,7,1,IMAX,1D-2)
  300 FSUM$      = 0.0
      DO 200   J = NVI,NVO
      K          = J - NVI + NIC
      PRV        = AVALVE(J,PAREAC(K),PI(IND),TI(IND),FPZ(IND),IND,
     .                      TAUV(K),K,FI2(J))
  200 FSUM$      = FSUM$ + FI2(J)
      LEH        = ((FSUM$ - FI(IND))/(20.*TOL))
      FCONV      = SERCH(88,LEH,FPZ(IND),FSUM$ - FI(IND))
      FPZ(IND)   = DMAX1(FPZ(IND),1D-6)
      FPZ(IND)   = DMIN1(FPZ(IND),1D0)
      IF(.NOT.FCONV) GO TO 300
      PD(IND)    = PRV * PI(IND)
      TD(IND)    = TI(IND)
      IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/PD(IND)/SQF
      QD(IND)    = VD(IND)*FD(IND)
      CALL TAUCAL(IND)
      RETURN
      END
