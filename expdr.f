C MEMBER NAME  EXPDR
      SUBROUTINE EXPDR(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     GAS EXPANDER ON DRIVEN FLOW STREAM
C
C  INPUT---
C     COMPONENT NUMBER
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      CPG(IND)=RD(IND)*DK(IND)/BT/(DK(IND)-1.)
      DHD(IND)=GHPD(IND)/FID(IND)/EFD(IND)/3.929E-4/S
      SFP(IND)=-DHD(IND)/CPG(IND)/TID(IND)/(PRD(IND)**((DK(IND)-1.)/
     .         DK(IND))-1.)
      SFT(IND) = (TID(IND)-TDD(IND))/EFD(IND)*CPG(IND)/DHD(IND)
      if (dabs(sfp(ind) - 1.) .gt. 0.005 .or.
     &      dabs(sft(ind) - 1.) .gt. 0.005) then
         write (iout, 900) ind
         if (dabs(sfp(ind) - 1.) .gt. 0.005) then
            write (iout, 901) 'Specified', prd(ind), 'Power',
     &         ghpd(ind) / sfp(ind)
*           1 = -dhd / cpg / tid / (prd ** ((dk - 1) / dk) - 1)
*           prd ** ((dk - 1) / dk) = 1 - dhd / cpg / tid
*           prd = (1 - dhd / cpg / tid) ** (dk / (dk - 1))
            prc = (1. - dhd(ind) / cpg(ind) / tid(ind)) **
     &         (dk(ind) / (dk(ind) - 1.))
            write (iout, 901) 'Corrected', prc, 'Disch Pressure',
     &         pid(ind) * prc
         end if
         if (dabs(sft(ind) - 1.) .gt. 0.005) then
            write (iout, 902) 'Disch Temperature', tdd(ind),
     &         'Efficiency', efd(ind) * sft(ind)
            tdc = tid(ind) - (tid(ind) - tdd(ind)) / sft(ind)
            write (iout, 902) 'Efficiency', efd(ind),
     &         'Disch Temperature', tdc
         end if
      end if
      DESGN(IND)=.FALSE.
  100 CALL BLOCIN(IND)
      CALL EXPDRS(IND)
      TD(IND)  = TI(IND)-DH(IND)*EF(IND)*SFT(IND)/CPG(IND)
      PD(IND)  = PI(IND)*PR(IND)
      IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)  = ZD(IND)*R(IND)*TD(IND)/PD(IND)/SQF
      FD(IND)  = FI(IND)
      QD(IND)  = VD(IND)*FD(IND)
      GASHP    = 3.929E-4*DH(IND)*EF(IND)*FD(IND)*S
      GHP(IND) = GASHP-BRGL(IND)*(RPM(IND)/RPMD(IND))**2-
     .                 WIND(IND)*(RPM(IND)/RPMD(IND))**3
      TOR(IND)  = BH * GHP(IND) / (2. * PY * RPM(IND))
      RETURN
  900 format(' Check input for component ', i3)
  901 format('    At ', a, ' Pressure ratio', f10.4, ', ', a, ' is ',
     &   f10.2)
  902 format('    At specified ', a, f10.2, ', ', a, ' is ', f10.2)
      END
