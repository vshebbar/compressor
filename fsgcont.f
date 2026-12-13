c member name  sgcont
      real*8 function fsgcont(indc,indm1,indm2,indm3,vic)
      implicit real*8 (a-h,o-z)
c
c     fuzzy logic surge control simulation
c
c  input---
c     indc - controller number
c     indm1 - component at which flow is measured
c     indm2 - component at which pi is measured
c     indm3 - component at which pd is measured
c    OR
c     indm1 - compressor whose surge margin is measured (accurate measurement is assumed).
c     indm2 - 0
c     indm3 - <unused>
c     vic - steady state valve position
c   uses---
c     diffd - design orifice dP (indm2 != 0)
c     ctid  - design orifice temperature (indm2 != 0)
c     cpid  - design orifice pressure (indm2 != 0)
c     qdes  - design orifice volume flow (indm2 != 0)
c     ratio - slope of surge line
c     bias  - intercept of surge line
c     setp  - control line surge margin
c        NOTE: if indm2 is nonzero, ratio & bias define the control line instead
#include "ELEIIHCO"
      integer nn(100)
      real*8 oc(100)
      data    nn     /100*0/
      data oc     /100*0./
      if (nn(indc) .le. 0) then
         oc(indc)   = diffd(indc)*ctid(indc)/wgd(indm1)/cpid(indc)/
     .                qdes(indc)**2
         nn(indc)   = 1
      end if
      if (indm2 .ne. 0) then
         diff(indc) = oc(indc)*wg(indm1)*pi(indm1)*qi(indm1)**2/
     &      ti(indm1)
         diff(indc) = dmin1(diff(indc)/diffd(indc),1d0)
         diff(indc) = diff(indc)*ctid(indc)/ti(indm1)
         diff(indc) = dmin1(diff(indc),1d0)
         hm         = diff(indc) ! normalized orifice pressure drop
         dp         = pd(indm3) - pi(indm2)
         dp         = dmin1(dp/smr(indc),1d0)
         hc         = (dp - bias(indc)) / ratio(indc) *
     &                   (1. + setp(indc)) ! minimum permissible orifice pressure drop
         hc         = dmin1(1d0,dmax1(0d0,hc)) ! restrict range to reasonable values
      else
         hm         = dmin1((1. + smg(indm1)) * 0.5, 1d0)
         hc         = dmin1((1. + setp(indc)) * 0.5, 1d0)
      end if
      out         = pidf(indc, hm, hc, vic, setp(indc))
      fsgcont     = valve(indc,out)
      return
      end
c member name  pidf
      real*8 function pidf(ind,senv,set,vic,smgsp)
      implicit real*8 (a-h,o-z)
c
c      pid control with anti-reset windup and fuzzy logic for surge control
c
#include "ELEIIHCO"
      real*8 itf(15)
      real*8 yout(100)
      data yout     /100*0./
      data itf/7.,
     &   -1.00, -.6666667, -.3333333, 0.00, 0.3333333,  1.00,  4.00,
     &   20.00, 7.0000000, 0.5000000, 0.00, -.5000000, -1.00, -1.00/
      if (rangh(ind) .gt. rangl(ind)) then
         sens(ind)    = range(ind,rangh(ind),rangl(ind),senv)
         sp           = range(ind,rangh(ind),rangl(ind),set)
      else
         sens(ind)    = senv
         sp           = set
      end if
      err(ind)     = sens(ind) - sp
      errp         = -err(ind)
      loc1         = 2500 + ind
      loc2         = 2600 + ind
      if (time .eq. 0) then
         timr(1,loc2) = vic * rest(ind)
           xt(1,loc2) = 0.
          yout(ind)   = vic
      end if
      if (dert(ind) .gt. 0.) then
         xeri = rldlg(loc1, errp, dert(ind), .1 * dert(ind))
         if (xeri .lt. errp) then
            xeri = 0.5 * (errp + xeri) 
            if (errp .gt. 0. .and. xeri .lt. 0.) xeri = 0.
         end if
	  else if (dert(ind) .lt. 0.) then ! derivative action only when approaching surge
         xeri = rldlg(loc1, errp, -dert(ind), -.1 * dert(ind))
         if (xeri .lt. errp) xeri = errp
      else
         xeri = errp
      end if
      xt(2,loc2)   = xeri
      gain = 100. / prop(ind)
      pout = xeri * gain
      if (pout .gt. 1.) pout = 1.
      if (pout .lt. -1) pout = -1.
      if (clim(ind) .ge. 0.) then
         xta = (xt(2,loc2) + xt(1,loc2)) / 2.
         if (smgsp .gt. 0) then ! calculate normalized surge margin and use itf for value to integrate
            sgp  = set / (1 + smgsp) ! surge point
            dev = set - sgp ! h deviation surge line to control line
            smgn = -xta / dev ! normalized surge margin
            xta = univc(1440+ind, itf, smgn) * dev ! scaled integrator input
         end if
         if (pout .ge. 0.) then
            prev = dmax1(rest(ind) * (0. - pout), timr(1,loc2))
         else
            prev = dmin1(rest(ind) * (1. - pout), timr(1,loc2))
         end if
         timr(2,loc2) = gain * xta * t + prev
         yout(ind)    = timr(2,loc2) / rest(ind)
         if (yout(ind) .lt. climlo(ind)) then
            yout(ind) = climlo(ind)
         else if (yout(ind) .gt. clim(ind)) then !  .and. xta .ge. 0.) then
            yout(ind) = clim(ind)
         end if
         timr(2,loc2) = rest(ind) * (yout(ind))
         pido(ind)    = pout + yout(ind)
         if (pido(ind) .lt. climlo(ind)) then
            pido(ind) = climlo(ind)
         else if (pido(ind) .gt. clim(ind)) then
            pido(ind)    = clim(ind)
         end if
      else
         pido(ind)    = -clim(ind)
         yout(ind)    = pido(ind) - pout
*        if (yout(ind) .lt. climlo(ind)) then
*           yout(ind) = climlo(ind)
*        else if (yout(ind) .gt. clim(ind)) then
*           yout(ind) = clim(ind)
*        end if
         timr(2,loc2) = rest(ind) * yout(ind)
      end if
      pidf         = pido(ind)
      pidi(ind)    = sp
      if (yout(ind) .lt. 0.) then
         ckprnt(ind) = 0.
      else if (yout(ind) .gt. 1.) then
         ckprnt(ind) = 1.
      else
         ckprnt(ind) = yout(ind)
      end if
      cpprnt(ind)  = xeri
      upprnt(ind)  = pout
      return
      end
     if (indm2 .ne. 0) then
         diff(indc) = oc(indc)*wg(indm1)*pi(indm1)*qi(indm1)**2/
     *      ti(indm1)
         diff(indc) = dmin1(diff(indc)/diffd(indc),1d0)
         diff(indc) = diff(indc)*ctid(indc)/ti(indm1)
         diff(indc) = dmin1(diff(indc),1d0)
         hm         = diff(indc) ! normalized orifice pressure drop
         dp         = pd(indm3) - pi(indm2)
         dp         = dmin1(dp/smr(indc),1d0)
         hc         = (dp - bias(indc)) / ratio(indc) *
     *                   (1. + setp(indc)) ! minimum permissible orifice pressure drop
         hc         = dmin1(1d0,dmax1(0d0,hc)) ! restrict range to reasonable values
      else
         hm         = dmin1((1. + smg(indm1)) * 0.5, 1d0)
         hc         = dmin1((1. + setp(indc)) * 0.5, 1d0)
      end if
      out         = pidf(indc, hm, hc, vic, setp(indc))
      fsgcont     = valve(indc,out)
      return
      end
c member name  pidf
      real*8 function pidf(ind,senv,set,vic,smgsp)
      implicit real*8 (a-h,o-z)
c
c      pid control with anti-reset windup and fuzzy logic for surge control
c
# 1 "./ELEIIHCO" 1 
      REAL *8 A, B, BG, BH, BIAS, BRGL, BT, CCINER, CKP, CKPP, CKPRNT,
     * CLIM, CPC, CPDD, CPG, CPID, CPPRNT, CT, CTDD, CTID, CV, DELP,
     * DERT, DFPR, DH, DHD, DIFF, DIFFD, DK, DL, DLPD, DOTN, DPDC, DQIN,
     * DTC, EF, EFD, EFSG, ERR, ERSP, FC, FD, FDD, FDT, FEX, FGES, FI,
     * FI2, FID, FIT, FOLD, FOLI, FSUM, GC, GHP, GHPD, HD, HDD, HDSG,
     * PAREAC, PBIAS, PC, PD, PDD, PDEDV, PDIDV, PEX, PFLO, PI, PID,
     * PIDI, PIDO, POPEN, PP, PR, PRD, PROP, PST, PY, QD, QDD, QDES, QI,
     * QID, QOL, QSGD, QSSG, QSST, QSTD, R, RANGH, RANGL, RATIO, RD,
     * REST, RPM, RPMD, S, SBIAS, SDEDV, SDIDV, SENS, SETP, SFP, SFT,
     * SHINER, SMG, SMR, SNDO, SPCON, SQF, SR, STIM, SVA, T, TAUD, TAUF,
     * TAUV, TAUV2, TCI, TCLOSE, TD, TDD, TI, TID, TIME, TIMR, TINT,
     * TOL, TOPEN, TOR, TR, TRD, TSR, U, UKP, UPPRNT, VCUTI, VCUTO, VD,
     * VDD, VFID, VI, VID, VK, VMW, VOL, VPD, VPDD, VPFLO, VPI, VPID,
     * VQD, VQI, VR, VRD, VTD, VTI, VTID, WK, WKD, WG, WGD, WGI, WIND,
     * XI, XK, XNDOT, XP, XSTG, XT, XV, ZD, ZDD, ZI, ZID, VC1, VCV, CC1,
     * CCV, CLIMLO
      LOGICAL FRONT, SPEED(10), CONTRL(20), CALCZ(100), DESGN(100),
     * CHECK, RAMPS, HPITR(10), EITR(100), EXTRAC(100), BACK,
     * TRACER(110), WGCHG(110), ISTART(20), CHKVLV(100)
      CHARACTER*8 CURDAT, CURTIM
      character*64 cdescr(100), vdescr(20), runttl
      character*80 notes(4)
      logical smstd ! flag for conventional (non-EDSCAN) surge margin definition
      logical interesting ! flag for interesting event (force print before/after)
      COMMON /SCALAR/ T, S, SQF, BH, B, PY, GC, BT, BG, NIT(10),
     * SPCON, NCO(10),
     * TOL, SHINER(10), PP(10), DQIN, NTB(10), INTB(10), IOL,
     * INCO(10), JCON(10), NX(20, 100), NBYP, IMAX, NSYS, NCON
      COMMON /TITLES/ CURDAT, CURTIM, ICONFG(100), IPAGE, LNCNT, NPART,
     * NCONT, NVALV, ICONT(100), LCONT(100), cdescr, vdescr, runttl,
     * notes
      COMMON /BLOGIC/ TIME, FRONT, SPEED, CONTRL, CALCZ, DESGN, CHECK,
     * RAMPS, HPITR, EITR, EXTRAC, BACK, TRACER, WGCHG, ISTART, CHKVLV,
     * smstd, interesting
      COMMON /DESIGN/ WGD(100), RD(100), DK(100), PC(100), CT(100),
     * PID(100), TID(100), VID(100), ZID(100), FID(100), QID(100),
     * PRD(100), TRD(100), VRD(100),
     * PDD(100), TDD(100), VDD(100), ZDD(100), FDD(100), QDD(100),
     * HDD(100), EFD(100), WKD(100), RPMD(100), GHPD(100), XSTG(100),
     *                                  SFP(100), SFT(100),
     * MAP(100), METHC(100), QSGD(100), QSTD(100), TAUV(100), SMR(100),
     * TAUV2(100), TOPEN(100), TCLOSE(100),
     * TSR(100), DHD(100), DTC(100), DFPR(100), DOTN(10),
     * PFLO(100), DLPD(100), VOL(100), DL(100), DPDC(100), U(100),
     * BRGL(100), WIND(100),                     A(100), TCI(100),
     * CPG(100), CPC(100), FC(100), CV(100),
     * VPID(20), VPDD(20), VTID(20), VFID(20), VK(20), VMW(20),
     * VC1(20), VCV(20), CC1(100), CCV(100)
      COMMON /PARAM2/ WGI(100)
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
# 63 "fsgcont.F" 2 
      real*8 itf(15)
      real*8 yout(100)
      data yout     /100*0./
      data itf/7.,
     *   -1.00, -.6666667, -.3333333, 0.00, 0.3333333,  1.00,  4.00,
     *   20.00, 7.0000000, 0.5000000, 0.00, -.5000000, -1.00, -1.00/
      if (rangh(ind) .gt. rangl(ind)) then
         sens(ind)    = range(ind,rangh(ind),rangl(ind),senv)
         sp           = range(ind,rangh(ind),rangl(ind),set)
      else
         sens(ind)    = senv
         sp           = set
      end if
      err(ind)     = sens(ind) - sp
      errp         = -err(ind)
      loc1         = 2500 + ind
      loc2         = 2600 + ind
      if (time .eq. 0) then
         timr(1,loc2) = vic * rest(ind)
           xt(1,loc2) = 0.
          yout(ind)   = vic
      end if
      if (dert(ind) .gt. 0.) then
         xeri = rldlg(loc1, errp, dert(ind), .1 * dert(ind))
         if (xeri .lt. errp) then
            xeri = 0.5 * (errp + xeri) 
            if (errp .gt. 0. .and. xeri .lt. 0.) xeri = 0.
         end if
	  else if (dert(ind) .lt. 0.) then ! derivative action only when approaching surge
         xeri = rldlg(loc1, errp, -dert(ind), -.1 * dert(ind))
         if (xeri .lt. errp) xeri = errp
      else
         xeri = errp
      end if
      xt(2,loc2)   = xeri
      gain = 100. / prop(ind)
      pout = xeri * gain
      if (pout .gt. 1.) pout = 1.
      if (pout .lt. -1) pout = -1.
      if (clim(ind) .ge. 0.) then
         xta = (xt(2,loc2) + xt(1,loc2)) / 2.
         if (smgsp .gt. 0) then ! calculate normalized surge margin and use itf for value to integrate
            sgp  = set / (1 + smgsp) ! surge point
            dev = set - sgp ! h deviation surge line to control line
            smgn = -xta / dev ! normalized surge margin
            xta = univc(1440+ind, itf, smgn) * dev ! scaled integrator input
         end if
         if (pout .ge. 0.) then
            prev = dmax1(rest(ind) * (0. - pout), timr(1,loc2))
         else
            prev = dmin1(rest(ind) * (1. - pout), timr(1,loc2))
         end if
         timr(2,loc2) = gain * xta * t + prev
         yout(ind)    = timr(2,loc2) / rest(ind)
         if (yout(ind) .lt. climlo(ind)) then
            yout(ind) = climlo(ind)
         else if (yout(ind) .gt. clim(ind)) then !  .and. xta .ge. 0.) then
            yout(ind) = clim(ind)
         end if
         timr(2,loc2) = rest(ind) * (yout(ind))
         pido(ind)    = pout + yout(ind)
         if (pido(ind) .lt. climlo(ind)) then
            pido(ind) = climlo(ind)
         else if (pido(ind) .gt. clim(ind)) then
            pido(ind)    = clim(ind)
         end if
      else
         pido(ind)    = -clim(ind)
         yout(ind)    = pido(ind) - pout
*        if (yout(ind) .lt. climlo(ind)) then
*           yout(ind) = climlo(ind)
*        else if (yout(ind) .gt. clim(ind)) then
*           yout(ind) = clim(ind)
*        end if
         timr(2,loc2) = rest(ind) * yout(ind)
      end if
      pidf         = pido(ind)
      pidi(ind)    = sp
      if (yout(ind) .lt. 0.) then
         ckprnt(ind) = 0.
      else if (yout(ind) .gt. 1.) then
         ckprnt(ind) = 1.
      else
         ckprnt(ind) = yout(ind)
      end if
      cpprnt(ind)  = xeri
      upprnt(ind)  = pout
      return
      end
