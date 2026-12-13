      subroutine segment(label, ic1, ic2, iv1, iv2, id1, id2)
      implicit real*8 (a-h,o-z)
      character*(*) label
      integer ic1, ic2, iv1, iv2
*
*     model segment documentation
*
*  input---
*     ic1, ic2 - number of first and last components of segment
*     iv1, iv2 - number of first and last valves in segment
*     id1, id2 - number of first and last components of driver
#include "ELEIIHCO"
      common /iout/ iout
      logical anycom, anyvlv
      character*4 confnm(21)
      data    confnm    /'VOLM','COMP','COOL','TURB','STCT','EXPT',
     .        'SURG','FLOW','PRES','SPGV','EXPD','PVOL','VALV',
     .        'TEMP','LOAD','MOTR','GENR','POSI','SPED','BRAK',
     .        'SLNC'/

      write (iout, 5000) RUNTTL
      if (ic1 .gt. 0) then
         write (iout, 5001) notes(1)
         if (pc(ic1) .eq. 0. .or. ct(ic1) .eq. 0.) then
            write (iout, 5002) zid(ic1), notes(2), xk(ic1), notes(3),
     &         wg(ic1), notes(4)
         else
            write (iout, 5003) pc(ic1), notes(2), ct(ic1), notes(3),
     &         xk(ic1), notes(4), wg(ic1)
         end if
         j = 0
         do i = ic1, ic2
            if (iconfg(i) .eq. 3) then
               j = j + 1
               write (iout, 5100) j, i, tci(i), cpc(i), fc(i), a(i),
     &            u(i)
            end if
         end do
         anycom = .false.
         anyvlv = .false.
         write (iout, 5200) label
         do i = ic1, ic2
            write (iout, 5201) confnm(iconfg(i)), i, vol(i), pid(i),
     &         tid(i), pdd(i), fid(i), cdescr(i)
            if (iconfg(i) .eq. 2 .or. iconfg(i) .eq. 11) anycom = .true.
            if (ccv(i) .ne. 0. .and. cc1(i) .ne. 0) anyvlv = .true.
         end do
         if (anycom) then
            write (iout, 5300)
            do i = ic1, ic2
               if (iconfg(i) .eq. 2) write (iout, 5301) i, cciner(i),
     &            hdd(i), 100. * efd(i), rpmd(i), brgl(i), qsgd(i)
               if (iconfg(i) .eq. 11) write (iout, 5302) i, cciner(i),
     &            100. * efd(i), rpmd(i), brgl(i), ghpd(i)
            end do
         end if
         if (anyvlv) then
            write (iout, 5350)
            do i = ic1, ic2
               if (ccv(i) .ne. 0. .and. cc1(i) .ne. 0)
     &            write (iout, 5351) confnm(iconfg(i)), i, ccv(i),
     &               cc1(i)
            end do
         end if
      end if
      if (iv1 .gt. 0) then
         write (iout, 5400)
         do i = iv1, iv2
            if (vcv(i) .ne. 0. .and. vc1(i) .ne. 0) then
               write (iout, 5401) i, vcv(i), vc1(i), vdescr(i)
            else
               write (iout, 5402) i, vtid(i), vpid(i), vpdd(i), vfid(i),
     &            vk(i), vmw(i), vdescr(i)
            end if
         end do
      end if
      if (id1 .gt. 0) then
         write (iout, 5500)
         do i = id1, id2
            write (iout, 5501) confnm(iconfg(i)), i, cciner(i), ghpd(i),
     &         brgl(i), rpmd(i), cdescr(i)
         end do
      end if
      return
 5000 format('1',a64,1x,'EDSCAN Model Summary')
 5001 format(/' Gas data',t48,a)
 5002 format('     Z = ', f7.3,t48,a/
     &       '     K = ', f7.3 ,t48,a/
     &       '     MW = ', f7.2,t48,a)
 5003 format('     Pc = ', f7.2, ' psia' ,t48,a/
     &       '     Tc = ', f7.2, ' deg R',t48,a/
     &       '     K = ', f7.3 ,t48,a/
     &       '     MW = ', f7.2)
 5100 format(' Cooler ', i2, ' data (component ', i2, ')' /
     &       '     Coolant temperature = ', f7.2, ' deg R'/
     &       '     Coolant Cp = ', f7.2, ' BTU/lb-deg R'/
     &       '     Coolant flow = ', f7.0, ' lb/min'/
     &       '     Heat transfer area, coefficient ', f7.0, ' ft2 @ ',
     &          f6.2, ' BTU/hr-ft2-R')
 5200 format(/' ', a/
     &       '     COMP  LOC Volume   Pi     Ti      Pd     Flow  Desc',
     &       'ription'/
     &       '               cu ft   psia    (R)    psia   lb/min')
 5201 format(5x, a4, ' (', i2, ')', f7.0, f7.2, f8.2, f7.2, f8.1, 1x, a)
 5300 format(/' Additional data for compressor & expander sections'/
     &       '     COMP  LOC Inertia  Head     Eff  Speed Brg Loss Sur',
     &       'ge Flow  Power'/
     &       '               slug-ft2 ft-lb/lb %    RPM    HP        I',
     &       'CFM       HP')
 5301 format('     COMP (', i2, ')', f8.2, f10.2, f5.1, f6.0, f5.0, 4x,
     &       f8.0)
 5302 format('     EXPD (', i2, ')', f8.2, 10x, f5.1, f6.0, f5.0, 14x,
     &       f9.1)
 5350 format(/' Additional data for in-line valves'/
     &       '     COMP  LOC  Cv      C1')
 5351 format(5x, a4, ' (', i2, ')', f8.1, f5.1)
 5400 format(/' Valves'/
     &       '     COMP  LOC  Cv      C1  Ti      Pi     Pd    Flow   ',
     &       'K     MW     Description'/
     &       '                            (R)    psia   psia  lb/min')
 5401 format('     Valv (', i2, ')', f8.1, f5.1, 42x, a)
 5402 format('     Valv (', i2, ')', 13x, 3f7.2, f7.0, f6.3, f7.3, 1x,
     &       a)
 5500 format(/' Driver section'/
     &    '     COMP  LOC Inertia  Power   Brg Loss Speed Description'/
     &    '               slug-ft2 HP      HP       RPM')
 5501 format(5x, a4, ' (', i2, ')', f8.2, f9.0, f9.0, f6.0, 1x, a)
      end
c1) .eq. 0. .or. ct(ic1) .eq. 0.) then
            write (iout, 5002) zid(ic1), notes(2), xk(ic1), notes(3),
     *         wg(ic1), notes(4)
         else
            write (iout, 5003) pc(ic1), notes(2), ct(ic1), notes(3),
     *         xk(ic1), notes(4), wg(ic1)
         end if
         j = 0
         do i = ic1, ic2
            if (iconfg(i) .eq. 3) then
               j = j + 1
               write (iout, 5100) j, i, tci(i), cpc(i), fc(i), a(i),
     *            u(i)
            end if
         end do
         anycom = .false.
         anyvlv = .false.
         write (iout, 5200) label
         do i = ic1, ic2
            write (iout, 5201) confnm(iconfg(i)), i, vol(i), pid(i),
     *         tid(i), pdd(i), fid(i), cdescr(i)
            if (iconfg(i) .eq. 2 .or. iconfg(i) .eq. 11) anycom = .true.
            if (ccv(i) .ne. 0. .and. cc1(i) .ne. 0) anyvlv = .true.
         end do
         if (anycom) then
            write (iout, 5300)
            do i = ic1, ic2
               if (iconfg(i) .eq. 2) write (iout, 5301) i, cciner(i),
     *            hdd(i), 100. * efd(i), rpmd(i), brgl(i), qsgd(i)
               if (iconfg(i) .eq. 11) write (iout, 5302) i, cciner(i),
     *            100. * efd(i), rpmd(i), brgl(i), ghpd(i)
            end do
         end if
         if (anyvlv) then
            write (iout, 5350)
            do i = ic1, ic2
               if (ccv(i) .ne. 0. .and. cc1(i) .ne. 0)
     *            write (iout, 5351) confnm(iconfg(i)), i, ccv(i),
     *               cc1(i)
            end do
         end if
      end if
      if (iv1 .gt. 0) then
         write (iout, 5400)
         do i = iv1, iv2
            if (vcv(i) .ne. 0. .and. vc1(i) .ne. 0) then
               write (iout, 5401) i, vcv(i), vc1(i), vdescr(i)
            else
               write (iout, 5402) i, vtid(i), vpid(i), vpdd(i), vfid(i),
     *            vk(i), vmw(i), vdescr(i)
            end if
         end do
      end if
      if (id1 .gt. 0) then
         write (iout, 5500)
         do i = id1, id2
            write (iout, 5501) confnm(iconfg(i)), i, cciner(i), ghpd(i),
     *         brgl(i), rpmd(i), cdescr(i)
         end do
      end if
      return
 5000 format('1',a64,1x,'EDSCAN Model Summary')
 5001 format(/' Gas data',t48,a)
 5002 format('     Z = ', f7.3,t48,a/
     *       '     K = ', f7.3 ,t48,a/
     *       '     MW = ', f7.2,t48,a)
 5003 format('     Pc = ', f7.2, ' psia' ,t48,a/
     *       '     Tc = ', f7.2, ' deg R',t48,a/
     *       '     K = ', f7.3 ,t48,a/
     *       '     MW = ', f7.2)
 5100 format(' Cooler ', i2, ' data (component ', i2, ')' /
     *       '     Coolant temperature = ', f7.2, ' deg R'/
     *       '     Coolant Cp = ', f7.2, ' BTU/lb-deg R'/
     *       '     Coolant flow = ', f7.0, ' lb/min'/
     *       '     Heat transfer area, coefficient ', f7.0, ' ft2 @ ',
     *          f6.2, ' BTU/hr-ft2-R')
 5200 format(/' ', a/
     *       '     COMP  LOC Volume   Pi     Ti      Pd     Flow  Desc',
     *       'ription'/
     *       '               cu ft   psia    (R)    psia   lb/min')
 5201 format(5x, a4, ' (', i2, ')', f7.0, f7.2, f8.2, f7.2, f8.1, 1x, a)
 5300 format(/' Additional data for compressor & expander sections'/
     *       '     COMP  LOC Inertia  Head     Eff  Speed Brg Loss Sur',
     *       'ge Flow  Power'/
     *       '               slug-ft2 ft-lb/lb %    RPM    HP        I',
     *       'CFM       HP')
 5301 format('     COMP (', i2, ')', f8.2, f10.2, f5.1, f6.0, f5.0, 4x,
     *       f8.0)
 5302 format('     EXPD (', i2, ')', f8.2, 10x, f5.1, f6.0, f5.0, 14x,
     *       f9.1)
 5350 format(/' Additional data for in-line valves'/
     *       '     COMP  LOC  Cv      C1')
 5351 format(5x, a4, ' (', i2, ')', f8.1, f5.1)
 5400 format(/' Valves'/
     *       '     COMP  LOC  Cv      C1  Ti      Pi     Pd    Flow   ',
     *       'K     MW     Description'/
     *       '                            (R)    psia   psia  lb/min')
 5401 format('     Valv (', i2, ')', f8.1, f5.1, 42x, a)
 5402 format('     Valv (', i2, ')', 13x, 3f7.2, f7.0, f6.3, f7.3, 1x,
     *       a)
 5500 format(/' Driver section'/
     *    '     COMP  LOC Inertia  Power   Brg Loss Speed Description'/
     *    '               slug-ft2 HP      HP       RPM')
 5501 format(5x, a4, ' (', i2, ')', f8.2, f9.0, f9.0, f6.0, 1x, a)
      end
