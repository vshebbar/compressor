      subroutine volume(ind)
      implicit real*8 (a-h,o-z)
*
*     volume
*
#include "/home/edscan/src/ELEIIHCO"
      real*8 vmic(100)
      data vmic/100*0./
      if (desgn(ind)) then
         call setin(ind)
         desgn(ind) = .false.
      end if
      call blocin(ind)
      if (vol(ind) .le. 1.) vol(ind) = 1.
      foli(ind)  = fold(ind - 1)
      fi(ind)    = foli(ind) + fsum(ind, 1)
      if (time .eq. 0.) then
         td(ind) = pi(ind)
         pd(ind) = pi(ind)
         if (pd(ind) .lt. pst(ind)) pd(ind) = pst(ind)
         fd(ind) = fi(ind)
      end if
*     fd(ind) is iteration parameter for volume in transient
      zd(ind)    = zi(ind)
      vd(ind)    = zd(ind) * r(ind) * td(ind) / (pd(ind) * sqf)
      call molwt(ind, vd(ind), foli(ind))
      call vhtxfr(ind, vd(ind), foli(ind))
      if (time .eq. 0.) vmic(ind) = vol(ind) / vd(ind)
      qi(ind)    = foli(ind) * vi(ind)
      ferr       = (fi(ind) - fd(ind)) / s
      vmcal      = trint(ind, ferr, vmic(ind))
      fold(ind)  = fd(ind) - fsum(ind, 2)
      qd(ind)    = fold(ind) * vd(ind)
      return
      end
