C MEMBER NAME  AXMAP
      SUBROUTINE AXMAP(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     BASIC AXIAL COMPRESSOR MAP READING PROGRAM
C
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      REAL*8 PRDAT(199)
      REAL*8 EFDAT(113)
      DIMENSION DPDES(100),RPMCD(100),WACSD(100),AWACS(100)
      INTEGER NPASS(100)       ,NDAT
C     LOGICAL DUMMY,SSERCH,SERCH,WCONV
      DATA PRDAT     /10.,0.,.2,.4,.6,.7,.8,.9,1.,1.1,1.25,
     A 17.,  0.,  .2,  .4,  .6,  .8,  1., 1.2, 1.4, 1.6, 1.8,  2.,
     B 2.5,  3.,  4.,  6., 10.,100.,
     C   0.,.145 ,.33 , .605, .685, .805, .942,1.044,1.153,1.322,
     D   0.,.1125,.295, .577, .665, .790, .927,1.038,1.150,1.322,
     E   0.,.09  ,.26 , .520, .642, .773, .910,1.030,1.145,1.322,
     F   0.,.075 ,.22 , .438, .592, .745, .890,1.024,1.141,1.322,
     G   0.,.07  ,.18 , .362, .520, .702, .864,1.018,1.136,1.322,
     H   0.,.0625,.155, .307, .445, .633, .825,1.000,1.125,1.322,
     I   0.,.055 ,.135, .265, .382, .557, .750, .960,1.108,1.322,
     J   0.,.05  ,.117, .232, .337, .490, .662, .910,1.072,1.322,
     K   0.,.045 ,.105, .207, .300, .440, .595, .842,1.032,1.322,
     L   0.,.04  ,.095, .186, .270, .398, .537, .767, .982,1.300,
     M   0.,.035 ,.08 , .172, .246, .364, .490, .700, .908,1.225,
     N   0.,.0325,.07 , .140, .202, .300, .405, .572, .738, .985,
     O   0.,.0275,.06 , .120, .170, .252, .342, .482, .616, .820,
     P   0.,.0225,.045, .090, .130, .195, .263, .367, .465, .608,
     Q   0.,.0175,.03 , .062, .090, .132, .180, .250, .315, .410,
     R   0.,.0075,.02 , .037, .055, .080, .110, .150, .188, .238,
     S   0.,.0013,.0027,.004, .008, .010, .014, .016, .020, .028/
      DATA EFDAT     /13.,0.,.34,.5,.7,.8,.9,1.,1.1,1.2,1.3,1.4,1.5,2.,
     A  7.,  .2,  .6,  .7,  .8,  .9,  1.,1.25,
     B .62, .69, .72,.765,.792,.825,.863,.900,.925,.927,.905,.852, .52,
     C .62, .69, .72,.765,.792,.825,.863,.900,.925,.927,.905,.852, .52,
     D .62, .69, .73,.792,.815,.848,.880,.912,.940,.943,.918,.852, .52,
     E .62, .69,.735,.805,.847,.887,.920,.948,.975,.980,.920,.852, .52,
     F .62, .69,.747,.845,.900,.934,.962,.995,1.01,1.00,.940,.874, .54,
     G .62,.700,.788,.897,.936,.965,1.00,1.02,1.02,1.00,.940,.874, .54,
     H .62,.700,.788,.897,.936,.965,1.00,1.02,1.02,1.00,.940,.874, .54/
      DATA    NPASS     /100*0/,NDAT/0/
      IF(NPASS(IND).GT.0) GO TO 100
      NDAT       = NDAT + 1
      DPDES(IND) = PDD(IND) - PID(IND)
      RPMCD(IND) = RPMD(IND)/DSQRT(TID(IND))
      WACSD(IND) = FID(IND)*DSQRT(RD(IND)*TID(IND))/PID(IND)
      NPASS(IND) = NDAT
      AWACS(IND) = 0.0
  100 CONTINUE
C     REWIND IOUT
C     DUMMY      = SSERCH(84,7,1,IMAX,.2)
C     WCONV      = .FALSE.
      RPMC       = RPM(IND)/DSQRT(TI(IND))/RPMCD(IND)
      WACR       = FI(IND)*DSQRT(R(IND)*TI(IND))/PI(IND)
C new non-iterative calculation of RPM
C prdat(1) is the number of speed values (n)
C prdat(2...n+1) are the speed values
C prdat(n+2) is the number of delta P values (m)
C prdat(n+3...n+m+2) are the delta P values
C prdat(n+m+3...n+m+n*m+2) are the flow values
      WACS       = WACR / WACSD(IND)
      NRPMC      = PRDAT(1)
      NDELP      = PRDAT(NRPMC+2)
      IRPMC      = 2
  110 IF (IRPMC .GE. NRPMC) GOTO 120
      IF (PRDAT(IRPMC+1) .GE. RPMC) GOTO 120
      IRPMC      = IRPMC + 1
      GOTO 110
  120 XRPMC = (RPMC - PRDAT(IRPMC)) /
     +       (PRDAT(IRPMC+1) - PRDAT(IRPMC))
      IDELP      = 2
      IWAC       = NDELP + NRPMC + IRPMC + 2
      WAC1       = (XRPMC * PRDAT(IWAC) + (1.-XRPMC) * PRDAT(IWAC-1))
      IWAC       = IWAC + NRPMC
      WAC2       = (XRPMC * PRDAT(IWAC) + (1.-XRPMC) * PRDAT(IWAC-1))
  130 IF (IDELP .GE. NDELP) GOTO 140
      IF (WAC2 .LE. WACS) GOTO 140
      IDELP      = IDELP + 1
      IWAC       = IWAC + NRPMC
      WAC1       = WAC2
      WAC2       = (XRPMC * PRDAT(IWAC) + (1.-XRPMC) * PRDAT(IWAC-1))
      GOTO 130
  140 IF (WACS .GT. WAC1) WACS = WAC1
      IF (WACS .LT. WAC2) WACS = WAC2
      XWAC       = (WACS - WAC1) / (WAC2 - WAC1)
      AWACS(IND) = XWAC * PRDAT(NRPMC+IDELP+2)
     .           + (1.-XWAC) * PRDAT(NRPMC+IDELP+1)
C     IF(AWACS(IND).GT.100.) AWACS(IND) = 100.
C     IF(AWACS(IND).LE.0.) AWACS(IND) = 0.
C 200 WACS       = BIVC(NPASS(IND),PRDAT,RPMC,AWACS(IND))*WACSD(IND)
C     LEH        = ((WACR - WACS)/ 2.)
C     ERROR = WACS - WACR
C     IF (TRACER(84) .OR. ABS(LEH).GT.1.)
C    +     WRITE (IOUT, 6001) LEH, AWACS(IND), ERROR
C6001 FORMAT(' SERCH(84,',F13.1,',',1PG13.6,',',G13.6,') ITC =***')
C     WCONV      = SERCH(84,LEH,AWACS(IND),WACS - WACR)
C     IF(AWACS(IND).GT.100.) AWACS(IND) = 100.
C     IF(AWACS(IND).LE.0.) AWACS(IND) = 0.
C     IF(.NOT.WCONV) GO TO 200
C     DPMAP      = DPDES(IND)*AWACS(IND)*WACS/WACSD(IND)
      DPMAP      = DPDES(IND)*AWACS(IND)*WACS
      PR(IND)    = (DPMAP + PID(IND))/PID(IND)
      DPRD       = DPMAP/DPFL(RPMC)/DPDES(IND)
      EF(IND)    = BIVC(NPASS(IND)+20,EFDAT,DPRD,RPMC)*EFD(IND)
      QN         = QOLOQ(RPMC)*WACSD(IND)
      QOL(IND)   = VI(IND)*QN*PI(IND)/DSQRT(R(IND)*TI(IND))
      RETURN
C     DEBUG UNIT(IOUT),INIT,SUBTRACE
      END
0,1.030,1.145,1.322,
     *   0.,.075 ,.22 , .438, .592, .745, .890,1.024,1.141,1.322,
     *   0.,.07  ,.18 , .362, .520, .702, .864,1.018,1.136,1.322,
     *   0.,.0625,.155, .307, .445, .633, .825,1.000,1.125,1.322,
     *   0.,.055 ,.135, .265, .382, .557, .750, .960,1.108,1.322,
     *   0.,.05  ,.117, .232, .337, .490, .662, .910,1.072,1.322,
     *   0.,.045 ,.105, .207, .300, .440, .595, .842,1.032,1.322,
     *   0.,.04  ,.095, .186, .270, .398, .537, .767, .982,1.300,
     *   0.,.035 ,.08 , .172, .246, .364, .490, .700, .908,1.225,
     *   0.,.0325,.07 , .140, .202, .300, .405, .572, .738, .985,
     *   0.,.0275,.06 , .120, .170, .252, .342, .482, .616, .820,
     *   0.,.0225,.045, .090, .130, .195, .263, .367, .465, .608,
     *   0.,.0175,.03 , .062, .090, .132, .180, .250, .315, .410,
     *   0.,.0075,.02 , .037, .055, .080, .110, .150, .188, .238,
     *   0.,.0013,.0027,.004, .008, .010, .014, .016, .020, .028/
      DATA EFDAT     /13.,0.,.34,.5,.7,.8,.9,1.,1.1,1.2,1.3,1.4,1.5,2.,
     *  7.,  .2,  .6,  .7,  .8,  .9,  1.,1.25,
     * .62, .69, .72,.765,.792,.825,.863,.900,.925,.927,.905,.852, .52,
     * .62, .69, .72,.765,.792,.825,.863,.900,.925,.927,.905,.852, .52,
     * .62, .69, .73,.792,.815,.848,.880,.912,.940,.943,.918,.852, .52,
     * .62, .69,.735,.805,.847,.887,.920,.948,.975,.980,.920,.852, .52,
     * .62, .69,.747,.845,.900,.934,.962,.995,1.01,1.00,.940,.874, .54,
     * .62,.700,.788,.897,.936,.965,1.00,1.02,1.02,1.00,.940,.874, .54,
     * .62,.700,.788,.897,.936,.965,1.00,1.02,1.02,1.00,.940,.874, .54/
      DATA    NPASS     /100*0/,NDAT/0/
      IF(NPASS(IND).GT.0) GO TO 100
      NDAT       = NDAT + 1
      DPDES(IND) = PDD(IND) - PID(IND)
      RPMCD(IND) = RPMD(IND)/DSQRT(TID(IND))
      WACSD(IND) = FID(IND)*DSQRT(RD(IND)*TID(IND))/PID(IND)
      NPASS(IND) = NDAT
      AWACS(IND) = 0.0
  100 CONTINUE
C     REWIND IOUT
C     DUMMY      = SSERCH(84,7,1,IMAX,.2)
C     WCONV      = .FALSE.
      RPMC       = RPM(IND)/DSQRT(TI(IND))/RPMCD(IND)
      WACR       = FI(IND)*DSQRT(R(IND)*TI(IND))/PI(IND)
C new non-iterative calculation of RPM
C prdat(1) is the number of speed values (n)
C prdat(2...n+1) are the speed values
C prdat(n+2) is the number of delta P values (m)
C prdat(n+3...n+m+2) are the delta P values
C prdat(n+m+3...n+m+n*m+2) are the flow values
      WACS       = WACR / WACSD(IND)
      NRPMC      = PRDAT(1)
      NDELP      = PRDAT(NRPMC+2)
      IRPMC      = 2
  110 IF (IRPMC .GE. NRPMC) GOTO 120
      IF (PRDAT(IRPMC+1) .GE. RPMC) GOTO 120
      IRPMC      = IRPMC + 1
      GOTO 110
  120 XRPMC = (RPMC - PRDAT(IRPMC)) /
     *       (PRDAT(IRPMC+1) - PRDAT(IRPMC))
      IDELP      = 2
      IWAC       = NDELP + NRPMC + IRPMC + 2
      WAC1       = (XRPMC * PRDAT(IWAC) + (1.-XRPMC) * PRDAT(IWAC-1))
      IWAC       = IWAC + NRPMC
      WAC2       = (XRPMC * PRDAT(IWAC) + (1.-XRPMC) * PRDAT(IWAC-1))
  130 IF (IDELP .GE. NDELP) GOTO 140
      IF (WAC2 .LE. WACS) GOTO 140
      IDELP      = IDELP + 1
      IWAC       = IWAC + NRPMC
      WAC1       = WAC2
      WAC2       = (XRPMC * PRDAT(IWAC) + (1.-XRPMC) * PRDAT(IWAC-1))
      GOTO 130
  140 IF (WACS .GT. WAC1) WACS = WAC1
      IF (WACS .LT. WAC2) WACS = WAC2
      XWAC       = (WACS - WAC1) / (WAC2 - WAC1)
      AWACS(IND) = XWAC * PRDAT(NRPMC+IDELP+2)
     *           + (1.-XWAC) * PRDAT(NRPMC+IDELP+1)
C     IF(AWACS(IND).GT.100.) AWACS(IND) = 100.
C     IF(AWACS(IND).LE.0.) AWACS(IND) = 0.
C 200 WACS       = BIVC(NPASS(IND),PRDAT,RPMC,AWACS(IND))*WACSD(IND)
C     LEH        = ((WACR - WACS)/ 2.)
C     ERROR = WACS - WACR
C     IF (TRACER(84) .OR. ABS(LEH).GT.1.)
C    +     WRITE (IOUT, 6001) LEH, AWACS(IND), ERROR
C6001 FORMAT(' SERCH(84,',F13.1,',',1PG13.6,',',G13.6,') ITC =***')
C     WCONV      = SERCH(84,LEH,AWACS(IND),WACS - WACR)
C     IF(AWACS(IND).GT.100.) AWACS(IND) = 100.
C     IF(AWACS(IND).LE.0.) AWACS(IND) = 0.
C     IF(.NOT.WCONV) GO TO 200
C     DPMAP      = DPDES(IND)*AWACS(IND)*WACS/WACSD(IND)
      DPMAP      = DPDES(IND)*AWACS(IND)*WACS
      PR(IND)    = (DPMAP + PID(IND))/PID(IND)
      DPRD       = DPMAP/DPFL(RPMC)/DPDES(IND)
      EF(IND)    = BIVC(NPASS(IND)+20,EFDAT,DPRD,RPMC)*EFD(IND)
      QN         = QOLOQ(RPMC)*WACSD(IND)
      QOL(IND)   = VI(IND)*QN*PI(IND)/DSQRT(R(IND)*TI(IND))
      RETURN
C     DEBUG UNIT(IOUT),INIT,SUBTRACE
      END
