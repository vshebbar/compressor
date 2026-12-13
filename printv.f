C MEMBER NAME  PRINTV
      SUBROUTINE PRINTV(CN,CK)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PRINT REAL*8 VARIABLES
C
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      REAL*8 CN(120,100),CK(120,100)
      CHARACTER*4 IPARM(120)
      CHARACTER*4 NPARM(120)
      DATA    IPARM     /39*'    ','   R','   R','    ','   D','   R',
     A 6*'    ','   P',6*'    ','  PA',3*'    ',30*'   V',2*'   S',
     B 2*'   P',8*'    ','  SH',16*'    '/
      DATA    NPARM     /'TIME','  PI','  TI','  ZI','  PD','  TD',
     A     '  ZD',' PID',' TID',' ZID',' PDD',' TDD',' ZDD','  WG',
     B     ' WGD','GHPD',' HDD',' EFD','RPMD',' VOL',' FID',' FDD',
     C     '   U','   A',' TCI','PFLO','  DK','  XK',' CPC','QSTD',
     D     'QSGD','  FC','  CV','PROP','REST','DERT','CLIM','SETP',
     E     '  PP','ANGL','ANGH',' SMR','IFFD','ATIO','BIAS','CTID',
     F     'CPID','CPDD','CTDD','QDES','OPEN','FGES','  PC','  CT',
     G     'DOTN',' FEX',' PEX','REAC','TAUV','ERSP','TAUD',
     H  10*'PFLO',    10*'CUTI',    10*'CUTO','DIDV','DEDV','DIDV',
     I     'DEDV','VPID','VPDD','VTID','VFID','  VK',' VMW',' SVA',
     J     'DQIN','INER','  PR',' RPM',' PST',' FI2',' TOL',' TOR',
     K     'BRGL','WIND',' VC1',' VCV',' CC1',' CCV',4*'    '/
      WRITE (IOUT,900)
  900 FORMAT(' ',T25,'----------------------- RUN MODE CHANGES IN',
     2               ' -----------------------'/1X)
      WRITE(IOUT,1900)
 1900 FORMAT(' ',T25,'&NAMEL')
      DO 200 IND = 1,100
      DO 100   I = 1,116
      IF(I.GT.61.AND.I.LT.92) GO TO 101
      IF(CK(I,IND).EQ.CN(I,IND)) GO TO 102
      IF(I.EQ.1.OR.I.EQ.103.OR.I.EQ.109) GO TO 103
      WRITE (IOUT,1000) IPARM(I),NPARM(I),IND,CK(I,IND)
 1000 FORMAT(' ',T25,A4,A4,T34,'(',I2,')=',T40,F12.3)
      GO TO 102
  103 WRITE (IOUT,1002) IPARM(I),NPARM(I),CK(I,1)
 1002 FORMAT(' ',T25,A4,A4,T38,'=',T40,F12.3)
      GO TO 102
  101 IF(CK(I,IND).EQ.CN(I,IND)) GO TO 102
      IEX        = I - ((I-62)/10)*10 - 61
      WRITE (IOUT,1001) IPARM(I),NPARM(I),IND,IEX,CK(I,IND)
 1001 FORMAT(' ',T25,A4,A4,T34,'(',I2,',',I2,')=',T43,F9.3)
  102 CONTINUE
  100 CONTINUE
  200 CONTINUE
      RETURN
      END
HPITR, EITR, EXTRAC, BACK, TRACER, WGCHG, ISTART, CHKVLV,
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
# 8 "printv.F" 2 
      COMMON /IOUT/ IOUT
      REAL*8 CN(120,100),CK(120,100)
      CHARACTER*4 IPARM(120)
      CHARACTER*4 NPARM(120)
      DATA    IPARM     /39*'    ','   R','   R','    ','   D','   R',
     * 6*'    ','   P',6*'    ','  PA',3*'    ',30*'   V',2*'   S',
     * 2*'   P',8*'    ','  SH',16*'    '/
      DATA    NPARM     /'TIME','  PI','  TI','  ZI','  PD','  TD',
     *     '  ZD',' PID',' TID',' ZID',' PDD',' TDD',' ZDD','  WG',
     *     ' WGD','GHPD',' HDD',' EFD','RPMD',' VOL',' FID',' FDD',
     *     '   U','   A',' TCI','PFLO','  DK','  XK',' CPC','QSTD',
     *     'QSGD','  FC','  CV','PROP','REST','DERT','CLIM','SETP',
     *     '  PP','ANGL','ANGH',' SMR','IFFD','ATIO','BIAS','CTID',
     *     'CPID','CPDD','CTDD','QDES','OPEN','FGES','  PC','  CT',
     *     'DOTN',' FEX',' PEX','REAC','TAUV','ERSP','TAUD',
     *  10*'PFLO',    10*'CUTI',    10*'CUTO','DIDV','DEDV','DIDV',
     *     'DEDV','VPID','VPDD','VTID','VFID','  VK',' VMW',' SVA',
     *     'DQIN','INER','  PR',' RPM',' PST',' FI2',' TOL',' TOR',
     *     'BRGL','WIND',' VC1',' VCV',' CC1',' CCV',4*'    '/
      WRITE (IOUT,900)
  900 FORMAT(' ',T25,'----------------------- RUN MODE CHANGES IN',
     *               ' -----------------------'/1X)
      WRITE(IOUT,1900)
 1900 FORMAT(' ',T25,'&NAMEL')
      DO 200 IND = 1,100
      DO 100   I = 1,116
      IF(I.GT.61.AND.I.LT.92) GO TO 101
      IF(CK(I,IND).EQ.CN(I,IND)) GO TO 102
      IF(I.EQ.1.OR.I.EQ.103.OR.I.EQ.109) GO TO 103
      WRITE (IOUT,1000) IPARM(I),NPARM(I),IND,CK(I,IND)
 1000 FORMAT(' ',T25,A4,A4,T34,'(',I2,')=',T40,F12.3)
      GO TO 102
  103 WRITE (IOUT,1002) IPARM(I),NPARM(I),CK(I,1)
 1002 FORMAT(' ',T25,A4,A4,T38,'=',T40,F12.3)
      GO TO 102
  101 IF(CK(I,IND).EQ.CN(I,IND)) GO TO 102
      IEX        = I - ((I-62)/10)*10 - 61
      WRITE (IOUT,1001) IPARM(I),NPARM(I),IND,IEX,CK(I,IND)
 1001 FORMAT(' ',T25,A4,A4,T34,'(',I2,',',I2,')=',T43,F9.3)
  102 CONTINUE
  100 CONTINUE
  200 CONTINUE
      RETURN
      END
