C MEMBER NAME  HETXFR
      SUBROUTINE HETXFR(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     TEMPERATURE DROP DUE TO HEAT TRANSFER
C
#include "/home/edscan/src/ELEIIHCO"
      LOGICAL DUMMY,SSERCH,SERCH,FCFL
      IF(U(IND).EQ.0.) RETURN
      IF(TIME.GT.0.) DUMMY = SSERCH(82,15,3,IMAX,1D0)
      IF(TIME.EQ.0.) DUMMY = SSERCH(82,7,3,IMAX,1D0)
      FCFL                 = .FALSE.
      CPG(IND)             = R(IND)*XK(IND)/(BT*(XK(IND)-1.))
      IF(TIME.EQ.0.) OMASS = VOL(IND+1)/VI(IND)
      IF(TINT(2,IND+1).GT.0.) OMASS = TINT(2,IND+1)
      IF(TIME.EQ.0.) THT   = TDD(IND)
      IF(TIME.GT.0.) THT   = TD(IND)
      FIN                  = FI(IND)*S
      CPGOUT               = CPG(IND+1)
      IF(CPGOUT.EQ.0.)  CPGOUT = CPG(IND)
      FOUT                 = FD(IND+1)*S
      IF(TIME.EQ.0.) FOUT  = FD(IND)*S
      FCIN                 = FC(IND)*S
*     IF (THT .GT. TI(IND)) THT = TCI(IND)
      if ((ti(ind) - tht) * (tht - tci(ind)) .le. 0.) then
         tht               = 0.5 * (ti(ind) + tci(ind))
      end if
  100 CONTINUE
      QKNO                 = 0.
      IF(DHD(IND).NE.0.)  QKNO = FIN*(1.-PFLO(IND))*DHD(IND)
      QL                   = QCAL(IND,FCIN,FIN,THT,FOUT,QKNO)
      QERR       = QL - FIN*CPG(IND)*TI(IND)+FOUT*CPGOUT*THT-QKNO
      QERR                 = QERR/(S*S)
      IF(TIME.GT.0.) QERR  =-QERR
      HT                   = TRINT(IND,QERR,OMASS*CPGOUT*THT)
      TD(IND)              = HT/CPGOUT/OMASS
*     IF (TD(IND) .GT. TCI(IND)) GOTO 110
*     TD(IND)              = TCI(IND)
*     TINT(2,IND)          = TD(IND) * CPGOUT * OMASS
* 110 CONTINUE
      if (time .ne. 0.) then
         LEH               = ((THT-TD(IND))/(.2*TOL))
         FCFL              = SERCH(82,LEH,THT,TD(IND))
      else
         LEH               = (QERR/(4.*TOL))
         FCFL              = SERCH(82,LEH,THT,-QERR)
      endif
      if (ti(ind) .eq. tci(ind)) then
         tht = ti(ind)
      else if (ti(ind) .ge. tci(ind)) then
         IF (THT .LT. TCI(IND)) THT = TCI(IND)
         IF (THT .GT. TI(IND)) THT = TI(IND)
      else
         IF (THT .GT. TCI(IND)) THT = TCI(IND)
         IF (THT .LT. TI(IND)) THT = TI(IND)
      end if
      IF(.NOT.FCFL) GO TO 100
      tht = td(ind)
      if (ti(ind) .eq. tci(ind)) then
         tht = ti(ind)
      else if (ti(ind) .ge. tci(ind)) then
         IF (THT .LT. TCI(IND)) THT = TCI(IND)
         IF (THT .GT. TI(IND)) THT = TI(IND)
      else
         IF (THT .GT. TCI(IND)) THT = TCI(IND)
         IF (THT .LT. TI(IND)) THT = TI(IND)
      end if
      if (tht .ne. td(ind)) then
         td(ind)           = tht
         TINT(2,IND)       = TD(IND) * CPGOUT * OMASS
      end if
      TIMR(2,IND)          = TD(IND)
      IF(TIME.GT.0.) TD(IND) = TIMR(1,IND)
      RETURN
      END
