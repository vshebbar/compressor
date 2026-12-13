      subroutine sscon(indv, smgi)
      implicit real*8 (a-h,o-z)
#include "ELEIIHCO"
      real*8 vcurve(11)
      real*8 smgp(100)
      data vcurve/5.,
     &    0.00,  0.10, 0.15, 0.20, 0.30,
     &   -1.00, -0.05, 0.00, 0.01, 0.01/
      rr = univc(1440+indv, vcurve, smgi)
      dm = smgi - smgp(indv)
      x = 0.30 - smgi
      if (x .gt. 0. .and. dm .lt. 0.) rr = rr + x * dm / t
      smgp(indv) = smgi
      if (rr .gt. 0.) then
         clim(indv) = ramp(clim(indv), rr, 0d0)
      else if (rr .lt. 0.) then
         clim(indv) = ramp(clim(indv), rr, -1d0)
      end if
      return
      end
