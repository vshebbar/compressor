C MEMBER NAME  XRECLIN
      subroutine xreclin(ind,indx,indd,indc,indcol,indor)
      implicit real*8 (a-h,o-z)
c
c     recycle or blowoff flow calculation - flow iteration
c
c  input---
c     ind - recycle/blowoff valve number
c     indx - component number to recycle flow into
c            or 0 if a blowoff valve
c            or -(silencer component number)
c     indd - component number to recycle flow from
c     indc - antisurge controller number
c     indcol - component number of upstream recycle cooler
c     indor - component number of upstream orifice
c        orifice is downstream of cooler if both are present
#include "/home/edscan/src/ELEIIHCO"
      logical dummy,sserch,serch,fcfl
      integer ipass(30)
      data    ipass    /30*0/
      if(indx.ne.0) indu=iabs(indx)
      if(indx.ne.0) nx(ind,indu) = indd
      if(indx.eq.0) indu = inco(nsys)
      if(indx.eq.0) nx(ind,indu) = 0
      nx(ind,indd) = -1
      if(ipass(ind).gt.0) go to 100
      if(ind.gt.nvalv) nvalv = ind
      fturb = dmax1(1d1,.005*fi2(ind))
      dummy      = sserch(10+ind,15,3,imax,fturb)
      ipass(ind) = 1
      if (indcol .ne. 0) then
         pi(indcol) = vpi(ind)
         ti(indcol) = vti(ind)
         incosave = inco(nsys)
         inco(nsys) = indcol
         intbsave = intb(nsys)
         intb(nsys) = indcol
         fgessave = fges(nsys)
         fges(nsys) = fi2(ind)
         fdsave = fd(indcol-1)
         fd(indcol-1) = fi2(ind)
         call dcoolr(indcol)
         inco(nsys) = incosave
         intb(nsys) = intbsave
         fges(nsys) = fgessave
         fd(indcol-1) = fdsave
         vpi(ind) = pd(indcol)
         vti(ind) = td(indcol)
         if (indx .ne. 0) nx(ind,indu) = indcol
      end if
      if (indor .ne. 0) then
         pi(indor) = vpi(ind)
         ti(indor) = vti(ind)
         incosave = inco(nsys)
         inco(nsys) = indor
         intbsave = intb(nsys)
         intb(nsys) = indor
         fgessave = fges(nsys)
         fges(nsys) = fi2(ind)
         call dvolum(indor)
         inco(nsys) = incosave
         intb(nsys) = intbsave
         fges(nsys) = fgessave
         vpi(ind) = pd(indor)
         if (indx .ne. 0) nx(ind,indu) = indor
      end if
      go to 200
  100 vpi(ind)   = pi(indd)
      vti(ind)   = td(indd)
      if (indx .gt. 0) then
         vpd(ind) = pd(indu)
      else
         vpd(ind) = pi(indu)
         if (indx .lt. 0) then
            xk(indu) = xk(indd)
            wg(indu) = wg(indd)
         end if
      end if
      if (indcol .ne. 0) then
         if (fi2(ind) .ge. 0.) then
            pi(indcol) = vpi(ind)
            ti(indcol) = vti(ind)
            incosave = inco(nsys)
            inco(nsys) = indcol
            intbsave = intb(nsys)
            intb(nsys) = indcol
            fgessave = fges(nsys)
            fges(nsys) = fi2(ind)
            fdsave = fd(indcol-1)
            fd(indcol-1) = fi2(ind)
            call dcoolr(indcol)
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
            fd(indcol-1) = fdsave
         else
            pturb = .005 * vpd(ind)
            dummy = sserch(82,7,3,imax,pturb)
            fcfl = .false.
            pi(indcol) = vpi(ind) + delp(indcol)
            ti(indcol) = td(indd)
            incosave = inco(nsys)
            inco(nsys) = indcol
            intbsave = intb(nsys)
            intb(nsys) = indcol
            fgessave = fges(nsys)
            fges(nsys) = -fi2(ind)
            fdsave = fd(indcol-1)
            fd(indcol-1) = fi2(ind)
            do while (.not. fcfl) ! {
               call dcoolr(indcol)
               leh = (pd(indcol) - vpi(ind)) / (.2 * tol)
               fcfl = serch(82, leh, pi(indcol), vpi(ind) - pd(indcol))
            end do ! }
            fi(indcol) = -fi(indcol)
            fd(indcol) = -fd(indcol)
            x = qi(indcol)
            qi(indcol) = -qd(indcol)
            qd(indcol) = -x
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
            fd(indcol-1) = fdsave
            pd(indcol) = pi(indcol)
            pi(indcol) = vpi(ind)
         end if
         vpi(ind) = pd(indcol)
         vti(ind) = td(indcol)
         if (indx .ne. 0) nx(ind,indu) = indcol
      end if
      if (indor .ne. 0) then
         if (fi2(ind) .ge. 0.) then
            pi(indor) = vpi(ind)
            ti(indor) = vti(ind)
            incosave = inco(nsys)
            inco(nsys) = indor
            intbsave = intb(nsys)
            intb(nsys) = indor
            fgessave = fges(nsys)
            fges(nsys) = fi2(ind)
            call dvolum(indor)
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
         else
            pturb = .005 * vpd(ind)
            dummy = sserch(82,7,3,imax,pturb)
            fcfl = .false.
            pi(indor) = vpi(ind) + delp(indor)
            ti(indor) = td(indd)
            incosave = inco(nsys)
            inco(nsys) = indor
            intbsave = intb(nsys)
            intb(nsys) = indor
            fgessave = fges(nsys)
            fges(nsys) = -fi2(ind)
            do while (.not. fcfl) ! {
               call dvolum(indor)
               leh = (pd(indor) - vpi(ind)) / (.2 * tol)
               fcfl = serch(82, leh, pi(indor), vpi(ind) - pd(indor))
            end do ! }
            fi(indor) = -fi(indor)
            fd(indor) = -fd(indor)
            x = qi(indor)
            qi(indor) = -qd(indor)
            qd(indor) = -x
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
            pd(indor) = pi(indor)
            pi(indor) = vpi(ind)
         end if
         vpi(ind) = pd(indor)
         if (indx .ne. 0) nx(ind,indu) = indor
      end if
      fip = fi2(ind)
         fcal       = bvalve(ind,pareac(indc),vpi(ind),vpd(ind),
     .               vti(ind),indd,tauv(indc),indc)
         leh        = ((fi2(ind)-fcal)/dmax1(.001*fcal,20.*tol))
         contrl(ind) = serch(ind+10,leh,fi2(ind),fcal)
         if(fi2(ind).le..0 .and. fip .ge. 0.) fi2(ind) = .0
  200    if(contrl(ind)) ipass(ind) = 0
         if(indx.ne.0) fit(ind,indu) = fi2(ind)
         if(indx.ne.0) fdt(ind,indu) = 0
         if(indx.ne.0) call fsum$s(indu,1)
         if(indx.ne.0) call fsum$s(indu,2)
         fit(ind,indd) = 0
         fdt(ind,indd) = fi2(ind)
      call fsum$s(indd,1)
      call fsum$s(indd,2)
      if(.not.contrl(ind)) return
      if (indor .ne. 0) then
         vqi(ind) = qd(indor)
      else if (indcol .ne. 0) then
         vqi(ind) = qd(indcol)
      else
         vqi(ind)   = fi2(ind) * vd(indd) * pd(indd) / pi(indd)
      end if
      vqd(ind)   = vqi(ind) * vpi(ind) / vpd(ind)
      return
      end
         wg(indu) = wg(indd)
         end if
      end if
      if (indcol .ne. 0) then
         if (fi2(ind) .ge. 0.) then
            pi(indcol) = vpi(ind)
            ti(indcol) = vti(ind)
            incosave = inco(nsys)
            inco(nsys) = indcol
            intbsave = intb(nsys)
            intb(nsys) = indcol
            fgessave = fges(nsys)
            fges(nsys) = fi2(ind)
            fdsave = fd(indcol-1)
            fd(indcol-1) = fi2(ind)
            call dcoolr(indcol)
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
            fd(indcol-1) = fdsave
         else
            pturb = .005 * vpd(ind)
            dummy = sserch(82,7,3,imax,pturb)
            fcfl = .false.
            pi(indcol) = vpi(ind) + delp(indcol)
            ti(indcol) = td(indd)
            incosave = inco(nsys)
            inco(nsys) = indcol
            intbsave = intb(nsys)
            intb(nsys) = indcol
            fgessave = fges(nsys)
            fges(nsys) = -fi2(ind)
            fdsave = fd(indcol-1)
            fd(indcol-1) = fi2(ind)
            do while (.not. fcfl) ! {
               call dcoolr(indcol)
               leh = (pd(indcol) - vpi(ind)) / (.2 * tol)
               fcfl = serch(82, leh, pi(indcol), vpi(ind) - pd(indcol))
            end do ! }
            fi(indcol) = -fi(indcol)
            fd(indcol) = -fd(indcol)
            x = qi(indcol)
            qi(indcol) = -qd(indcol)
            qd(indcol) = -x
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
            fd(indcol-1) = fdsave
            pd(indcol) = pi(indcol)
            pi(indcol) = vpi(ind)
         end if
         vpi(ind) = pd(indcol)
         vti(ind) = td(indcol)
         if (indx .ne. 0) nx(ind,indu) = indcol
      end if
      if (indor .ne. 0) then
         if (fi2(ind) .ge. 0.) then
            pi(indor) = vpi(ind)
            ti(indor) = vti(ind)
            incosave = inco(nsys)
            inco(nsys) = indor
            intbsave = intb(nsys)
            intb(nsys) = indor
            fgessave = fges(nsys)
            fges(nsys) = fi2(ind)
            call dvolum(indor)
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
         else
            pturb = .005 * vpd(ind)
            dummy = sserch(82,7,3,imax,pturb)
            fcfl = .false.
            pi(indor) = vpi(ind) + delp(indor)
            ti(indor) = td(indd)
            incosave = inco(nsys)
            inco(nsys) = indor
            intbsave = intb(nsys)
            intb(nsys) = indor
            fgessave = fges(nsys)
            fges(nsys) = -fi2(ind)
            do while (.not. fcfl) ! {
               call dvolum(indor)
               leh = (pd(indor) - vpi(ind)) / (.2 * tol)
               fcfl = serch(82, leh, pi(indor), vpi(ind) - pd(indor))
            end do ! }
            fi(indor) = -fi(indor)
            fd(indor) = -fd(indor)
            x = qi(indor)
            qi(indor) = -qd(indor)
            qd(indor) = -x
            inco(nsys) = incosave
            intb(nsys) = intbsave
            fges(nsys) = fgessave
            pd(indor) = pi(indor)
            pi(indor) = vpi(ind)
         end if
         vpi(ind) = pd(indor)
         if (indx .ne. 0) nx(ind,indu) = indor
      end if
      fip = fi2(ind)
         fcal       = bvalve(ind,pareac(indc),vpi(ind),vpd(ind),
     *               vti(ind),indd,tauv(indc),indc)
         leh        = ((fi2(ind)-fcal)/dmax1(.001*fcal,20.*tol))
         contrl(ind) = serch(ind+10,leh,fi2(ind),fcal)
         if(fi2(ind).le..0 .and. fip .ge. 0.) fi2(ind) = .0
  200    if(contrl(ind)) ipass(ind) = 0
         if(indx.ne.0) fit(ind,indu) = fi2(ind)
         if(indx.ne.0) fdt(ind,indu) = 0
         if(indx.ne.0) call fsum$s(indu,1)
         if(indx.ne.0) call fsum$s(indu,2)
         fit(ind,indd) = 0
         fdt(ind,indd) = fi2(ind)
      call fsum$s(indd,1)
      call fsum$s(indd,2)
      if(.not.contrl(ind)) return
      if (indor .ne. 0) then
         vqi(ind) = qd(indor)
      else if (indcol .ne. 0) then
         vqi(ind) = qd(indcol)
      else
         vqi(ind)   = fi2(ind) * vd(indd) * pd(indd) / pi(indd)
      end if
      vqd(ind)   = vqi(ind) * vpi(ind) / vpd(ind)
      return
      end
