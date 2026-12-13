      subroutine sscon(indv, smgi)
* simple fuzzy logic anti-surge controller
      implicit real*8 (a-h,o-z)
#include "/home/edscan/src/ELEIIHCO"
      real*8 vcurve(15)
      real*8 smgp(100)
      real*8 ssconi(100)
      data vcurve/7.,
     &   -1.00, -.6666667, -.3333333, 0.00, 0.3333333, 0.66666667, 4.00,
     &   -2.00, -.7000000, -.0500000, 0.00, 0.0200000, 0.05000000, 0.05/
* must use bias here instead of setp because of interaction with sgcont() function which destroys setp
      ea = smgi - bias(indv) ! absolute error for proportional part of control
      en = ea / bias(indv) ! normalized error for ramp rate curve
      dm = smgi - smgp(indv) ! change in surge margin
      smgp(indv) = smgi
      x = 2.3333333 - en ! derivative weight factor
* apply derivative control only when surge margin is below 3.33333333 * setpoint and margin is decreasing
      if (x .gt. 0. .and. dm .lt. 0.) then
         der = x * dm * dert(indv) / t ! standard meaning of derivative time
      else
         der = 0
      end if
      if (prop(indv) .eq. 0.) prop(indv) = 0.001 ! prevent division by zero
      gain = 100. / abs(prop(indv))
      rr = gain * (univc(1441+indv, vcurve, en) / rest(indv) + der) ! standard-ish meaning of reset time
      if (prop(indv) .gt. 0.) then
         p = (ea + der)  * gain ! standard meaning of proportional band
         if (p .gt. 1.) then
            p = 1.
         else if (p .lt. -1.) then
            p = -1.
         end if
      else ! proportional band is zero or invalid: turn off proportional control
         p = 0.
      end if
      if (rr .gt. 0.) then
         ssconi(indv) = ramp(ssconi(indv), rr, 0d0)
      else if (rr .lt. 0.) then
         ssconi(indv) = ramp(ssconi(indv), rr, -1d0)
      end if
      x = ssconi(indv) + p
      if (x .gt. 0.) then
         x = 0.
      else if (x .lt. -1.) then
         x = -1.
      end if
      clim(indv) = x
      return
      end
