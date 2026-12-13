# 1 "dvolum.F"
C MEMBER NAME  DVOLUM
      SUBROUTINE DVOLUM(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     VOLUME WITH A PRESSURE DROP   (3/17/83)
C
C  INPUT---
C     IND - COMPONENT NUMBER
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
# 10 "dvolum.F" 2 
      LOC        = 100 + IND
      LOC1       = 200 + IND
      LOC2       = 300 + IND
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      DESGN(IND) = .FALSE.
  100 CALL BLOCIN(IND)
      IF(FI(NCO(NSYS)).LE.0.) GOTO 110
CCC      IF(TIME.EQ.0. .AND. FI(NCO(NSYS)).EQ.FSUM(NCO(NSYS),2)
CCC     ..AND. IND.EQ.INCO(NSYS)) FGES(NSYS) = FSUM(NCO(NSYS),2)
      IF(TIME.NE.0.) GO TO 110
      IF(FI(NCO(NSYS)).NE.FSUM(NCO(NSYS),2)) GO TO 110
      IF(PI(NCO(NSYS)) .GT. PD(NCO(NSYS))) GOTO 110
      IF(IND.EQ.INCO(NSYS)) FGES(NSYS) = FSUM(NCO(NSYS),2)
* 110 IF(IND.EQ.INCO(NSYS))  FI(IND) = FGES(NSYS)
*     IF(IND.EQ.INCO(NSYS))  QI(IND) = VI(IND)*FI(IND)
*     IF(IND.GT.INCO(NSYS))  FI(IND) = FD(IND-1)
  110 if (ind .eq. inco(nsys)) then
         fi(ind) = fges(nsys)
         foli(ind) = fi(ind) - fsum(ind,1)
      else
         foli(ind) = fd(ind-1)
         fi(ind) = foli(ind) + fsum(ind,1)
      end if
      qi(ind) = vi(ind) * foli(ind)
      IF(VOL(IND).EQ.0.) GOTO 200
      FD(IND)    = TIMCC(IND,FI(IND),TAUF(IND))
      IF (FD(IND) .LT. 0.) TIMR(2,IND) = 0.
      IF (FD(IND) .LT. 0.) FD(IND) = 0.
      TD(IND)    = TIMCC(LOC,TI(IND),TAUF(IND))
      IF(.NOT. WGCHG(IND)) GO TO 200
      WG(IND)    = TIMCC(LOC1,WG(IND),TAUF(IND))
      XK(IND)    = TIMCC(LOC2,XK(IND),TAUF(IND))
  200 IF(VOL(IND).EQ.0.)     FD(IND) = FI(IND)
      IF(VOL(IND).EQ.0.)     TD(IND) = TI(IND)
      vx         = vi(ind)*td(ind)/ti(ind)
      call molwt(ind,vx,foli(ind))
      call vhtxfr(ind,vx,foli(ind))
      IF(IND.NE.INCO(NSYS))  FD(IND) = FD(IND) - FSUM(IND,2)
C
C     CAN USE A HOT GAS BYPASS FROM THIS POINT
C
      FLAVG      = DMAX1(0D0,SFLAVG(IND))
      DELP(IND)  = DPDC(IND)*FLAVG**2*VI(IND)/CV(IND)**2
      PD(IND)    = PI(IND) - DELP(IND)
      IF(PD(IND).LE..01)     PD(IND) = .01
      FOLD(IND)  = FD(IND)
      IF(WG(IND).NE.WGD(IND)) R(IND) = 1545./WG(IND)
            if(calcz(ind))zd(ind)=zcalc(pd(ind)/pc(ind),td(ind)/ct(ind))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
      QD(IND)    = FD(IND)*VD(IND)
      CALL TAUCAL(IND)
      RETURN
      END
