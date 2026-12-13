      subroutine rvalve(ind, rvsetp, indu, indc)
      implicit real*8 (a-h,o-z)
#include "/u/cjc/edscan/src/ELEIIHCO"

      if (pi(indu) .le. rvsetp .or. time .eq. 0.) then
         popen(indc) = 0.
      else
         popen(indc) = amin1(1., 10. * (pi(indu) / rvsetp - 1.))
      end if
      pareac(indc) = popen(indc)
      call reclin(ind,0,indu,indc)
      setp(indc)   = rvsetp
      clim(indc)   = 1.
      return
      end
