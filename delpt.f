C MEMBER NAME  DELPT
      SUBROUTINE DELPT(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       MODIFIES MAP OUTPUT PARAMETERS FOR INLET CHANGES
C
      EXTERNAL GAMMA
      common/iout/iout
#include "ELEIIHCO"

      REAL*4 P,H,TT,SS,V,X,DUMMY
      COMMON P,H,TT,SS,V,X,DUMMY(15)
         DIMENSION SFE(100),SFDT(100)
      IF(.NOT.DESGN(IND)) GO TO 100
      TT       = TID(IND)-459.69
      P        = PID(IND)
      CALL PT
      HIN      = H
         SSIN     = SS
      DK(IND)  = GAMMA(PID(IND),HIN)
         P        = PDD(IND)
         SS       = SSIN
         CALL PS
         DHO      = HIN - H
C        TT       = TDD(IND)-459.69
C        CALL PT
C        DHC      = HIN - H
C        EFC      = DHC / DHO
C        SFE(IND) = EFC / EFD(IND)
C        GHPC     = FID(IND) * S * DHC / 2545.
C        SFH(IND) = GHPC / GHPD(IND)
         if (fid(ind) .le. 0) then
            dhc = efd(ind) * dho
            fid(ind) = ghpd(ind) * 2545. / (s * dhc)
            sfe(ind) = 1.
            write (iout, *) 'FID(',ind,') set to ', fid(ind)
         else
            DHC      = GHPD(IND) * 2545. / (S * FID(IND))
            EFC      = DHC / DHO
            if (efd(ind) .eq. 0.) then
               efd(ind) = efc
               write (iout, *) 'EFD(', ind, ') set to ', efd(ind)
            endif
            SFE(IND) = EFC / EFD(IND)
            if (abs(sfe(ind) - 1.) .gt. 0.01) then
               write (iout, *) 'Check input for ', ind, ':'
               write (iout, 300) 'Specified Flow  ', fid(ind), ' vs. ',
     &            fid(ind) * sfe(ind)
               write (iout, 300) 'Specified Power ', ghpd(ind), ' vs. ',
     &            ghpd(ind) / sfe(ind)
               write (iout, 300) 'Specified Eff.  ', efd(ind), ' vs. ', 
     &            efc, ': SFE = ', sfe(ind)
            endif
         endif
         H        = HIN - DHC
         CALL PH
         if (tdd(ind) .eq. 0.) tdd(ind) = tt + 459.69
         SFDT(IND) = (TID(IND) - TT - 459.69) / (TID(IND) - TDD(IND))
         if (abs(sfdt(ind) - 1.) .gt. 0.01) then
            write (iout, *) 'Check input for ', ind, ':'
            write (iout, 300) 'Specified Texh   ', tdd(ind), ' vs. ',
     &         tt + 459.69, ': SFdT = ', sfdt(ind)
         endif
      TSR(IND) = FID(IND)*EFD(IND)*S/GHPD(IND)
      DFPR(IND)= (DK(IND)-1.)/DK(IND)
      DHD(IND) =(GHPD(IND)*BG)/(FID(IND)*EFD(IND)*S)
      XK(IND)  = DK(IND)
      RETURN
  100 CONTINUE
      P        = PI(IND)
      TT       = TI(IND) - 459.69
	if (pi(ind) .lt. 0.001) goto 2
	if (pi(ind) .ge. 0.001) goto 3
2	write(6,1) ind, pi(ind), tt, pd(ind)
	write(0,1) ind, pi(ind), tt, pd(ind)
1	format(' delpt(',i3,'): pi = ',g12.5,', ti = ',g12.5,', pd = ',g12.5)
	call datap
	if (pi(ind) .lt. 0.001) pi(ind) = 0.001
	p = pi(ind)
	if (pd(ind) .lt. 0.001) pd(ind) = 0.001
3	continue
      CALL PT
      HIN      = H
      P        = PD(IND)
      CALL PS
      DHO      = HIN - H
      DHC      = DHO * EF(IND) * SFE(IND)
      IF (DHC .LT. 0.) DHC = 0.
      GHP(IND) = FI(IND) * S * DHC / 2545.
      H        = HIN - DHC
      CALL PH
      DT       = TI(IND) - TT - 459.69
      TD(IND)  = TI(IND) - DT * SFDT(IND)
      TT       = TD(IND) - 459.69
      CALL PT
C        TD(IND)  = TT + 459.69
      VD(IND)  = V
      ZD(IND)  = VD(IND)*PD(IND)*SQF/(R(IND)*TD(IND))
C     IF(PR(IND).EQ.0.)        PR(IND) = PRD(IND)
C     IF(XK(IND).NE.DK(IND)) DFPR(IND) = (XK(IND) - 1.)/XK(IND)
C     DTC(IND) = DFPR(IND)/DMAX1((PR(IND)**DFPR(IND) - 1.),.000001D0)
C     DP       = (PI(IND - 1) - PID(IND - 1))/PID(IND - 1)
C     DT       = (TI(IND)-TID(IND))/TID(IND)
C     DD       = (PD(IND) - PDD(IND))/PDD(IND)
C     GHPMAP   = GHP(IND)
C     IF (DP .NE. 0.) GHP(IND) = GHPMAP*DTC(IND)*DP + GHP(IND)
C     IF (DD .NE. 0.) GHP(IND) = -GHPMAP*DTC(IND)*DD + GHP(IND)
C     IF (GHP(IND).LE.0.) GHP(IND)=0.
C     IF (DT .EQ. 0.) GOTO 200
C     GHP(IND) = GHPMAP*DT + GHP(IND)
C     IF(GHP(IND).LE.0.) GHP(IND)=0.
  200 RETURN
  300 format(a, g14.7, a, g14.7, a, g14.7)
      END
