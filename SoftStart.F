C MOTOR with Soft Starter
      SUBROUTINE SoftStart(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      REAL*8 DAT(1020,20)
CPR   COMMON /MOTOR$/ DAT /* PR1ME */
      INTEGER IND,NDAT   ,IDAT(100)
      real*4 stdmot(52)
      DATA        NDAT/0/,IDAT    /100*0/
      data stdmot/
     &   0.00, 0.30, 0.40, 0.50, 0.60, 0.70, 0.80, 0.90, 0.92, 0.94,
     &         0.95, 0.96, 1.00,
     &   0.80, 0.80, 0.83, 0.88, 0.94, 1.04, 1.20, 1.60, 1.80, 1.98,
     &         2.00, 1.98, 0.00,
     &   0.00, 0.30, 0.40, 0.50, 0.60, 0.70, 0.80, 0.90, 0.92, 0.94,
     &         0.95, 0.96, 1.00,
     &   0.80, 0.80, 0.83, 0.88, 0.94, 1.04, 1.20, 1.60, 1.80, 1.98,
     &         2.00, 1.98, 0.00/
      IF (.NOT. DESGN(IND)) GO TO 100
      IF (IDAT(IND) .GT. 0) GO TO 10
      NDAT = NDAT + 1
      IDAT(IND) = NDAT
      CALL REDAT(DAT(1,NDAT))
      if (dat(1,ndat) .ne. 0) then
	     call redat(dat(1,ndat+1)) ! read motor current curve
      else
         write (iout, 900) ind
         dat(1,ndat) = 25
         do i = 1,13
            dat(i+1,ndat) = stdmot(i)
            dat(i+26,ndat) = stdmot(i+13)
            dat(i+1,ndat+1) = stdmot(i)
            dat(i+26,ndat+1) = stdmot(i+13)
            if (i .lt. 13) then
               dat(27-i,ndat) = 2. - stdmot(i)
               dat(52-i,ndat) = -stdmot(i+13)
               dat(27-i,ndat+1) = 2. - stdmot(i)
               dat(52-i,ndat+1) = -stdmot(i+13)
            end if
         end do
      end if
   10 DESGN(IND) = .TRUE.
  100 CONTINUE
      X$ = RPM(IND) / RPMD(IND)
      if (dat(1,idat(ind)) .gt. 2) then
		 current = univc(ind,dat(1,idat(ind)+1)),x$) ! find motor current
		 y$ = pf(ind) / current ! limit as fraction of actual
         TORR = UNIVC(IND,DAT(1,IDAT(IND)),X$)
		 if (y$ .lt. 1.) torr = torr * y$**2 ! reduce torque by square of current ratio
      else
         torr = famc(ind, dat(1,idat(ind)), x$, 0.01 * pi(ind)) ! use pi to indicate voltage %
      end if
      if (x$ .gt. 1. .and. torr .eq. 0.) then
         x$ = 2. - x$
         if (dat(1,idat(ind)) .gt. 2) then
            TORR = -UNIVC(IND,DAT(1,IDAT(IND)),X$)
         else
            torr = -famc(ind, dat(1,idat(ind)), x$, 0.01 * pi(ind)) ! use pi to indicate voltage %
         end if
      end if
      TOR(IND) = TORR * GHPD(IND) * BH / (2 * PY * RPMD(IND))
      GHP(IND) = TOR(IND) *2 * PY * RPM(IND) / BH
     .   - BRGL(IND) * (RPM(IND)/RPMD(IND))**2
     .   - WIND(IND) * (RPM(IND)/RPMD(IND))**3
      RETURN
  900 format(' WARNING: Using standard motor curve for component ', i3)
      END
