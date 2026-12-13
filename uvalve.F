C MEMBER NAME  UVALVE
      SUBROUTINE UVALVE(IND,NVI,NVO,NIC,NOC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PARALLEL VALVE SYSTEM FOR CVALVE TYPE APPLICATION
C
#include "ELEIIHCO"
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DO 110   I = NVI,NVO
      VPID(I)    = PID(IND)
      VPDD(I)    = PDD(IND)
      VMW(I)     = WGD(IND)
      VTID(I)    = TID(IND)
      VK(I)      = DK(IND)
  110 CONTINUE
      DESGN(IND) = .FALSE.
  100 CALL BLOCIN(IND)
      PD(IND)    = PR(IND)*PI(IND)
      FSUM$      = 0.0
      DO 200   J = NVI,NVO
      K          = J - NVI + NIC
      FI2(J)     = BVALVE(J,PAREAC(K),PI(IND),PD(IND),TI(IND),IND,
     .                      TAUV(K),K)
  200 FSUM$      = FSUM$ + FI2(J)
      A(IND)     = FSUM$
      TD(IND)    = TI(IND)
      IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/PD(IND)/SQF
      MAP(IND)   = NIC
      IF(ICONFG(NCO(NSYS)).NE.11.OR.JCON(NSYS).NE.5) GO TO 300
      FOLI(IND)  = DMAX1(1D-1,A(IND))
      J          = NCO(NSYS)
      DO 400 I = IND,J
      FOLD(I)    = TIMCC(I, FOLI(I), TAUF(I)) * PFLO(I)
      IF(I.EQ.J) GO TO 300
  400 FOLI(I+1)  = FOLD(I)
  300 CONTINUE
      CALL CHECKS(IND)
      QD(IND)    = FD(IND)*VD(IND)
      CALL TAUCAL(IND)
      RETURN
      END
