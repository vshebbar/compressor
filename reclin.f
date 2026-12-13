C MEMBER NAME  RECLIN
      SUBROUTINE RECLIN(INDV,INDX,INDD,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     RECYCLE OR BLOWOFF FLOW CALCULATION - FLOW ITERATION
C
C  INPUT---
C     INDV - RECYCLE/BLOWOFF VALVE NUMBER
C     INDX - COMPONENT NUMBER TO RECYCLE FLOW INTO
C            OR 0 IF A BLOWOFF VALVE
C            OR -(SILENCER COMPONENT NUMBER)
C     INDD - COMPONENT NUMBER TO RECYCLE FLOW FROM
C     INDC - ANTISURGE CONTROLLER NUMBER
#include "/home/edscan/src/ELEIIHCO"
      LOGICAL DUMMY,SSERCH,SERCH
      INTEGER IPASS(30)
      DATA    IPASS    /30*0/
      ind = abs(indv)
      IF(INDX.NE.0) INDU=IABS(INDX)
      IF(INDX.NE.0) NX(IND,INDU) = INDD
      IF(INDX.EQ.0) INDU = INCO(NSYS)
      IF(INDX.EQ.0) NX(IND,INDU) = 0
      NX(IND,INDD) = -1
      IF(IPASS(IND).GT.0) GO TO 100
      IF(IND.GT.NVALV) NVALV = IND
      FTURB = DMAX1(1D1,.005*FI2(IND))
      DUMMY      = SSERCH(10+IND,15,3,IMAX,FTURB)
      IPASS(IND) = 1
      if (fi2(ind) .lt. 0.) goto 300
      GO TO 200
  100 VPI(IND)   = PI(INDD)
      VTI(IND)   = TD(INDD)
      IF (INDX .GT. 0) THEN
         if (pst(indu) .ne. 0.) then
            vpd(ind) = pst(indu)
         else
            VPD(IND) = PD(INDU)
         end if
      ELSE
         VPD(IND) = PI(INDU)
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
         FCAL       = -BVALVE(IND,PAREAC(INDC),VPd(IND),VPi(IND),
     .               VTI(IND),INDD,TAUV(INDC),INDC)
         LEH        = ((FI2(IND)-FCAL)/dmax1(1d-1,20.*TOL))
         CONTRL(IND) = SERCH(IND+10,LEH,FI2(IND),FCAL)
c        IF(FI2(IND).GE..0) FI2(IND) = .0
  300    IF(CONTRL(IND)) IPASS(IND) = 0
         IF(INDX.NE.0) FIT(IND,INDU) = 0
         IF(INDX.NE.0) FdT(IND,INDU) = -FI2(IND)
         IF(INDX.NE.0) CALL FSUM$S(INDU,1)
         IF(INDX.NE.0) CALL FSUM$S(INDU,2)
         FiT(IND,INDD) = -FI2(IND)
         FDT(IND,INDD) = 0
      else
         FCAL       = BVALVE(IND,PAREAC(INDC),VPI(IND),VPD(IND),
     .               VTI(IND),INDD,TAUV(INDC),INDC)
         LEH        = ((FI2(IND)-FCAL)/dmax1(1d-1,20.*TOL))
         CONTRL(IND) = SERCH(IND+10,LEH,FI2(IND),FCAL)
         IF(FI2(IND).LE.1d-10) FI2(IND) = 1d-10
  200    IF(CONTRL(IND)) IPASS(IND) = 0
         IF(INDX.NE.0) FIT(IND,INDU) = FI2(IND)
         IF(INDX.NE.0) FdT(IND,INDU) = 0
         IF(INDX.NE.0) CALL FSUM$S(INDU,1)
         IF(INDX.NE.0) CALL FSUM$S(INDU,2)
         FiT(IND,INDD) = 0
         FDT(IND,INDD) = FI2(IND)
      end if
      CALL FSUM$S(INDD,1)
      CALL FSUM$S(INDD,2)
      IF(.NOT.CONTRL(IND)) RETURN
      if (.not. calcz(indd)) then
         VQI(IND)   = FI2(IND) * VD(INDD) * PD(INDD) / PI(INDD)
         VQD(IND)   = VQI(IND) * VPI(IND) / VPD(IND)
      else
         zv = zcalc(vpi(ind)/pc(indd),vti(ind)/ct(indd))
         vv = zv * r(indd) * vti(ind) / (vpi(ind) * sqf)
         vqi(ind) = vv * fi2(ind)
         vtd(ind) = vti(ind)
         zv = zcalc(vpd(ind)/pc(indd),vtd(ind)/ct(indd))
         vv = zv * r(indd) * vtd(ind) / (vpd(ind) * sqf)
         vqd(ind) = vv * fi2(ind)
      end if
      RETURN
      END
