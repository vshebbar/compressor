C MEMBER NAME  VHTXFR
      SUBROUTINE VHTXFR(IND,VX,FX)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     VOLUME HEAT TRANSFER
C
C      09/13/84 (CJC) CONVERT TO NON-ITERATIVE CALCULATION PROCEDURE
C      04/21/86 (CJC) ALWAYS CALCULATE AND PREVENT DIVISION BY ZERO
C
#include "/home/edscan/src/ELEIIHCO"
      DIMENSION TOUT(100)
      DATA TOUT/100*0./
      CPG(IND)   = R(IND)*XK(IND)/(BT*(XK(IND)-1.))
      CPI        = CPG(IND)
      IF(WG(IND).NE.WGI(IND)) CPI = WG(IND)/WGI(IND)*CPG(IND)
      TD(IND)    = TI(IND)
      IF(U(IND).EQ.0.) RETURN
      FCPT       = FX*CPI*TI(IND)
      SFCPT      = FMUL2(IND)
      if (u(ind) .lt. 0) then
         cvg     = cpg(ind) ! old (wrong) calculation method (dH = dHin - dHout)
      else
         cvg     = cpg(ind) / xk(ind) ! correct calculation (dU = dHin - dHout)
         if (u(ind) .lt. 1.)
     &      cvg = u(ind) * cvg + (1. - u(ind)) * cpg(ind)
      end if
      IF(TIME.EQ.0.) GO TO 100
      IF(VOL(IND).EQ.0.) GO TO 100
C     OMASS      = VOL(IND)/VX
      xMASS      = TRIN(IND, (FX+FSUM(IND,1))/S, 0D0)
      if (xmass .lt. 1d-9) xmass = 1d-9
      DHDT       = (FCPT + SFCPT) / S
      DHT        = TRIN(IND+100,DHDT,0D0)
      if (dht .lt. 1d-18) dht = 1d-18
      OMASS      = TRIN(IND, (FX+FSUM(IND,1)-FD(IND))/S, 0D0)
      if (omass .lt. 1d-9) omass = 1d-9
      tout(ind)  = dht / (cvg * omass + cpg(ind) * (xmass - omass))
      DHDT       = (FCPT + SFCPT - FD(IND) * CPG(IND) * TOUT(IND)) / S
      DHT        = TRIN(IND+100,DHDT,0D0)
      if (dht .lt. 1d-18) dht = 1d-18
      TD(IND)    = DHT/(cvg*OMASS)
      if (abs(td(ind) - tout(ind)) .gt. 5e-10 * td(ind)) then
         print *, ind, td(ind), tout(ind), dht, cvg, omass
         td(ind) = ti(ind)
         tout(ind) = ti(ind)
         if (myuid() .eq. 5581) go to 100 ! test fix for me only
         stop 666
      end if
      RETURN
  100 TD(IND) = TI(IND)
      FT         = FX + FSUM(IND,1)
      IF (FT.NE.0. .AND. FCPT+SFCPT.NE.0.)
     +   TD(IND) = (FCPT + SFCPT) / (CPG(IND) * FT)
      TOUT(IND)  = TD(IND)
      IF(VOL(IND).EQ.0.) RETURN
      OMASS      = VOL(IND)*TI(IND)/(VX*TOUT(IND))
      DUMMY      = TRIN(IND, 0D0, OMASS)
      DHT        = TRIN(IND+100,0D0,OMASS*cvg*TOUT(IND))
      RETURN
      END
L, CALCZ, DESGN, CHECK,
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
# 11 "vhtxfr.F" 2 
      DIMENSION TOUT(100)
      DATA TOUT/100*0./
      CPG(IND)   = R(IND)*XK(IND)/(BT*(XK(IND)-1.))
      CPI        = CPG(IND)
      IF(WG(IND).NE.WGI(IND)) CPI = WG(IND)/WGI(IND)*CPG(IND)
      TD(IND)    = TI(IND)
      IF(U(IND).EQ.0.) RETURN
      FCPT       = FX*CPI*TI(IND)
      SFCPT      = FMUL2(IND)
      if (u(ind) .lt. 0) then
         cvg     = cpg(ind) ! old (wrong) calculation method (dH = dHin - dHout)
      else
         cvg     = cpg(ind) / xk(ind) ! correct calculation (dU = dHin - dHout)
         if (u(ind) .lt. 1.)
     *      cvg = u(ind) * cvg + (1. - u(ind)) * cpg(ind)
      end if
      IF(TIME.EQ.0.) GO TO 100
      IF(VOL(IND).EQ.0.) GO TO 100
C     OMASS      = VOL(IND)/VX
      xMASS      = TRIN(IND, (FX+FSUM(IND,1))/S, 0D0)
      if (xmass .lt. 1d-9) xmass = 1d-9
      DHDT       = (FCPT + SFCPT) / S
      DHT        = TRIN(IND+100,DHDT,0D0)
      if (dht .lt. 1d-18) dht = 1d-18
      OMASS      = TRIN(IND, (FX+FSUM(IND,1)-FD(IND))/S, 0D0)
      if (omass .lt. 1d-9) omass = 1d-9
      tout(ind)  = dht / (cvg * omass + cpg(ind) * (xmass - omass))
      DHDT       = (FCPT + SFCPT - FD(IND) * CPG(IND) * TOUT(IND)) / S
      DHT        = TRIN(IND+100,DHDT,0D0)
      if (dht .lt. 1d-18) dht = 1d-18
      TD(IND)    = DHT/(cvg*OMASS)
      if (abs(td(ind) - tout(ind)) .gt. 5e-10 * td(ind)) then
         print *, ind, td(ind), tout(ind), dht, cvg, omass
         td(ind) = ti(ind)
         tout(ind) = ti(ind)
         if (myuid() .eq. 5581) go to 100 ! test fix for me only
         stop 666
      end if
      RETURN
  100 TD(IND) = TI(IND)
      FT         = FX + FSUM(IND,1)
      IF (FT.NE.0. .AND. FCPT+SFCPT.NE.0.)
     *   TD(IND) = (FCPT + SFCPT) / (CPG(IND) * FT)
      TOUT(IND)  = TD(IND)
      IF(VOL(IND).EQ.0.) RETURN
      OMASS      = VOL(IND)*TI(IND)/(VX*TOUT(IND))
      DUMMY      = TRIN(IND, 0D0, OMASS)
      DHT        = TRIN(IND+100,0D0,OMASS*cvg*TOUT(IND))
      RETURN
      END
