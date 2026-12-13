# 1 "sserch.F"
C MEMBER NAME  SSERCH
      LOGICAL FUNCTION SSERCH(I,ITTYPE,MINITC,MAXITC,DELTA)
      IMPLICIT REAL*8 (A-H,O-Z)
C     I      = ITERATION NUMBER (TO ALLOW NESTED ITERATIONS)
C     ITTYPE = ITERATION TYPE  ENCODED AS FOLLOWS
C             +0: DELTA IS MULTIPLICITAVE  X = X */ DELTA
C             +1: DELTA IS ADDITIVE        X = X +- DELTA
C             +0: USE PERTERBATION UNTIL HI-LO PAIR EXISTS
C             +2: EXTRAPOLATE AFTER FIRST PERTERBATION
C             +0: BINARY SEARCH
C             +4: LINEAR INTERPOLATION SEARCH
C             +0: F.EQ.X IS NOT GOAL
C             +8: F.EQ.X IS GOAL (AUTO-ITERATION)
C     MINITC = MINIMUM ITERATION COUNT BEFORE SERCH = .TRUE.
C     MAXITC = MAXIMUM ITERATION COUNT BEFORE SERCH = .TRUE.
C     DELTA  = PERTERBATION VALUE
C     SSERCH = .TRUE.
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
# 19 "sserch.F" 2 
      COMMON /IOUT/ IOUT
      LOGICAL APREV(110),AL(110),AH(110)
      INTEGER I,ITC(110),ITT(110),MNI(110),MXI(110)
      REAL*8 XPREV(110),FPREV(110),XL(110),FL(110),XH(110),FH(110),
     *   DEL(110)
      COMMON /SERCH$/ XPREV, FPREV, XL, FL, XH, FH, DEL, ITC, ITT, MNI,
     *                MXI, APREV, AL, AH
      IF(TRACER(I)) WRITE(IOUT,10) I,ITTYPE,MINITC,MAXITC,DELTA
      APREV(I) = .FALSE.
      AL(I) = .FALSE.
      AH(I) = .FALSE.
      ITC(I) = 0
      ITT(I) = ITTYPE
      MNI(I) = MINITC
      MXI(I) = MAXITC
      DEL(I) = DELTA
*     DEL(I) = DELTA$(I, DELTA, DELTA)
      SSERCH = .TRUE.
      RETURN
   10 FORMAT(' SSERCH(',I2,',',I2,',',I2,',',I2,',',1PG13.6,')')
C     ENTRY SERCH(I,LEH,X,F)
      END
*           REAL*8 FUNCTION DELTA$(I, DOUBLE, SINGLE)
*           REAL*8 DOUBLE
*           REAL*4 SINGLE
*           DELTA$ = DOUBLE
*           IF (DOUBLE .LE. 1D-7) GOTO 10
*           IF (DOUBLE .LT. 1D+7) GOTO 20
*  10       WRITE (IOUT, 30) I, DOUBLE, SINGLE
*           IF (SINGLE .LE. 1E-7) GOTO 20
*           IF (SINGLE .GE. 1E+7) GOTO 20
*           DELTA$ = SINGLE
*  20       RETURN
*  30       FORMAT(' SSERCH(',I2,') DELTA = ',1PG13.6,',',G13.6)
*           END
      LOGICAL FUNCTION SERCH(I$,LEH,X,F)
      IMPLICIT REAL*8 (A-H,O-Z)
C     I      = (SAME AS ABOVE)
C     LEH    - ABS(LEH) < 1.: CONVERGED WITHIN TOLERANCE
C              LEH < 0: X IS TOO LOW
C              LEH > 0: X IS TOO HIGH
C     X      = INPUT VARIABLE
C     F      = FUNCTION OF INPUT VARIABLE
C     SERCH  = .TRUE. IF CONVERGED OR MAX ITERATIONS EXCEEDED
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
# 64 "sserch.F" 2 
      COMMON /IOUT/ IOUT
      LOGICAL APREV(110),AL(110),AH(110),BINARY
	logical fpchk, junk
      INTEGER I,ITC(110),ITT(110),MNI(110),MXI(110)
      REAL*8 XPREV(110),FPREV(110),XL(110),FL(110),XH(110),FH(110),
     *   DEL(110),DFDX(110)
      COMMON /SERCH$/ XPREV, FPREV, XL, FL, XH, FH, DEL, ITC, ITT, MNI,
     *                MXI, APREV, AL, AH
      real*8 save(110,64,3)
      DATA DFDX/110*0./, nerror/0/
      data save(1,1,1)/0./, ntrace/0/
      I = I$
      IF(TRACER(I)) WRITE(IOUT,10) I,LEH,X,F,ITC(I)
      IF(LEH.LE.-1.) GOTO 5
      IF(LEH.GE.+1.) GOTO 5
        IF(ITC(I).LT.MNI(I)) GOTO 15
          SERCH = .TRUE.
          GOTO 225
    5   IF(ITC(I).LT.MXI(I)) GOTO 15
          SERCH = .TRUE.
          IF(TRACER(101)) GOTO 225
# 94

          WRITE(IOUT,20) I,LEH,X,F
*         if (myuid() .eq. 5581) then
*            write (iout, 10) (i, (save(i,j,k), k=1,3), j, j=1,itc(i))
*         end if
          GOTO 225
   15 IF(.NOT. APREV(I)) GOTO 25
       IF(X.NE.XPREV(I)) GOTO 25
        SERCH = .TRUE.
        GOTO 225
   25 SERCH = .FALSE.
      IF(ITC(I).GT.0) SERCH = LEH.EQ.0.
      ITC(I) = ITC(I)+1
      if (itc(i) .le. 64 .and. .not. tracer(i)) then
        save(i,itc(i),1) = leh
        save(i,itc(i),2) = x
        save(i,itc(i),3) = f
      end if
      BINARY = .FALSE.
      IF (LEH) 35,225,45
   35   IF (.NOT. AL(I)) GOTO 37
         IF (.NOT. AH(I)) GOTO 37
         IF (DABS(F) .GT. DABS(FL(I))) GOTO 36
         IF (DABS((FH(I)-F)*(XL(I)-X)).LE.10*DABS((FL(I)-F)*(XH(I)-X)))
     *      GOTO 37
   36     BINARY = .TRUE.
   37     CONTINUE
        XL(I) = X
        FL(I) = F
        AL(I) = .TRUE.
      GOTO 55
   45   IF (.NOT. AL(I)) GOTO 47
         IF (.NOT. AH(I)) GOTO 47
         IF (DABS(F) .GT. DABS(FH(I))) GOTO 46
         IF (DABS((FL(I)-F)*(XH(I)-X)).LE.10*DABS((FH(I)-F)*(XL(I)-X)))
     *      GOTO 47
   46     BINARY = .TRUE.
   47     CONTINUE
        XH(I) = X
        FH(I) = F
        AH(I) = .TRUE.
   55 CONTINUE
      IF(.NOT.AL(I)) GOTO 105
       IF(.NOT.AH(I)) GOTO 105
        IF (XH(I) - XL(I) .GT. 1E-8 * XL(I)) GOTO 56
          SERCH = .TRUE.
          GOTO 225
   56   CONTINUE
CIS     IF(IAND(ITT(I),4).EQ.0) GOTO 85
        IF(AND(ITT(I),4).EQ.0) GOTO 85 
*         IF (XH(I) - XL(I) .NE. 0.) DFDX(I) = .9375 * DFDX(I) +
*    .       .0625 * (FH(I) - FL(I)) / (XH(I) - XL(I))
          IF (XH(I) - XL(I) .NE. 0.) then
             dfdxnew = (FH(I) - FL(I)) / (XH(I) - XL(I))
             if (.not. fpchk(dfdxnew, 128)) then
                dfdx(i) = .9375 * dfdx(i) + .0625 * dfdxnew
             else
                write (iout, *), i, fh(i), fl(i), xh(i), xl(i)
             end if
          end if
CCIS       IF(IAND(ITC(I),1).EQ.0) GOTO 85
C          IF(AND(ITC(I),1).EQ.0) GOTO 85 /* PR1ME */
          IF(BINARY) GOTO 85
CIS       IF(IAND(ITT(I),8).NE.0) GOTO 65
          IF(AND(ITT(I),8).NE.0) GOTO 65 
            XN = XL(I)-FL(I)*(XH(I)-XL(I))/(FH(I)-FL(I))
	junk = fpchk(xn,131)
          GOTO 75
   65       XN = (FL(I)*(XH(I)-XL(I))-XL(I)*(FH(I)-FL(I)))/
     *              (XH(I)-XL(I)-FH(I)+FL(I))
	junk = fpchk(xn,134)
   75     CONTINUE
           IF(XN.LT.XL(I)) GOTO 85
           IF(XN.GT.XH(I)) GOTO 85
            XN = (62.*XN+XL(I)+XH(I))*(1./64.)
	junk = fpchk(xn,140)
        GOTO 95
   85     XN = (XL(I)+XH(I))*(1./2.)
	junk = fpchk(xn,143)
   95   CONTINUE
      GOTO 215
C 105   IF(.NOT.APREV(I)) GOTO 155
  105   CONTINUE
CIS      IF(IAND(ITT(I),2).EQ.0) GOTO 155
         IF(AND(ITT(I),2).EQ.0) GOTO 155 
          IF(APREV(I)) GOTO 106
           IF(DFDX(I).EQ.0.) GOTO 155
           IF(I.GT.80) GOTO 155
            XPREV(I) = X - 1.
            FPREV(I) = F - DFDX(I)
  106     CONTINUE
          IF (XPREV(I) - X .NE. 0.) DFDX(I) = .9375 * DFDX(I) +
     *       .0625 * (FPREV(I) - F) / (XPREV(I) - X)
CIS       IF(IAND(ITT(I),8).NE.0) GOTO 115
          IF(AND(ITT(I),8).NE.0) GOTO 115 
C ***       AVOID DIVISION BY ZERO
            IF (FPREV(I)-F.EQ.0.) GOTO 155
              XN = X-F*(XPREV(I)-X)/(FPREV(I)-F)
	if (fpchk(xn,163)) then
		if (xn .gt. 0.) then
			xn = 20. * dabs(x)
		else if (xn .lt. 0.) then
			xn = -20. * dabs(x)
		end if
		write (iout, *) f, fprev(i), x, xprev(i), xn
		nerror = nerror + 1
		if (nerror .gt. 100) stop 100
	else
		nerror = nerror / 2
          GOTO 125
	end if
# 210

C ***       Avoid FP overflow
  115       xden = xprev(i) - x - fprev(i) + f
            if (xden .eq. 0.) goto 155
               xnum = f * (xprev(i) - x) - x * (fprev(i) - f)
               if (x * dabs(xden) .lt. 0.01 * dabs(xnum)) goto 155
                  xn = xnum / xden

	if (fpchk(xn,168)) then
		if (xn .gt. 0.) then
			xn = 20. * dabs(x)
		else if (xn .lt. 0.) then
			xn = -20. * dabs(x)
		end if
		write (iout, *) i, f, fprev(i), x, xprev(i), xn, xnum, xden
		nerror = nerror + 1
		if (nerror .gt. 100) stop 100
	else
		nerror = nerror / 2
	end if
  125     CONTINUE
          if (x .ne. 0.) then
             IF (XN .GT. 10. * dabs(X) + 10) XN = 10. * dabs(X) + 10.
             IF (XN .LT. -10. * dabs(X) - 10) XN = -10. * dabs(X) - 10.
	junk = fpchk(xn,174)
          end if
C *** THE FOLLOWING 3 IF'S ASSURE CONSISTENCY WHEN USING LINEAR METHODS

      IF(LEH) 135,215,145
  135 IF(XN-X) 155,155,215
  145 IF(XN-X) 215,155,155
  155     CONTINUE
CIS       IF(IAND(ITT(I),1).NE.0) GOTO 185
          IF(AND(ITT(I),1).NE.0) GOTO 185 
            IF(LEH.LT.0) GOTO 165
              XN = X/DEL(I)
	junk = fpchk(xn,185)
            GOTO 175
  165         XN = X*DEL(I)
	junk = fpchk(xn,189)
  175       CONTINUE
          GOTO 205
  185       continue
            if (i .gt. 80) then
               dx = del(i)
            else
               if (and(itt(i),8).ne.0) then
                 dx = 0.5 * dabs(f - x)
               else
                 dx = 2. * x
               end if
*              if (i .lt. 11 .or. i .gt. 30) then
                   if (dx .le. 0. .or. dx .gt. del(i)) dx = del(i)
*            else
*                  if (dx .le. 0. .or. dx .gt. 0.5 * x) dx = 0.5 * x
*            end if
            end if
            if (leh .ge. 0.) then
               xn = x - dx
            else
               xn = x + dx
            end if
* 185       IF(LEH.LT.0) GOTO 195
*             XN = X-DEL(I)
*           GOTO 205
* 195         XN = X+DEL(I)
  205     CONTINUE
  215 CONTINUE
      XPREV(I) = X
      FPREV(I) = F
      APREV(I) = .TRUE.
      if (xn .eq. x .and. dabs(leh) .ge. 1.) then
         if (leh .gt. 0.) then
            if (al(i)) then
               xn = 0.5 * (xl(i) + x)
            else
               xn = 0.5 * x
            end if
         else
            if (ah(i)) then
               xn = 0.5 * (xh(i) + x)
            else
               xn = 1.5 * x
            end if
         end if
      end if
      X = XN
  225 RETURN
   10 FORMAT(' SERCH(',I2,',',1PG13.6,',',G15.8,',',G15.8,') ITC =',I3)
   20 FORMAT(' SERCH(',I2,',',1PG13.6,',',G15.8,',',G15.8,
     *                        ') MAX ITC EXCEEDED.')
      END
	logical function fpchk(xn, line)
	real*8 xn, xl
	integer*2 i
	equivalence (xl, i)
	COMMON /IOUT/ IOUT

	xl = xn
	fpchk = .false.
	if (and(i, x'7FF0') .eq. x'7FF0') then
		fpchk = .true.
		write (iout, *) ' FP error detected on line', line
		if (i .lt. 0) then
			xn = -1e300
		else if (and(i, 8) .eq. 8) then
			xn = 0.
		else
			xn = 1e300
		end if
	end if
	return
	end
