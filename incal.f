C MEMBER NAME  INCAL
      SUBROUTINE INCAL(IND,INDI,INDO)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     INTERMEDIATE CALCULATION POINT FOR MULTIPLE COMPRESSORS
C
#include "/home/edscan/src/ELEIIHCO"
      LOGICAL DUMMY,SSERCH,SERCH
      INTEGER IPASS(30)
      DATA    IPASS    /30*0/
      EXTRAC(INDI)        = .TRUE.
      IF(IPASS(IND).GT.0) GO TO 100
      PTURB               = .005 * PP(INDO)
      IF(PTURB.LT..1) PTURB = .1
      DUMMY = SSERCH(50+IND,7,3,IMAX,PTURB)
      IPASS(IND)          = 1
      RETURN
  100 if (time .gt. 0. .and. pid(indi) .eq. pdd(indi)) goto 200
      FERR                = FOLD(INDI-1) - FOLI(INDI)
      LEH                 =-(FERR/1.)
      EITR(IND)           = SERCH(50+IND,LEH,PP(INDO),FERR)
      goto 300
  200 perr                = pd(indi) - pp(indo)
      leh                 = -(perr / tol)
      eitr(ind)           = serch(50+ind,leh,pp(indo),perr)
  300 IF (PP(INDO).LT.0.01) PP(INDO) = 0.01
      IF(EITR(IND)) IPASS(IND) = 0
      RETURN
      END
, TRD, TSR, U, UKP, UPPRNT, VCUTI, VCUTO, VD,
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
# 8 "incal.F" 2 
      LOGICAL DUMMY,SSERCH,SERCH
      INTEGER IPASS(30)
      DATA    IPASS    /30*0/
      EXTRAC(INDI)        = .TRUE.
      IF(IPASS(IND).GT.0) GO TO 100
      PTURB               = .005 * PP(INDO)
      IF(PTURB.LT..1) PTURB = .1
      DUMMY = SSERCH(50+IND,7,3,IMAX,PTURB)
      IPASS(IND)          = 1
      RETURN
  100 if (time .gt. 0. .and. pid(indi) .eq. pdd(indi)) goto 200
      FERR                = FOLD(INDI-1) - FOLI(INDI)
      LEH                 =-(FERR/1.)
      EITR(IND)           = SERCH(50+IND,LEH,PP(INDO),FERR)
      goto 300
  200 perr                = pd(indi) - pp(indo)
      leh                 = -(perr / tol)
      eitr(ind)           = serch(50+ind,leh,pp(indo),perr)
  300 IF (PP(INDO).LT.0.01) PP(INDO) = 0.01
      IF(EITR(IND)) IPASS(IND) = 0
      RETURN
      END
