# 1 "setvar.F"
C MEMBER NAME  SETVAR
      SUBROUTINE SETVAR(CN)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SET REAL*8 VARIABLES TO ARRAY BEFORE NAMELIST INPUT
C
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
# 8 "setvar.F" 2 
      REAL*8 CN(120,100)
      DO 100 IND = 1,100
      CN(1,1)    = TIME
      CN(2,IND)  = PI(IND)
      CN(3,IND)  = TI(IND)
      CN(4,IND)  = ZI(IND)
      CN(5,IND)  = PD(IND)
      CN(6,IND)  = TD(IND)
      CN(7,IND)  = ZD(IND)
      CN(8,IND)  = PID(IND)
      CN(9,IND)  = TID(IND)
      CN(10,IND) = ZID(IND)
      CN(11,IND) = PDD(IND)
      CN(12,IND) = TDD(IND)
      CN(13,IND) = ZDD(IND)
      CN(14,IND) = WG(IND)
      CN(15,IND) = WGD(IND)
      CN(16,IND) = GHPD(IND)
      CN(17,IND) = HDD(IND)
      CN(18,IND) = EFD(IND)
      CN(19,IND) = RPMD(IND)
      CN(20,IND) = VOL(IND)
      CN(21,IND) = FID(IND)
      CN(22,IND) = FDD(IND)
      CN(23,IND) = U(IND)
      CN(24,IND) = A(IND)
      CN(25,IND) = TCI(IND)
      CN(26,IND) = PFLO(IND)
      CN(27,IND) = DK(IND)
      CN(28,IND) = XK(IND)
      CN(29,IND) = CPC(IND)
      CN(30,IND) = QSTD(IND)
      CN(31,IND) = QSGD(IND)
      CN(32,IND) = FC(IND)
      CN(33,IND) = CV(IND)
      CN(34,IND) = PROP(IND)
      CN(35,IND) = REST(IND)
      CN(36,IND) = DERT(IND)
      CN(37,IND) = CLIM(IND)
      CN(38,IND) = SETP(IND)
      IF(IND.LE.10) CN(39,IND) = PP(IND)
      CN(40,IND) = RANGL(IND)
      CN(41,IND) = RANGH(IND)
      CN(42,IND) = SMR(IND)
      CN(43,IND) = DIFFD(IND)
      CN(44,IND) = RATIO(IND)
      CN(45,IND) = BIAS(IND)
      CN(46,IND) = CTID(IND)
      CN(47,IND) = CPID(IND)
      CN(48,IND) = CPDD(IND)
      CN(49,IND) = CTDD(IND)
      CN(50,IND) = QDES(IND)
      CN(51,IND) = POPEN(IND)
      IF(IND.LE.10) CN(52,IND) = FGES(IND)
      CN(53,IND) = PC(IND)
      CN(54,IND) = CT(IND)
      IF(IND.LE.10) CN(55,IND) = DOTN(IND)
      CN(56,IND) = FEX(IND)
      CN(57,IND) = PEX(IND)
      CN(58,IND) = PAREAC(IND)
      CN(59,IND) = TAUV(IND)
      CN(60,IND) = ERSP(IND)
      CN(61,IND) = TAUD(IND)
      DO 10    I = 1,10
   10 CN(61+I,IND)=VPFLO(IND,I)
      DO 20    J = 1,10
   20 CN(71+J,IND)=VCUTI(IND,J)
      DO 30    K = 1,10
   30 CN(81+K,IND)=VCUTO(IND,K)
      CN(92,IND) = SDIDV(IND)
      CN(93,IND) = SDEDV(IND)
      CN(94,IND) = PDIDV(IND)
      CN(95,IND) = PDEDV(IND)
      IF(IND.GT.20) GO TO 40
      CN(96,IND) = VPID(IND)
      CN(97,IND) = VPDD(IND)
      CN(98,IND) = VTID(IND)
      CN(99,IND) = VFID(IND)
      CN(100,IND) =  VK(IND)
      CN(101,IND) =  VMW(IND)
   40 CONTINUE
      CN(102,IND) = SVA(IND)
      CN(103,1)  = DQIN
      IF(IND.LE.10) CN(104,IND) = SHINER(IND)
      CN(105,IND)= PR(IND)
      CN(106,IND)= RPM(IND)
      CN(107,IND)= PST(IND)
      IF(IND.LE.20) CN(108,IND)=FI2(IND)
      CN(109,1)  = TOL
      CN(110,IND)= TOR(IND)
      CN(111,IND)= BRGL(IND)
      CN(112,IND)= WIND(IND)
      if (ind .le. 20) then
         CN(113,IND)= VC1(IND)
         CN(114,IND)= VCV(IND)
      end if
	  cn(115,ind)= cc1(ind)
	  cn(116,ind)= ccv(ind)
  100 CONTINUE
      RETURN
      END
