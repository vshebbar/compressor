      real*8 function sqcont(indc, indm, indv, setpt)
C
C     simplified quench controller
C
C  INPUT---
C     INDC - QUENCH CONTROLLER/VALVE NUMBER
C     INDM - COMPONENT WHOSE INLET TEMP IS MEASURED (IF > 0)
C     INDV - HOT GAS RECYCLE VALVE NUMBER FOR MIX TEMP CALC (IF > 0)
C     SETPT - TEMPERATURE SETPOINT
      implicit real*8 (a-h,o-z)
#include "/home/edscan/src/ELEIIHCO"
      icont(indc) = 14
      if (indv .ne. 0) then
         if (indm .ne. 0) then
            fol = foli(indm)
         else
            fol = 0.
         end if
         if (fi2(indv) + fi2(indc) + fol .gt. 0.
     &       .and. vpd(indc) .gt. 0.) then
            fr = fi2(indv)
            if (vti(indv) .ne. 0. .and. fr .eq. 0.) fr = 1e-8
            tm = tmix(vpi(indv), vti(indv), fr,
     &         vpi(indc), vti(indc), fi2(indc), 
     &         pi(indm), ti(indm), fol, vpd(indc))
         else if (indm .ne. 0) then
            tm = ti(indm)
         else
            tm = vtd(indc)
         end if
      else if (indm .ge. 0) then
         tm = ti(indm)
      else
         stop
      end if
      vic = 0.
      setp(indc) = setpt
      rangl(indc)= 460 + 32. - 180.
      rangh(indc)= 460 + 32. + 180.
      out        = pidc(indc, setp(indc), tm, vic)
      sqcont     = timcc(400+indc, out, tauv(indc))
      return
      end
