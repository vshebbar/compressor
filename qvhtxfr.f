# 1 "qvhtxfr.F"

C MEMBER NAME  QVHTXFR
      SUBROUTINE QVHTXFR(IND,VX,FX)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     VOLUME HEAT TRANSFER
C
C      09/13/84 (CJC) CONVERT TO NON-ITERATIVE CALCULATION PROCEDURE
C      04/21/86 (CJC) ALWAYS CALCULATE AND PREVENT DIVISION BY ZERO
C
# 1 "/home/edscan/src/ELEIIHCO" 1 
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
# 12 "qvhtxfr.F" 2 
      if (ind .gt. 10) then
         call vhtxfr(ind, vx, fx)
         return
      end if
      call hidden(ind, vx, fx, pi, ti, fi, nx, pd, td, fit, time,
     *   fsum, vol, fd, fi2, vti, vtd, vpi, vpd, vqi, vqd, popen, nvalv,
     *   zd, pdd(5), ef(ind), fid, calcz)
      if (ncont .lt. nvalv) ncont = nvalv
      return
      end
      subroutine hidden(ind, vx, fx, pi, ti, fi, nx, pd, td, fit, time,
     *   fsum, vol, fd, fi2, vti, vtd, vpi, vpd, vqi, vqd, popen, nvalv,
     *   zd, pdis, xliq, fid, calcz)
      integer ind, nx(20,100), nvalv
      real*8 vx, fx
      real*8 pi(100), ti(100), fi(100), pd(100), td(100), fit(20,100),
     *   time, dhdt, trin, omass, dht, fsum(100,2), vol(100), fd(100),
     *   fi2(20), vti(20), vtd(20), vpi(20), vpd(20), vqi(20), vqd(20),
     *   popen(20), zd(100), pdis, xliq, fid(100)
      logical calcz(100)
      real*8 leh, terr, hout
      real*8 zv
      common /zvol/ zv(100)
# 1 "/home/svsrc/gaspro/eleifkbk" 1 
      COMMON/BKSUB/P,T,H,S,V,XM,CPR,WTV,HI,SI,ZM,GM,WTM,VIS,SONVEL,TCEXP
     *,THERMO,PRANO,CV,GAMMA,CPI
      REALP,T,H,S,V,XM,CPR,WTV,HI,SI,ZM,GM,WTM,VIS,SONVEL,TCEXP,THERMO,P
     *RANO,CV,GAMMA,CPI
# 36 "qvhtxfr.F" 2 
      DIMENSION TOUT(100)
      logical first, done, serch
      integer names(1)
      real fracs(1)
      integer ilv(100)
      real*8 cvl(100), tliq, pliq, sg
      data ilv/100*0/, cvl/100*0./, tliq/0./, pliq/0./, sg/0./
      DATA TOUT/100*0./
      data first/.true./
      data names/5/, fracs/1./
* handle lines without quench
      if (first) then
         call gasdeg('DUMMY', 'BWR', 'PRINT', 'MIX', 0, 0, 1, names,
     *      fracs)
         tliq = 100.0 + 459.69
         pliq = 110.0
         ilv(1) = 5
         cvl(1) = 57
         ilv(4) = 0
         cvl(4) = 0
         if (tliq .eq. 0.) then
            if (pliq .eq. 0.) pliq = pdis
            call pbubt
            tliq = t
         else
            t = tliq
            call tbubp
            if (pliq .lt. p) pliq    = p
*           if (pliq .lt. pdis) then
*              pliq = pdis
*              call ptrg
*           end if
         end if
         hliq    = h
         vliq    = v
         if (sg .eq. 0.) sg = 0.01834559 / vliq
         first = .false.
      end if
      if (ilv(ind) .eq. 0. .or. cvl(ind) .eq. 0.) then
         call vhtxfr(ind, vx, fx)
         return
      end if
      p          = pi(ind)
      t          = ti(ind)
      call ptrg
      fcpt       = fx * h
      sfcpt      = 0.
*     add in proportionate liquid flow
      il = ilv(ind)
      q = popen(il) * cvl(ind) * sqrt((pliq - pd(ind)) / sg) ! flow in gallons/min
      fliq = q * 231. / 1728. / vliq ! convert from gpm to cfm to lb/min
*     fill in data for liquid valve
      fit(il,ind) = fliq
      nx(il,ind) = 199 ! mark as liquid line
      if (nvalv .lt. il) nvalv = il
      fi2(il) = fit(il,ind)
      vti(il) = TLIQ
      vpi(il) = pliq
      vqi(il) = fi2(il) * vliq
      vpd(il) = pd(ind)
      p = pliq
      h = hliq
      call phrg
      p = vpd(il)
      if (p .le. 0.) p = pi(ind)
      call phrg
      vpd(il) = p
      vqd(il) = fi2(il) * v
      vtd(il) = t
      call drygas(.true.) ! sidestreams and recycle should be all vapor
      do i = 1,20
         if (nx(i,ind) .gt. 0) then
            if (fit(i,ind) .gt. 0.) then
               if (nx(i,ind) .le. 100) then
                  p = pi(nx(i,ind))
                  t = td(nx(i,ind))
                  if (p .eq. 0. .or. t .eq. 0.) then
                     p = pi(ind)
                     t = ti(ind)
                  end if
                  call ptrg
               else
                  h = hliq
               end if
               sfcpt = sfcpt + fit(i,ind) * h
            end if
         end if
      end do
      call drygas(.false.)
      if (time .ne. 0. .and. vol(ind) .ne. 0.) then
         OMASS      = TRIN(IND, (FX+FSUM(IND,1))/60d0, 0D0)
         DHDT       = (FCPT + SFCPT) / 60d0
         DHT        = TRIN(IND+100,DHDT,0D0)
         h          = dht / omass
         p          = pd(ind)
         call phrg
         tout(ind)  = t
         hout       = h
         call pdewt
         hmin       = h ! flow out shall be vapor only
         done       = .false.
         call sserch(83,7,3,24,1d0)
         do while (.not. done)
            if (hout .lt. hmin) hout = hmin
            p          = pd(ind)
            h          = hout
            call phrg
            tout(ind)  = t
            zd(ind)    = zm
            calcz(ind) = .false.
            OMASS      = TRIN(IND, (FX+FSUM(IND,1)-FD(IND))/60d0, 0D0)
            DHDT       = (FCPT + SFCPT - FD(IND) * hout) / 60d0
            DHT        = TRIN(IND+100,DHDT,0D0)
            p          = pd(ind)
            h          = dht / omass
            call phrg
            terr       = tout(ind) - t
            leh        = terr / 0.0001
            done       = serch(83, leh, hout, terr)
         end do
         TD(IND)    = t
      else
         TD(IND) = TI(IND)
         FT         = FX + FSUM(IND,1)
         IF (FT.NE.0. .AND. FCPT+SFCPT.NE.0.) then
            h = (fcpt + sfcpt) / ft
            p = pd(ind)
            call phrg
            td(ind) = t
         end if
         TOUT(IND)  = TD(IND)
         OMASS      = VOL(IND)*TI(IND)/(VX*TOUT(IND))
         DUMMY      = TRIN(IND, 0D0, OMASS)
         p          = pd(ind)
         t          = td(ind)
         call ptrg
         zd(ind)    = zm
         calcz(ind) = .false.
         DHT        = TRIN(IND+100,0D0,OMASS*h)
      end if
      zv(ind)    = zm
      xliq       = 1. - xm
      return
      END
