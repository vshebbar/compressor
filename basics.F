      subroutine source(ind)
      implicit real*8 (a-h,o-z)
*
*     flow source
*
*  INPUT---
*     IND - COMPONENT NUMBER
#include "ELEIIHCO"
      if (desgn(ind)) then
         call setin(ind)
         desgn(ind) = .false.
      end if
      pd(ind)    = pi(ind)
      td(ind)    = ti(ind)
      fi(ind)    = foli(ind)
      if (wg(ind) .eq. wgd(ind)) then
         r(ind) = rd(ind)
      else
         r(ind) = 1545. / wg(ind)
      end if
      if (calcz(ind)) then
         zi(ind) = zcalc(pi(ind) / pc(ind), ti(ind) / ct(ind))
      else
         zi(ind)    = zid(ind)
      end if
      vi(ind)    = (zi(ind) * r(ind) * ti(ind)) / (pi(ind) * sqf)
      qi(ind)    = fi(ind) * vi(ind)
      fd(ind)    = fi(ind)
      fold(ind)  = foli(ind)
      zd(ind)    = zi(ind)
      vd(ind)    = vi(ind)
      qd(ind)    = qi(ind)
      return
      end
      subroutine pdrop(ind)
      implicit real*8 (a-h,o-z)
*
*     pressure drop
*
*  INPUT---
*     IND - COMPONENT NUMBER
#include "ELEIIHCO"
      if (desgn(ind)) then
         call setin(ind)
         desgn(ind) = .false.
      end if
      call blocin(ind)
      foli(ind)  = fold(ind - 1)
      fi(ind)    = foli(ind) + fsum(ind, 1)
      fd(ind)    = fi(ind)
      fold(ind)  = fd(ind) - fsum(ind, 2)
      td(ind)    = ti(ind)
      flavg      = dmax1(0d0, sflavg(ind))
      delp(ind)  = dpdc(ind) * vi(ind) * (flavg / cv(ind))**2
      pd(ind)    = dmax1(1d-2, pi(ind) - delp(ind))
      r(ind)     = r(ind - 1)
      vd(ind)    = zd(ind) * r(ind) * td(ind) / (pd(ind) * sqf)
      qd(ind)    = fold(ind) * vd(ind)
      return
      end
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
