C MEMBER NAME  AXCOM
      SUBROUTINE AXCOM(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     AXIAL COMPRESSOR PERFORMANCE CALCULATIONS
C
C  INPUT---
C     IND    - COMPONENT NUMBER
C
C  NOTE---
C     THE DESIGN POINT FOR THIS COMPONENT IS THE AERODYNAMIC DESIGN POINT
C     THE AXIAL COMPRESSOR, NOT THE SYSTEM DESIGN OPERATING POINT
#include "ELEIIHCO"
      IF(.NOT.DESGN(IND)) GO TO 100
C
C     DESIGN POINT
C
      CALL SETIN(IND)
      CALL SCFAC(IND,ZID(IND),TID(IND))
      PEXPD      = EFD(IND)*DK(IND)/(DK(IND)-1.)
      ZRT        = ZID(IND)*RD(IND)*TID(IND)
      SFP(IND)   = HDD(IND)/ZRT/PEXPD/(PRD(IND)**(1./PEXPD)-1.)
      GHPD(IND)  = FID(IND)*HDD(IND)/EFD(IND)/BH
      DESGN(IND) = .FALSE.
  100 CONTINUE
C
C     COMPRESSOR OPERATING POINT CALCULATIONS
C
      CALL BLOCIN(IND)
      IF(FI(NCO(NSYS)).LE.0.) GOTO 200
      IF(TIME.EQ.0. .AND. FI(NCO(NSYS)).EQ.FSUM(NCO(NSYS),2)
     . .AND. IND.EQ.INCO(NSYS) .AND. PI(NCO(NSYS)) .LE. PD(NCO(NSYS)))
     . FGES(NSYS) =FSUM(NCO(NSYS),2)
  200 IF(IND.GT.INCO(NSYS)) FI(IND)=FD(IND-1)
      IF(IND.EQ.INCO(NSYS)) FI(IND)=FGES(NSYS)
      IF(IND.EQ.INCO(NSYS)) QI(IND)=FI(IND)*VI(IND)
      FD(IND)=FI(IND)
      CALL ACOMPR(IND)
      IF (EF(IND) .LT. .01) EF(IND) = .01
      PEXP       = EF(IND)*XK(IND)/(XK(IND)-1.)
      HD(IND)    = ZI(IND)*TI(IND)*R(IND)*PEXP*(PR(IND)**(1./PEXP)-1.)*
     .             SFP(IND)
      TR(IND)    = PR(IND)**(SFT(IND)/PEXP)
      PD(IND)    = PR(IND)*PI(IND)
      TD(IND)    = TR(IND)*TI(IND)
      DELP(IND)  = PD(IND) - PI(IND)
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/PD(IND)/SQF
      VR(IND)    = VI(IND)/VD(IND)
      QD(IND)    = QI(IND)/VR(IND)
*     SMG(IND)   = 1. - QSSG(IND)/QI(IND)
      x = qi(ind) - qssg(ind)
      if (smstd) then
         if (x .ge. qssg(ind)) then
            smg(ind) = 1.
         else
            smg(ind) = x / qssg(ind)
         end if
      else
         if (-x .ge. qi(ind)) then
            smg(ind) = -1.
         else
            smg(ind) = x / qi(ind)
         end if
      end if
      GASHP      = FI(IND)*HD(IND)/EF(IND)/BH
      GHP(IND)   = -GASHP - BRGL(IND)*(RPM(IND)/RPMD(IND))**2
      TOR(IND)   = BH*GHP(IND)/2./PY/RPM(IND)
      CALL TAUCAL(IND)
      RETURN
      END
