# 1 "qinvolv.F"
C MEMBER NAME  INVOLV
      SUBROUTINE QINVOLV(IND,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     INLET VOLUME WITH OPTIONAL THROTTLING VALVE
C
      LOGICAL DUMMY,SSERCH,SERCH,FCFL,SDL,first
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
# 9 "qinvolv.F" 2 
      REAL*8 VMIC(100)
      DATA VMIC     /100*0./
      IF(.NOT.DESGN(IND)) GO TO 100
      CALL SETIN(IND)
      if (indc .gt. 0) then
         CALL PVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
         CALL DVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
      end if
      DESGN(IND) = .FALSE.
  100 insave = inco(nsys)
      inco(nsys) = ind
      CALL BLOCIN(IND)
      inco(nsys) = insave
      SDL = JCON(NSYS).EQ.5 .OR. JCON(NSYS).EQ.6
      IF(VOL(IND) .LE. 1.) VOL(IND)=1.
      FCFL       = .FALSE.
      IF(TIME.EQ.0.) TD(IND) = TI(IND)
      IF(TIME.EQ.0.) PD(IND) = PI(IND)
      if (indc .gt. 0) then
         IF(TIME.EQ.0. .AND. PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
         IF(TIME.EQ.0. .AND. A(IND).EQ.1.0) PD(IND)=PST(IND)
C
C     A(IND) = 1.0 IS FOR CHOKED FLOW IN VALVE
C     PST(IND) MUST BE SET TO A KNOWN STARTING VALUE
C     OF DOWNSTREAM PRESSURE
C
         IF(TIME.EQ.0.AND.PST(IND).GT.PD(IND)) PD(IND)=PST(IND)
      end if
C NO LONGER AUTO-ITERATION at steady-state FOR SIDELOAD TYPE CONFIGURATION
      if (time .eq. 0.) then
         first      = .true.
      else
         pturb      =.005*pd(ind)
         if (sdl .and. time .eq. 0.) then
            dummy   = sserch(82,7,3,imax,pturb)
         else
            dummy   = sserch(82,15,3,imax,pturb)
         end if
      end if
C FOLI IS FIXED FOR SIDELOAD TYPE CONFIGURATION
      IF(.NOT. SDL .AND. TIME.EQ.0.)
     * FOLI(IND)=DMAX1(FGES(NSYS)-FSUM(IND,1),0D0)
      IF(SDL .and. time .eq. 0.) FOLI(IND) = FEX(IND)
      if (indc .gt. 0.) then
         IF(PAREAC(INDC).EQ.0) FOLI(IND)=.0
      else
         IF(cv(ind).EQ.0) FOLI(IND)=.0
      end if
      IF(.NOT. SDL) GO TO 190
C FIX FGES FOR SIDELOAD CONFIGURATION
      IF(TIME.EQ.0.) FGES(NSYS) = FOLI(IND) + FSUM(IND,1)
C CALCULATE INLET CONDITIONS
  180 if (dh(ind) .ge. 0.) then ! dh >= 0 specifies superheat in degrees; dh < 0 is -1 * temperature
         ACF = .1848
         TI(IND)   = TSAT(PI(IND)/PC(IND),CT(IND),ACF) + dh(ind)
      else
         ti(ind) = -dh(ind)
      end if
      IF(CALCZ(IND)) ZI(IND)=ZCALC(PI(IND)/PC(IND),TI(IND)/CT(IND))
      VI(IND)    = ZI(IND)*R(IND)*TI(IND)/(PI(IND)*SQF)
      if (indc .eq. 0 .and. foli(ind) .eq. 0.) pd(ind) = pi(ind)
  190 IF(indc .gt. 0 .and. A(IND).EQ.1.0) GO TO 400
      IF((SDL .OR. TIME.EQ.0.).AND.FOLI(IND).GT..0) then
         if (indc .gt. 0) then
            CALL PVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
         else
            PD(IND)=PI(IND)-DPDC(IND)*FOLI(IND)**2*VI(IND)/CV(IND)**2
         end if
      end if
      IF(PD(IND) .LT. .01) PD(IND) = .01
  400 IF(FOLI(IND).EQ..0.AND.TIME.EQ.0.) FGES(NSYS)=FSUM(IND,1)
      IF(FGES(NSYS).LT..0) FGES(NSYS) = .0
      FD(IND)    = FGES(NSYS)
  200 if (.not. sdl .or. time .gt. 0.) then
         CALL MOLWT(IND,VD(IND),FOLI(IND))
         CALL QVHTXFR(IND,VD(IND),FOLI(IND))
      end if
  201 IF(CALCZ(IND)) ZD(IND)=ZCALC(PD(IND)/PC(IND),TD(IND)/CT(IND))
      VD(IND)    = ZD(IND)*R(IND)*TD(IND)/(PD(IND)*SQF)
C FOLI IS FIXED FOR SIDELOAD TYPE CONFIGURATION in steady-state
      if (indc .gt. 0) then
         PR(IND)    = PD(IND)/PI(IND)
         IF(PR(IND).GE.1.0) PR(IND)=1.0
         IF(PR(IND).LE.0.000001) PR(IND)=.000001
         IF(TIME.GT.0.)
     *    CALL DVALV(IND,INDC,FOLI(IND),TI(IND),PI(IND))
      else
         DELP(IND)  = PI(IND) - PD(IND)
         IF(DELP(IND).LE.0.) DELP(IND)=0.
         IF(TIME.GT.0.)
     *    FOLI(IND)=CV(IND)*DSQRT(DELP(IND)/(VI(IND)*DPDC(IND)))
      end if
      FI(IND)    = FOLI(IND) + FSUM(IND,1)
      if (sdl .and. time .eq. 0.) then
         CALL MOLWT(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
         CALL QVHTXFR(IND,VD(IND)*TI(IND)/TD(IND),FOLI(IND))
      end if
      IF(TIME.EQ.0.) VMIC(IND)=PD(IND)*SQF*VOL(IND)/(ZD(IND)*R(IND)*
     *                         TD(IND))
      QI(IND)    = FOLI(IND)*VI(IND)
      FERR       =(FI(IND)-FD(IND))/S
      IF(TIME.EQ.0.) FERR = 0.
      VMCAL      = TRINT(IND,FERR,VMIC(IND))
      if (time .ne. 0.) goto 205
      if (.not. first) goto 300
      first      = .false.
      go to 201
  205 PEXC       = VMCAL*ZD(IND)*R(IND)*TD(IND)/(VOL(IND)*SQF)
      LEH        = ((PD(IND)-PEXC)/(.2*TOL))
*     IF(SDL) GO TO 210
C ITERATE ON PD FOR NON-SIDELOAD CONFIGURATION
      FCFL       = SERCH(82,LEH,PD(IND),PEXC)
      IF (PD(IND) .LT. .01) PD(IND) = .01
      IF(.NOT.FCFL) GO TO 200
*     GO TO 300
C ITERATE ON PI FOR SIDELOAD CONFIGURATION - TI MUST BE RECALCULATED
* 210 FCFL       = SERCH(82,LEH,PI(IND),PD(IND)-PEXC)
*     if (pi(ind) .lt. 0.01) pi(ind) = 0.01
*     IF(.NOT.FCFL) GO TO 180
  300 CONTINUE
      QD(IND)    = VD(IND)*FD(IND)
      RETURN
      END
