C MEMBER NAME  SDLVOL
      SUBROUTINE SDLVOL(IND,INDL,INDS,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SIDE STREAM VOLUME
C
C IND - COMPONENT NUMBER
C INDL - SIDELOAD VALVE NUMBER
C INDS - SIDELOAD STREAM SOURCE
C INDC - CONTROLLER NUMBER FOR SIDELOAD VALVE
#include "/home/edscan/src/ELEIIHCO"
      COMMON /IOUT/ IOUT
      logical old(100), lowflow(100), valve, dummy, fcfl, sserch, serch
      real*8 fflg(100)
      data old/100*.true./
      data fflg/100*0./
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      if (vol(inds) .ne. 0.) then
         old(ind) = .false.
         if (fex(ind) .ne. 0. .and. fex(inds) .eq. 0.) then
            fex(inds) = fex(ind)
            fex(ind) = 0.
            write (iout, 1000) ind, inds
 1000       format(' *** Old-style input corrected: fex moved from ',
     &         i2, ' to ', i2)
         end if
         if ((ccv(ind) .ne. 0 .and. cc1(ind) .ne. 0) .or.
     &         pid(ind) .gt. pdd(ind)) then
            call dvalv(ind, 0, foli(ind), ti(ind), pi(ind))
            call pvalv(ind, 0, foli(ind), ti(ind), pi(ind))
         end if
         pi(inds) = pid(inds)
      end if
      NX(INDL,IND)= INDS
      DESGN(IND)  = .FALSE.
  100 XKSV        = XK(IND)
      CALL BLOCIN(IND)
      XK(IND)     = XKSV
      FOLI(IND)   = FD(IND-1)
      if (old(ind)) then
      if (fex(inds) .ne. 0.) write (iout, 1100) inds
 1100 format(' *** Input mismatch: fex(', i2, ') is non-zero')
      if (time .eq. 0.) PD(IND)     = PD(IND-1)
      IF(TIME.EQ.0.) TD(IND) = TI(IND)
      if (time .eq. 0.) FI(INDS)    = FEX(IND) ! stream() will calculate mass flow in transient based on pressure drop
      PD(INDS)    = PD(IND)
      if (fex(ind) .lt. 0.) td(inds) = td(ind)
      if (time .gt. 0. .and. pi(ind) .gt. pi(inds)) then ! flow out of sidestream
         CALL VHTXFR(IND,VD(IND),FOLI(IND))
         td(inds)    = td(ind)
      end if
      CALL STREAM(INDS,INDC)
      IF(TRACER(NSYS)) WRITE(IOUT,2000) FI(IND),FI(INDS),PI(INDS)
 2000 FORMAT(T7,'FI=',F8.2,T30,'FSL=',F8.2,T53,'PSL=',F8.2)
      if (fi(inds) .ge. 0.) then
         FIT(INDL,IND)= fi(inds)
         FDT(INDL,IND)= 0.
      else
         FIT(INDL,IND)= 0.
         FDT(INDL,IND)= -fi(inds)
      end if
      CALL FSUM$S(IND,1)
      CALL FSUM$S(IND,2)
      FI(IND)      = FOLI(IND) + FSUM(IND,1)
      IF(TIME.EQ.0.) FD(IND) = FI(IND)
      VD(IND)      = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      CALL MOLWT(IND,VD(IND),FOLI(IND))
      CALL VHTXFR(IND,VD(IND),FOLI(IND))
      else
         nx(indl,inds) = ind
		 nx(indl,ind) = inds
         if (fex(ind) .ne. 0.) write (iout, 1100) ind
         FOLI(IND)   = FD(IND-1)
         if (time .eq. 0) PD(IND)     = PD(IND-1)
         fsave       = fges(nsys)
         fges(nsys)  = 0.
         if (time .eq. 0.) then
            td(ind)  = ti(ind)
            fit(indl, inds) = 0.
            call fsum$s(inds, 1)
            fflg(ind) = fex(inds) + fsum(inds,1) ! fflg is fixed in steady-state
         end if
         if ((ccv(ind) .ne. 0 .and. cc1(ind) .ne. 0) .or.
     &         pid(ind) .gt. pdd(ind)) then
            valve = .true.
         else
            valve = .false.
         end if
         if (pi(inds) .le. 0.)
     &      pi(inds) = pd(ind) + dmax1(0d0, pid(inds) - pdd(inds))
         if (time .eq. 0.) then
            pturb = dmax1(0.01d0, 0.01 * pd(ind))
         else
            pturb = dmax1(10d0, 0.01 * fflg(ind))
         end if
         dummy = sserch(85, 7, 3, imax, pturb)
         fcfl = .false.
         do while (.not. fcfl)
* set up flow from/to stream volume
            if (fflg(ind) .ge. 0.) then
               fit(indl, ind) = fflg(ind)
               fdt(indl, ind) = 0.
               fit(indl, inds) = 0.
               fdt(indl, inds) = fflg(ind)
            else
               fit(indl, ind) = 0.
               fdt(indl, ind) = -fflg(ind)
               fit(indl, inds) = -fflg(ind)
               fdt(indl, inds) = 0.
            end if
            call fsum$s(inds, 1)
            call fsum$s(inds, 2)
            fges(nsys) = dmax1(0d0, fflg(ind))
            call involv(inds, indc) ! first calculate sidestream drum conditions
            pi(ind) = pd(inds)
            call fsum$s(ind, 1)
            call fsum$s(ind, 2)
            fi(ind) = foli(ind) + fsum(ind,1)
            if (time .eq. 0.) fd(ind) = fi(ind)
            if (valve) then ! calculate flow from pressure ratio
               VD(IND)      = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
               CALL MOLWT(IND,VD(IND),FOLI(IND))
               CALL VHTXFR(IND,VD(IND),FOLI(IND))
               IF(CALCZ(IND))ZD(IND)=
     &            ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
               if (time .gt. 0. .and.
     &               abs(pd(ind) / pi(ind) - 1.) .lt. 0.001) then
                  lowflow(ind) = .true.
               else if (abs(pd(ind) / pi(ind) - 1.) .gt. 0.25) then
                  lowflow(ind) = .false.
               end if
               if (lowflow(ind)) then
                  pdsave = pd(ind)
                  if (fflg(ind) .gt. 0.) then
                     call pvalv(ind, 0, fflg(ind), td(inds), pi(ind))
                     pi(ind) = pdsave / pr(ind)
                  else
                     call pvalv(ind, 0, -fflg(ind), td(ind), pdsave)
                     pi(ind) = pdsave * pr(ind)
                  end if
                  dev = pd(ind) - pdsave
                  leh = dev / tol
                  pd(ind) = pdsave
               else
                  if (pi(ind) .gt. pd(ind)) then
                     pr(ind) = pd(ind) / pi(ind)
                     call dvalv(ind, 0, fx, td(inds), pi(ind))
                  else
                     pr(ind) = pi(ind) / pd(ind)
                     call dvalv(ind, 0, fx, td(ind), pd(ind))
                     fx = -fx
                  end if
                  dev = fx - fflg(ind)
                  leh = dev / dmax1(1d0, 20. * tol)
               end if
            else
               dev = pi(ind) - pd(ind)
               leh = - dev / tol
            end if
            if (time .eq. 0.) then
               fcfl = serch(85, leh, pi(inds), dev)
               if (fflg(ind) .gt. 0.) then
                  if (pi(inds) .lt. pd(ind)) pi(inds) = pd(ind)
               else
                  if (pi(inds) .gt. pd(ind)) pi(inds) = pd(ind)
               end if
               if (pi(inds) .lt. 0.01) pi(inds) = 0.01
            else
               leh = -leh
               fprev = fflg(ind)
               fcfl = serch(85, leh, fflg(ind), dev)
               if (fprev * fflg(ind) .lt. 0.) then
                  fflg(ind) = 0.
               else if (pd(inds) .gt. pd(ind)) then
                  if (fflg(ind) .le. 0.) fflg(ind) = 0.001
               else
                  if (fflg(ind) .ge. 0.) fflg(ind) = -0.001
               end if
            end if
         end do
         fges(nsys)  = fsave
         foli(ind) = fflg(ind)
         if (foli(ind) .ge. 0.) then
            ti(ind) = td(inds)
         else
            ti(ind) = td(ind)
         end if
         IF(CALCZ(IND))ZI(IND)=ZCALC(PI(IND)/PC(IND),TI(IND)/CT(IND))
         VI(IND)    = ZI(IND)*R(IND)*TI(IND)/(PI(IND)*SQF)
         QI(IND)    = FOLI(IND) * VI(IND)
         if (foli(ind) .lt. 0.) then
* fix displayed values when sidestream flange flow is reversed (out instead of in)
            fold(inds) = foli(ind)
            qd(inds) = qi(ind)
            fi(inds) = foli(inds) + fsum(inds,1) + foli(ind) ! don't count negative fold in fi
            fd(inds) = fold(inds) + fsum(inds,2)
         end if
         if (.not.valve) then
            VD(IND)      = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
            CALL MOLWT(IND,VD(IND),FOLI(IND))
            CALL VHTXFR(IND,VD(IND),FOLI(IND))
         end if
         IF(TRACER(NSYS)) WRITE(IOUT,2000) FI(IND),FI(INDS),PI(INDS)
      end if
      delp(ind) = pi(ind) - pd(ind)
      IF(CALCZ(IND))ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      IF(TIME.EQ.0.) DTC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     .                        TD(IND))
      QD(IND)      = VD(IND)*FD(IND)
      FOLD(IND)    = FD(IND) - FSUM(IND,2)
      RETURN
      END
 fit(indl, inds) = -fflg(ind)
               fdt(indl, inds) = 0.
            end if
            call fsum$s(inds, 1)
            call fsum$s(inds, 2)
            fges(nsys) = dmax1(0d0, fflg(ind))
            call involv(inds, indc) ! first calculate sidestream drum conditions
            pi(ind) = pd(inds)
            call fsum$s(ind, 1)
            call fsum$s(ind, 2)
            fi(ind) = foli(ind) + fsum(ind,1)
            if (time .eq. 0.) fd(ind) = fi(ind)
            if (valve) then ! calculate flow from pressure ratio
               VD(IND)      = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
               CALL MOLWT(IND,VD(IND),FOLI(IND))
               CALL VHTXFR(IND,VD(IND),FOLI(IND))
               IF(CALCZ(IND))ZD(IND)=
     *            ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
               if (time .gt. 0. .and.
     *               abs(pd(ind) / pi(ind) - 1.) .lt. 0.001) then
                  lowflow(ind) = .true.
               else if (abs(pd(ind) / pi(ind) - 1.) .gt. 0.25) then
                  lowflow(ind) = .false.
               end if
               if (lowflow(ind)) then
                  pdsave = pd(ind)
                  if (fflg(ind) .gt. 0.) then
                     call pvalv(ind, 0, fflg(ind), td(inds), pi(ind))
                     pi(ind) = pdsave / pr(ind)
                  else
                     call pvalv(ind, 0, -fflg(ind), td(ind), pdsave)
                     pi(ind) = pdsave * pr(ind)
                  end if
                  dev = pd(ind) - pdsave
                  leh = dev / tol
                  pd(ind) = pdsave
               else
                  if (pi(ind) .gt. pd(ind)) then
                     pr(ind) = pd(ind) / pi(ind)
                     call dvalv(ind, 0, fx, td(inds), pi(ind))
                  else
                     pr(ind) = pi(ind) / pd(ind)
                     call dvalv(ind, 0, fx, td(ind), pd(ind))
                     fx = -fx
                  end if
                  dev = fx - fflg(ind)
                  leh = dev / dmax1(1d0, 20. * tol)
               end if
            else
               dev = pi(ind) - pd(ind)
               leh = - dev / tol
            end if
            if (time .eq. 0.) then
               fcfl = serch(85, leh, pi(inds), dev)
               if (fflg(ind) .gt. 0.) then
                  if (pi(inds) .lt. pd(ind)) pi(inds) = pd(ind)
               else
                  if (pi(inds) .gt. pd(ind)) pi(inds) = pd(ind)
               end if
               if (pi(inds) .lt. 0.01) pi(inds) = 0.01
            else
               leh = -leh
               fprev = fflg(ind)
               fcfl = serch(85, leh, fflg(ind), dev)
               if (fprev * fflg(ind) .lt. 0.) then
                  fflg(ind) = 0.
               else if (pd(inds) .gt. pd(ind)) then
                  if (fflg(ind) .le. 0.) fflg(ind) = 0.001
               else
                  if (fflg(ind) .ge. 0.) fflg(ind) = -0.001
               end if
            end if
         end do
         fges(nsys)  = fsave
         foli(ind) = fflg(ind)
         if (foli(ind) .ge. 0.) then
            ti(ind) = td(inds)
         else
            ti(ind) = td(ind)
         end if
         IF(CALCZ(IND))ZI(IND)=ZCALC(PI(IND)/PC(IND),TI(IND)/CT(IND))
         VI(IND)    = ZI(IND)*R(IND)*TI(IND)/(PI(IND)*SQF)
         QI(IND)    = FOLI(IND) * VI(IND)
         if (foli(ind) .lt. 0.) then
* fix displayed values when sidestream flange flow is reversed (out instead of in)
            fold(inds) = foli(ind)
            qd(inds) = qi(ind)
            fi(inds) = foli(inds) + fsum(inds,1) + foli(ind) ! don't count negative fold in fi
            fd(inds) = fold(inds) + fsum(inds,2)
         end if
         if (.not.valve) then
            VD(IND)      = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
            CALL MOLWT(IND,VD(IND),FOLI(IND))
            CALL VHTXFR(IND,VD(IND),FOLI(IND))
         end if
         IF(TRACER(NSYS)) WRITE(IOUT,2000) FI(IND),FI(INDS),PI(INDS)
      end if
      delp(ind) = pi(ind) - pd(ind)
      IF(CALCZ(IND))ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      IF(TIME.EQ.0.) DTC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     *                        TD(IND))
      QD(IND)      = VD(IND)*FD(IND)
      FOLD(IND)    = FD(IND) - FSUM(IND,2)
      RETURN
      END
