* member name  divolm
      subroutine divolm(ind,indc)
      implicit real*8 (a-h,o-z)
*
*     discharge volume with check and throttling or block valves
*
*  input---
*     ind - component number
*     indc - controller # for throttling valve (or 0 for block valve)
#include "/home/edscan/src/ELEIIHCO"
      logical dummy,sserch,serch,fcfl
      real*8 vmic(100)
      data vmic     /100*0./
      if (desgn(ind)) then
         call setin(ind)
         if (indc .ne. 0.) then
            call pvalv(ind,indc,fold(ind),ti(ind),pi(ind))
            call dvalv(ind,indc,fold(ind),ti(ind),pi(ind))
         end if
         desgn(ind) = .false.
      end if
      call blocin(ind)
      if (vol(ind) .le. 1.) vol(ind) = 1.
      foli(ind)  = fd(ind-1)
      fi(ind)    = foli(ind) + fsum(ind,1)
      fcfl       = .false.
      if (time .eq. 0.) pst(ind) = pi(ind)
      if (time .eq. 0.)  td(ind) = ti(ind)
      pturb      = .005*pi(ind)
      dummy      = sserch(82,15,3,imax,pturb)
      if (time .eq. 0.) fold(ind) = dmax1(fi(ind)-fsum(ind,2),0d0)
      if (indc .eq. 0.) then
         if(cv(ind).eq.0.) fold(ind)=.0
         if(time.eq.0. .and. (fold(ind).gt..0 .or. pi(ind).gt.pd(ind)))
     &      pst(ind)=dpdc(ind)*fold(ind)**2*vi(ind)/cv(ind)**2+pp(nsys)
         pd(ind)    = pp(nsys)
      else
         if(pareac(indc) .eq. 0) fold(ind)=.0
         if (time .ne. 0) goto 120
         if (fold(ind) .gt. .0) goto 110
         if (pi(ind) .le. pd(ind)) goto 120
  110    call pvalv(ind,indc,fold(ind),ti(ind),pst(ind))
         pst(ind)=pp(nsys)/pr(ind)
  120    pd(ind)    = pp(nsys)
      end if
      fd(ind)    = fold(ind) + fsum(ind,2)
      if(fold(ind).eq..0.and.time.eq.0.)  fi(ind)=fsum(ind,2)
      vx         = vi(ind)*td(ind)/ti(ind)
      call molwt(ind,vx,foli(ind))
      call vhtxfr(ind,vx,foli(ind))
      if (time .gt. 0.) then
         if (calcz(ind)) then
            zv = zcalc(pi(ind)/pc(ind),td(ind)/ct(ind))
         else
            zv = zi(ind)
         end if
      end if
  200 if (indc .eq. 0) then
         delp(ind)  = pst(ind) - pd(ind)
         if(delp(ind).le.0.) delp(ind)=0.
         if(time.gt.0.)fold(ind)=cv(ind)*dsqrt(delp(ind)/(vx*dpdc(ind)))
      else
         pr(ind)    = pd(ind)/pst(ind)
         if(pr(ind).ge.1.) pr(ind)=1.
         if(pr(ind).le.0.000001) pr(ind)=.000001
         if(time.gt.0.) call dvalv(ind,indc,fold(ind),td(ind),pst(ind))
      end if
      if (time .gt. 0. .and. pi(ind) .lt. pd(ind)) fold(ind) = 0.
      fd(ind)    = fold(ind) + fsum(ind,2)
      if(time.eq.0.) vmic(ind)=pi(ind)*sqf*vol(ind)/(zi(ind)*r(ind)*
     .                         ti(ind))
      ferr       = (fi(ind)-fd(ind))/s
      if(time.eq.0.) ferr = 0.
      vmcal      = trint(ind,ferr,vmic(ind))
      if(time.eq.0.) go to 300
      pexc       = vmcal*zv*r(ind)*td(ind)/(vol(ind)*sqf)
      leh        = ((pst(ind)-pexc)/(.2*tol))
      fcfl       = serch(82,leh,pst(ind),pexc)
	  if (pst(ind) .lt. 0.01) pst(ind) = 0.01
      if(.not.fcfl) go to 200
  300 continue
            if(calcz(ind))zd(ind)=zcalc(pd(ind)/pc(ind),td(ind)/ct(ind))
      vd(ind)    = zd(ind)*r(ind)*td(ind)/(pd(ind)*sqf)
      qd(ind)    = vd(ind)*fold(ind)
      return
      end
MMON /PARAM2/ WGI(100)
      COMMON /PARAMS/ WG(100), R(100), XK(100),
     * PI(100),TI(100),VI(100),ZI(100),FI(100),QI(100),FIT(20,100),
     * FI2(20), FGES(10), FOLI(100), FOLD(100),
     * PR(100), TR(100), VR(100),
     * PD(100),TD(100),VD(100),ZD(100),FD(100),QD(100),FDT(20,100),
     * HD(100), EF(100), WK(100), RPM(100), GHP(100), QOL(100),
     *       TOR(100), EFSG(100),HDSG(100),QSSG(100), QSST(100),
     *   SMG(100), XNDOT, SVA(100), WKSG(100),
     * SR(100), DH(100), FEX(100), PEX(100), VPFLO(100,10),
     *                             PST(100), VCUTI(100,10),
     * VCUTO(100, 10), POPEN(100), SETP(100),
     * DELP(100), TAUF(100)
     *,VPI(20), VPD(20), VTI(20), VTD(20), VQI(20), VQD(20)
      COMMON/DYN/ XT(2,2700),TIMR(2,2700),PROP(100),REST(100),DERT(100),
     *            RANGL(100), RANGH(100), UKP(100), CKP(100), CKPP(100),
     *            PIDO(100),CLIM(100),SENS(100),XP(2,100),TINT(2,100),
     *            SDIDV(100),SDEDV(100),PDIDV(100),PDEDV(100),
     *            DIFFD(100),QDES(100),PAREAC(100),DIFF(100),
     *            RATIO(100),PIDI(100),ERR(100),CKPRNT(100),CPPRNT(100),
     *    UPPRNT(100),BIAS(100),CTID(100),CPID(100),CTDD(100),CPDD(100),
     *    STIM(2,100), TAUD(100), ERSP(100), SBIAS(100), PBIAS(100),
     *    XI(3,100),SNDO(3,100),XV(2,100),CLIMLO(100)
      COMMON /FSUM_C/ FSUM(100,2)
      COMMON /SHAFTS/ ISHAFT(100), CCINER(100)
      REAL*8 LEH
# 11 "divolm.F" 2 
      logical dummy,sserch,serch,fcfl
      real*8 vmic(100)
      data vmic     /100*0./
      if (desgn(ind)) then
         call setin(ind)
         if (indc .ne. 0.) then
            call pvalv(ind,indc,fold(ind),ti(ind),pi(ind))
            call dvalv(ind,indc,fold(ind),ti(ind),pi(ind))
         end if
         desgn(ind) = .false.
      end if
      call blocin(ind)
      if (vol(ind) .le. 1.) vol(ind) = 1.
      foli(ind)  = fd(ind-1)
      fi(ind)    = foli(ind) + fsum(ind,1)
      fcfl       = .false.
      if (time .eq. 0.) pst(ind) = pi(ind)
      if (time .eq. 0.)  td(ind) = ti(ind)
      pturb      = .005*pi(ind)
      dummy      = sserch(82,15,3,imax,pturb)
      if (time .eq. 0.) fold(ind) = dmax1(fi(ind)-fsum(ind,2),0d0)
      if (indc .eq. 0.) then
         if(cv(ind).eq.0.) fold(ind)=.0
         if(time.eq.0. .and. (fold(ind).gt..0 .or. pi(ind).gt.pd(ind)))
     *      pst(ind)=dpdc(ind)*fold(ind)**2*vi(ind)/cv(ind)**2+pp(nsys)
         pd(ind)    = pp(nsys)
      else
         if(pareac(indc) .eq. 0) fold(ind)=.0
         if (time .ne. 0) goto 120
         if (fold(ind) .gt. .0) goto 110
         if (pi(ind) .le. pd(ind)) goto 120
  110    call pvalv(ind,indc,fold(ind),ti(ind),pst(ind))
         pst(ind)=pp(nsys)/pr(ind)
  120    pd(ind)    = pp(nsys)
      end if
      fd(ind)    = fold(ind) + fsum(ind,2)
      if(fold(ind).eq..0.and.time.eq.0.)  fi(ind)=fsum(ind,2)
      vx         = vi(ind)*td(ind)/ti(ind)
      call molwt(ind,vx,foli(ind))
      call vhtxfr(ind,vx,foli(ind))
      if (time .gt. 0.) then
         if (calcz(ind)) then
            zv = zcalc(pi(ind)/pc(ind),td(ind)/ct(ind))
         else
            zv = zi(ind)
         end if
      end if
  200 if (indc .eq. 0) then
         delp(ind)  = pst(ind) - pd(ind)
         if(delp(ind).le.0.) delp(ind)=0.
         if(time.gt.0.)fold(ind)=cv(ind)*dsqrt(delp(ind)/(vx*dpdc(ind)))
      else
         pr(ind)    = pd(ind)/pst(ind)
         if(pr(ind).ge.1.) pr(ind)=1.
         if(pr(ind).le.0.000001) pr(ind)=.000001
         if(time.gt.0.) call dvalv(ind,indc,fold(ind),td(ind),pst(ind))
      end if
      if (time .gt. 0. .and. pi(ind) .lt. pd(ind)) fold(ind) = 0.
      fd(ind)    = fold(ind) + fsum(ind,2)
      if(time.eq.0.) vmic(ind)=pi(ind)*sqf*vol(ind)/(zi(ind)*r(ind)*
     *                         ti(ind))
      ferr       = (fi(ind)-fd(ind))/s
      if(time.eq.0.) ferr = 0.
      vmcal      = trint(ind,ferr,vmic(ind))
      if(time.eq.0.) go to 300
      pexc       = vmcal*zv*r(ind)*td(ind)/(vol(ind)*sqf)
      leh        = ((pst(ind)-pexc)/(.2*tol))
      fcfl       = serch(82,leh,pst(ind),pexc)
	  if (pst(ind) .lt. 0.01) pst(ind) = 0.01
      if(.not.fcfl) go to 200
  300 continue
            if(calcz(ind))zd(ind)=zcalc(pd(ind)/pc(ind),td(ind)/ct(ind))
      vd(ind)    = zd(ind)*r(ind)*td(ind)/(pd(ind)*sqf)
      qd(ind)    = vd(ind)*fold(ind)
      return
      end
