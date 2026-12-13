C MEMBER NAME  RECLIN2
      SUBROUTINE RECLIN2(indv1,indv2,INDX,INDD,indc1,indc2)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     RECYCLE OR BLOWOFF FLOW CALCULATION - FLOW ITERATION
C
C  INPUT---
C     indv1 - first RECYCLE/BLOWOFF VALVE NUMBER
C     indv2 - second RECYCLE/BLOWOFF VALVE NUMBER
C     INDX - COMPONENT NUMBER TO RECYCLE FLOW INTO
C            OR 0 IF A BLOWOFF VALVE
C            OR -(SILENCER COMPONENT NUMBER)
C     INDD - COMPONENT NUMBER TO RECYCLE FLOW FROM
C     INDC1 - first ANTISURGE CONTROLLER NUMBER
C     INDC2 - second ANTISURGE CONTROLLER NUMBER
#include "/home/edscan/src/ELEIIHCO"
      LOGICAL DUMMY,SSERCH,SERCH
      INTEGER IPASS(30)
      DATA    IPASS    /30*0/
      ind1 = abs(indv1)
      ind2 = abs(indv2)
      IF(INDX.NE.0) INDU=IABS(INDX)
      IF(INDX.NE.0) NX(ind1,INDU) = INDD
      IF(INDX.NE.0) NX(ind2,INDU) = INDD
      IF(INDX.EQ.0) INDU = INCO(NSYS)
      IF(INDX.EQ.0) NX(ind1,INDU) = 0
      IF(INDX.EQ.0) NX(ind2,INDU) = 0
      NX(ind1,INDD) = -1
      NX(ind2,INDD) = -1
      IF(IPASS(ind1).GT.0) GO TO 100
      IF(ind1.GT.NVALV) NVALV = ind1
      IF(ind2.GT.NVALV) NVALV = ind2
      FTURB = DMAX1(1D1,.005*(FI2(ind1)+fi2(ind)))
      DUMMY      = SSERCH(10+ind1,15,3,IMAX,FTURB)
      IPASS(ind1) = 1
      if (fi2(ind) .lt. 0.) goto 300
      GO TO 200
  100 VPI(ind1)   = PI(INDD)
      VTI(ind1)   = TD(INDD)
      VPI(ind2)   = PI(INDD)
      VTI(ind2)   = TD(INDD)
      IF (INDX .GT. 0) THEN
         if (pst(indu) .ne. 0.) then
            vpd(ind1) = pst(indu)
         else
            vpd(ind1) = pd(indu)
         end if
         VPD(ind2) = vpd(ind1)
      ELSE
         VPD(ind1) = PI(INDU)
         VPD(ind2) = PI(INDU)
         if (indx .lt. 0) then
            xk(indu) = xk(indd)
            wg(indu) = wg(indd)
         end if
      END IF
      if (indv .lt. 0 .and.
     .      (vpi(ind) .lt. .995 * vpd(ind) .or. fi2(ind) .lt. 0.)) then
         if (indx .ne. 0) nx(ind,indu) = -1
         NX(IND,INDD) = iabs(indx)
         vti(ind) = td(indu)
         FCAL1      = BVALVE(ind1,PAREAC(INDC1),VPd(ind1),VPi(ind1),
     .               VTI(ind1),INDD,TAUV(INDC1),INDC1)
         FCAL2      = BVALVE(ind2,PAREAC(INDC2),VPd(ind2),VPi(ind2),
     .               VTI(ind2),INDD,TAUV(INDC2),INDC2)
         fcal       = fcal1 + fcal2
         fitot      = fi2(ind1) + fi2(ind2)
         LEH        = ((FI2(IND)-FCAL)/dmax1(1d-1,20.*TOL))
         CONTRL(ind1) = SERCH(ind1+10,LEH,FItot,FCAL)
         if (fcal .ne. 0.) then
            ratio1  = fcal1 / fcal
         else if (fi2(ind1) + fi2(ind2) .ne. 0.) then
            ratio1 = fi2(ind1) / (fi2(ind1) + fi2(ind2))
         else
            ratio1 = 0.5
         end if
         fi2(ind1) = ratio1 * fitot
         fi2(ind2) = (1. - ratio1) * fitot
c        IF(FI2(IND).GE..0) FI2(IND) = .0
  300    IF(CONTRL(IND)) IPASS(IND) = 0
         IF(INDX.NE.0) FIT(IND1,INDU) = 0
         IF(INDX.NE.0) FIT(IND2,INDU) = 0
         IF(INDX.NE.0) FdT(IND1,INDU) = -FI2(IND1)
         IF(INDX.NE.0) FdT(IND2,INDU) = -FI2(IND2)
         IF(INDX.NE.0) CALL FSUM$S(INDU,1)
         IF(INDX.NE.0) CALL FSUM$S(INDU,2)
         FiT(IND1,INDD) = -FI2(IND1)
         FiT(IND2,INDD) = -FI2(IND2)
         FDT(IND1,INDD) = 0
         FDT(IND2,INDD) = 0
      else
         FCAL1      = BVALVE(ind1,PAREAC(INDC1),VPI(ind1),VPD(ind1),
     .               VTI(ind1),INDD,TAUV(INDC1),INDC1)
         FCAL2      = BVALVE(ind2,PAREAC(INDC2),VPI(ind2),VPD(ind2),
     .               VTI(ind2),INDD,TAUV(INDC2),INDC2)
         fcal       = fcal1 + fcal2
         fitot      = fi2(ind1) + fi2(ind2)
         LEH        = ((FItot-FCAL)/(20.*TOL))
         CONTRL(ind1) = SERCH(ind1+10,LEH,FItot,FCAL)
         IF(FItot.LE..0) FItot = .0
         if (fcal .ne. 0.) then
            ratio1  = fcal1 / fcal
         else if (fi2(ind1) + fi2(ind2) .ne. 0.) then
            ratio1 = fi2(ind1) / (fi2(ind1) + fi2(ind2))
         else
            ratio1 = 0.5
         end if
         fi2(ind1) = ratio1 * fitot
         fi2(ind2) = (1. - ratio1) * fitot
  200    IF(CONTRL(ind1)) IPASS(ind1) = 0
         IF(INDX.NE.0) FIT(ind1,INDU) = FI2(ind1)
         IF(INDX.NE.0) FIT(ind2,INDU) = FI2(ind2)
         IF(INDX.NE.0) FDT(IND1,INDU) = 0
         IF(INDX.NE.0) FDT(IND2,INDU) = 0
         IF(INDX.NE.0) CALL FSUM$S(INDU,1)
         IF(INDX.NE.0) CALL FSUM$S(INDU,2)
         FIT(IND1,INDD) = 0
         FIT(IND2,INDD) = 0
         FDT(IND1,INDD) = FI2(IND1)
         FDT(IND2,INDD) = FI2(IND2)
      end if
      CALL FSUM$S(INDD,1)
      CALL FSUM$S(INDD,2)
      IF(.NOT.CONTRL(ind1)) RETURN
      zv         = zd(indd)
      if(calcz(indd)) zv=zcalc(vpi(ind1)/pc(indd),vti(ind1)/ct(indd))
      vv         = zv*r(indd)*vti(ind1)/(vpi(ind1)*sqf)
      VQI(ind1)   = FI2(ind1) * vv
      VQI(ind2)   = FI2(ind2) * vv
      if(calcz(indd)) zv=zcalc(vpd(ind1)/pc(indd),vti(ind1)/ct(indd))
      vv         = zv*r(indd)*vti(ind1)/(vpd(ind1)*sqf)
      VQD(ind1)   = FI2(ind1) * vv
      VQD(ind2)   = FI2(ind2) * vv
      RETURN
      END
