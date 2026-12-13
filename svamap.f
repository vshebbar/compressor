C MEMBER NAME  SVAMAP
      SUBROUTINE SVAMAP(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     AXIAL COMPRESSOR STATOR VANE CORRECTION PROGRAM
C
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      REAL*8 SVDAT(109)
      REAL*8 EVDAT(137)
      REAL*8 EFDAT(113)
      REAL*8 DPDES(100),RPMCD(100),WACSD(100),DPDCS(100)
      INTEGER NPASS(100)      , NDAT
C     LOGICAL DUMMY,SSERCH,SERCH,WCONV
      DATA SVDAT     /11.,0.,.6,.8,.9,1.,1.1,1.2,1.3,1.35,1.4,1.595,
     A  8., -1.,  0.,  .1,  .2,  .4,  .6,  .8,  1.,
     B1.194,1.170,1.165,1.160,1.155,1.147,1.125,1.080,1.025, .900,  0.,
     C1.040,1.025,1.020,1.010,1.000, .980, .950, .890, .840, .710,  0.,
     E1.004, .985, .980, .975, .960, .943, .910, .852, .797, .662,  0.,
     F .982, .950, .945, .938, .923, .907, .870, .815, .760, .622,  0.,
     G .895, .875, .870, .862, .850, .835, .795, .740, .680, .545,  0.,
     H .820, .800, .795, .778, .755, .720, .665, .577, .512, .430,  0.,
     I .730, .715, .686, .665, .630, .583, .515, .425, .370, .317,  0.,
     J .663, .630, .583, .540, .485, .425, .355, .277, .235, .192,  0./
      DATA EVDAT     /16.,0.,.15,.24,.34,.5,.6,.7,.8,.9,1.,1.1,1.2,1.3,
     A1.4,1.61,2.,7.,-1.,0.,.2,.4,.6,.8,1.,
     B .625, .650, .664, .680, .705, .750, .800, .850, .900, .950, .980,
     C1.010,1.020, .980, .837, .575,
     D .625, .655, .675, .700, .787, .841, .895, .935, .967,1.000,1.020,
     E1.020, .995, .943, .800, .540,
     F .625, .655, .697, .745, .825, .875, .920, .955, .975,1.005,1.010,
     G .990, .940, .895, .800, .540,
     H .625, .655, .708, .760, .840, .895, .933, .963, .978, .985, .985,
     I .965, .927, .885, .800, .540,
     J .625, .655, .708, .760, .840, .890, .926, .955, .968, .970, .968,
     K .933, .900, .868, .800, .540,
     L .625, .655, .700, .750, .830, .870, .902, .915, .922, .925, .920,
     M .896, .873, .850, .800, .540,
     N .625, .655, .677, .738, .807, .851, .880, .887, .887, .885, .870,
     O .855, .842, .830, .800, .540/
      DATA EFDAT     /13.,0.,.34,.5,.7,.8,.9,1.,1.1,1.2,1.3,1.4,1.5,2.,
     A  7.,  .2,  .6,  .7,  .8,  .9,  1.,1.25,
     B .62, .69, .72,.765,.792,.825,.863,.900,.925,.927,.905,.852, .52,
     C .62, .69, .72,.765,.792,.825,.863,.900,.925,.927,.905,.852, .52,
     D .62, .69, .73,.792,.815,.848,.880,.912,.940,.943,.918,.852, .52,
     E .62, .69,.735,.805,.847,.887,.920,.948,.975,.980,.920,.852, .52,
     F .62, .69,.747,.845,.900,.934,.962,.995,1.01,1.00,.940,.874, .54,
     G .62,.700,.788,.897,.936,.965,1.00,1.02,1.02,1.00,.940,.874, .54,
     H .62,.700,.788,.897,.936,.965,1.00,1.02,1.02,1.00,.940,.874, .54/
      DATA    NPASS    /100*0/, NDAT/0/
      IF(NPASS(IND).GT.0) GO TO 100
      NDAT       = NDAT + 1
      DPDES(IND) = PDD(IND) - PID(IND)
      RPMCD(IND) = RPMD(IND)/DSQRT(TID(IND))
      WACSD(IND) = FID(IND)*DSQRT(RD(IND)*TID(IND))/PID(IND)
      NPASS(IND) = NDAT
      DPDCS(IND) = 1.
  100 CONTINUE
C     REWIND IOUT
C     DUMMY      = SSERCH(87,7,1,IMAX,.1)
C     WCONV      = .FALSE.
      RPMC       = RPM(IND)/DSQRT(TI(IND))/RPMCD(IND)
      WACI       = FI(IND)*DSQRT(R(IND)*TI(IND))/PI(IND)
      WACFL      = QOLOQ(RPMC)*WACSD(IND)
      WACR       = WACI/WACFL
C new non-iterative calculation of DPDCS
C svdat(1) is the number of dpdcs values (n)
C svdat(2...n+1) are the dpdcs values
C svdat(n+2) is the number of sva values (m)
C svdat(n+3...n+m+2) are the sva values
C svdat(n+m+3...n+m+n*m+2) are the flow values
      WACS       = WACR
      NDPDCS     = SVDAT(1)
      NSVA       = SVDAT(NDPDCS+2)
      ISVA       = 2
  110 IF (ISVA .GE. NSVA) GOTO 120
      IF (SVDAT(NDPDCS+ISVA+2) .GE. SVA(IND)) GOTO 120
      ISVA       = ISVA + 1
      GOTO 110
  120 XSVA = (SVA(IND) - SVDAT(NDPDCS+ISVA+1)) /
     +       (SVDAT(NDPDCS+ISVA+2) - SVDAT(NDPDCS+ISVA+1))
      IDPDCS     = 2
      IWAC       = ISVA * NDPDCS + NSVA + 3
      WAC1       = XSVA * SVDAT(IWAC) + (1.-XSVA) * SVDAT(IWAC-NDPDCS)
      IWAC       = IWAC + 1
      WAC2       = XSVA * SVDAT(IWAC) + (1.-XSVA) * SVDAT(IWAC-NDPDCS)
  130 IF (IDPDCS .GE. NDPDCS) GOTO 140
      IF (WAC2 .LE. WACS) GOTO 140
      IDPDCS     = IDPDCS + 1
      IWAC       = IWAC + 1
      WAC1       = WAC2
      WAC2       = XSVA * SVDAT(IWAC) + (1.-XSVA) * SVDAT(IWAC-NDPDCS)
      GOTO 130
  140 IF (WACS .GT. WAC1) WACS = WAC1
      IF (WACS .LT. WAC2) WACS = WAC2
      XWAC       = (WACS - WAC1) / (WAC2 - WAC1)
      DPDCS(IND) = XWAC * SVDAT(IDPDCS+1) + (1.-XWAC) * SVDAT(IDPDCS)
C old calculation of DPDCS by iteration
C 200 WACS       = BIVC(NPASS(IND)+40,SVDAT,DPDCS(IND),SVA(IND))
C     LEH        = (WACR - WACS) / .000001
C     WCONV      = SERCH(87,LEH,DPDCS(IND),WACS - WACR)
C     ERROR = WACS - WACR
C     IF (TRACER(87) .OR. ABS(LEH).GT.1.)
C    +     WRITE (IOUT, 6001) LEH, DPDCS(IND), ERROR
C6001 FORMAT(' SERCH(87,',F13.1,',',1PG13.6,',',G13.6,') ITC =***')
C     IF(DPDCS(IND).LE.0.) DPDCS(IND) = 0.
C     IF(DPDCS(IND).GE.1.594) DPDCS(IND)=1.594
C     IF(.NOT.WCONV) GO TO 200
C end of old calculation
      EFDCS      = BIVC(NPASS(IND)+60,EVDAT,DPDCS(IND),SVA(IND))
      DPDOL      = SVADP(WACS)
      EFDOL      = SVAEF(DPDOL)
      IF(SVA(IND).LT.0.) GO TO 300
      IF(DPDOL.LE.0.) GO TO 300
      EFRAT      = EFDCS/EFDOL
      DPRAT      = DPDCS(IND)/DPDOL
      IF(EFRAT.LE.0.) EFRAT = 0.
      IF(DPRAT.LE.0.) DPRAT = 0.
      PR(IND)    = PI(IND)*(PR(IND)-1.)*DPRAT/PI(IND) + 1.
      EF(IND)    = EF(IND)*EFRAT
      RETURN
  300 PDP        = DPFL(RPMC)*DPDCS(IND)*DPDES(IND)
      EFOL       = BIVC(NPASS(IND)+80,EFDAT,1.0D0,RPMC)
      EFP        = EFDCS*EFOL
      PR(IND)    = (PDP + PI(IND))/PI(IND)
      EF(IND)    = EFP * EFD(IND)
      RETURN
C     DEBUG UNIT(IOUT),INIT,SUBTRACE
      END
