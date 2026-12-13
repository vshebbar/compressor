C MEMBER NAME  EXPDRS
      SUBROUTINE EXPDRS(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      REAL*8 DAT(1020,5), FPD(100), CCSD(100), TCSOLD(100)
      INTEGER IND, NDAT   , IDAT(100)
      DATA         NDAT/0/, IDAT     /100*0/
      IF(IDAT(IND).GT.0) GO TO 10
        NDAT = NDAT + 1
        IDAT(IND) = NDAT
        CALL EXPMAP(MAP(IND),DAT(1,NDAT),LOC, fpdes, ccsdes, tcsdes,
     &     efdes)
        fpdcal = FID(IND)*DSQRT(TID(IND))/PID(IND)
        FPD(IND) = fpdcal*DSQRT(RD(IND))*ZID(IND)**.25
        CCSD(IND) = RPMD(IND)/DSQRT(TID(IND))
        TCSOLD(IND) = RPMD(IND)/DSQRT(DHD(IND))
		fpdcal = fpdcal / 60.
        fpdev = abs(fpdcal - fpdes) / fpdes
        ccsdev = abs(ccsd(ind) - ccsdes) / ccsdes
        tcsdev = abs(tcsold(ind) - tcsdes) / tcsdes
        efdev = abs(efd(ind) - efdes)
        if (dmax1(fpdev, ccsdev, tcsdev, efdev) .gt. 0.01) then
           if (dabs(sfp(ind) - 1.) .le. 0.005 .and.
     &            dabs(sft(ind) - 1.) .gt. 0.005) then
              write (iout, 900)
           end if
           if (fpdev .gt. 0.01) write (iout, 901) fpd(ind), fpdes
           if (ccsdev .gt. 0.01) write (iout, 902) ccsd(ind), ccsdes
           if (tcsdev .gt. 0.01) write (iout, 903) tcsold(ind), tcsdes
           if (efdev .gt. 0.01) write (iout, 904) efd(ind), efdes
        end if
   10 CONTINUE
      CCS = RPM(IND)/DSQRT(TI(IND))
      IF (PST(IND).GT.0.) PR(IND) = PST(IND)/PI(IND)
      IF (PR(IND) .GE. 1.) PR(IND) = 1.
      A(IND) = FAMC(IND,DAT(1,IDAT(IND)),PR(IND),CCS/CCSD(IND))*FPD(IND)
      IF(JCON(NSYS).EQ.5) FI(IND)=A(IND)*PI(IND)/DSQRT(R(IND)*TI(IND))
     .                            /ZI(IND)**.25
      CPG(IND) = R(IND)*XK(IND)/BT/(XK(IND)-1.)
      IF(PR(IND).LE..01) PR(IND) = .01
      DH(IND) = -SFP(IND)*CPG(IND)*TI(IND)*(PR(IND)**((XK(IND)-1.)/
     .          XK(IND))-1.)
      IF (DH(IND) .LT. 1.) DH(IND) = 1.
      TCS = RPM(IND)/DSQRT(DH(IND))
      TCSOL = TCSOLD(IND)*TCSOLT(CCS/CCSD(IND))
      EF(IND) = EFD(IND)*FAMC(IND,DAT(LOC,IDAT(IND)),TCS/TCSOL,
     1          CCS/CCSD(IND))
      IF(EF(IND).LT..01) EF(IND) = .01
      RETURN
C NOTE: SAME LOCATION USED TWICE WITH FAMC
  900 format(' Check input for component ', i3)
  901 format ('   M*T**0.5/P is ', f10.4, ' map value is ', f10.4)
  902 format ('   N/T**0.5   is ', f10.4, ' map value is ', f10.4)
  903 format ('   N/dH**0.5  is ', f10.4, ' map value is ', f10.4)
  904 format ('   Efficiency is ', f10.4, ' map value is ', f10.4)
      END
