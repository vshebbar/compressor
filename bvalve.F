# 1 "bvalve.F"
C MEMBER NAME  BVALVE
      FUNCTION BVALVE(IND,PAREA,PUPS,PDS,TUPS,NTO,TAUL,NTU)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     (INPUTS)
C
C     PDS              ***
C                     *****
C     TUPS              *
C                  **   *   **
C     PUPS      *  * *  *  * *     *  (OUTPUT)
C                * *  * * *  *      *
C     PAREA*********   ***   ********* BVALVE
C                * *  *   *  *      *
C     TAUL      *  * *     * *     *
C                  **       **
C
C     BLOWOFF VALVE FLOW CALCULATION BASED ON FLOW PARAMETER
C     USAGE:       OUTPUT = BVALVE(IND,PAREA,PUPS,PDS,TUPS,NTO,TAUL)
C     WHERE:       IND    = INDEX NUMBER
C                  PAREA  = PERCENT AREA OF OPENING
C                  PUPS   = UPSTREAM PRESSURE
C                  PDS    = DOWNSTREAM PRESSURE
C                  TUPS   = UPSTREAM TEMPERATURE
C                  NTO    = LOCATION NUMBER FOR VALVE
C                  TAUL   = TIME CONSTANT VALUE FOR VALVE
C                  NTU    = LOCATION NUMBER FOR MODIFYING CONTROL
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
# 29 "bvalve.F" 2 
      DIMENSION FPMAX(20),AREAV(20),JJV(20),PRFAC(20),RV(20)
      DATA JJV/20*0/
      LOC1       = IND + 300
      LOC2       = IND + 320
      LOC3       = IND + 340
      IF(JJV(IND).GT.0) GO TO 100
      RV(IND)    = 1545./VMW(IND)
      TUPS       = VTID(IND)
      FPMAX(IND) =((2./(VK(IND)+1.))**((VK(IND)+1.)/(2.*(VK(IND)-1.)))
     *            *DSQRT(VK(IND)*GC/RV(IND)))
      PRC        = VPDD(IND)/VPID(IND)
      FP         = FPARM(LOC1,LOC2,LOC3,PRC,VK(IND))*FPMAX(IND)
      R(NTO)     = RV(IND)
      XK(NTO)    = VK(IND)
      ZI(NTO)    = ZID(NTO)
      PRFAC(IND) = (2./(VK(IND)+1.))**(VK(IND)/(VK(IND)-1.))
      if (vcv(ind) .ne. 0. .and. vc1(ind) .ne. 0.) goto 100 ! skip area calc if Cv and C1 are specified
      IF(PRC.LE.PRFAC(IND)) FP = FPMAX(IND)
      AREAV(IND) = VFID(IND)*DSQRT(TUPS*ZID(NTO))/(FP*VPID(IND)*S*SQF)
  100 JJV(IND)   = 1
      IF(.NOT.WGCHG(NTO)) GO TO 200
      FPMAX(IND) =((2./(XK(NTO)+1.))**((XK(NTO)+1.)/(2.*(XK(NTO)-1.)))
     *            *DSQRT(XK(NTO)*GC/R(NTO)))
  200 continue
      if (pups .lt. pds .or. parea .le. 0.) then
         flov    = 0.
      else if (vcv(ind) .ne. 0. .and. vc1(ind) .ne. 0.) then
* use Cv and C1 to calculate flow
         c2      = .4880993836430255 + xk(nto) * (.4821640129135491 +
     *      xk(nto) * -.08292692272501634)
         x = 59.64 / (vc1(ind) * c2) * sqrt((pups - pds) / pups)
         if (x .gt. 1.5708) then
            sx   = 1.
         else
            sx   = sin(x)
         end if
         xcv = vcv(ind) * parea
         zv      = zd(nto)
         if(calcz(nto)) zv=zcalc(vpi(ind)/pc(nto),vti(ind)/ct(nto))
* zv added 02/04/97 (per Fisher sizing program 1989)
         scfh    = sqrt(520. * 28.97 / (wg(nto) * tups * zv)) *
     *      vc1(ind) * c2 * xcv * pups * sx
         q       = scfh * (14.7 * tups * zv) / (pups * 520 * 1 * 60)
         vv      = zv*r(nto)*vti(ind)/(vpi(ind)*sqf)
         flov    = q / vv
      else
         AREA    = PAREA*AREAV(IND)
         PRV     = PDS/PUPS
         FP      = FPARM(LOC1,LOC2,LOC3,PRV,XK(NTO))*FPMAX(IND)
         FLOV    = FP*AREA*PUPS*S*SQF/DSQRT(TUPS*ZD(NTO))
      end if
      BVALVE     = DMAX1(FLOV,0D0)
      RETURN
      END
