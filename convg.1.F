C MEMBER NAME  CONVG
      SUBROUTINE CONVG(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       SYSTEM FLOW SOLUTION CALCULATION
C
C  INPUT---
C     IND    - DRIVEN SYSTEM NUMBER FOR FLOW ITERATION
      LOGICAL DUMMY,SSERCH,SERCH
#include "/home/edscan/src/ELEIIHCO"
      INTEGER IPASS(30)
      DATA IPASS/30*0/
      NSYS        = IND
      IF(IPASS(IND).GT.0) GO TO 200
      ISTART(IND) = .FALSE.
      IF(TIME.LE.2.*T) GO TO 10
      IF(FGES(IND).LT.1.) FGES(IND) = 1.
   10 PTURB       = .005*FGES(IND)
      IF(PTURB.LT.1.) PTURB = 1.
      IF(TIME.NE.0.) GO TO 20
      IF(JCON(IND).LT.5) GO TO 20
      PTURB = .005 * PI(INCO(IND))
      IF(PTURB.LT..1) PTURB = .1
      IF(.NOT. EXTRAC(INCO(IND))) GO TO 20
      IF(PI(INCO(IND)).LT..1) PI(INCO(IND)) = PD(INCO(IND)-1)
   20 DUMMY       = SSERCH(IND,7,3,IMAX,PTURB)
      IPASS(IND)  = IPASS(IND) + 1
      RETURN
C     COMPUTE FGES FROM LEH VALUE
  200 JCONX       = JCON(IND)
      GO TO (210, 220, 230, 240, 250, 260, 270), JCONX
C     JCON(IND)   =1: CONSTANT SYSTEM RESISTANCE LINE
  210 QREQ        = DQIN * QOL(NIT(IND)) + QOL(NIT(IND))
      IF(IOL.EQ.1) QREQ = QOL(NIT(IND))
      IF(IOL.EQ.2) QREQ = QSST(NIT(IND))
      IF(IOL.EQ.3) QREQ = QSSG(NIT(IND))
      LEH         = ((QI(NIT(IND))-QREQ)/TOL)
      ISTART(IND) = SERCH(IND,LEH,FGES(IND),QI(NIT(IND))-QREQ)
      GO TO 298
C     JCON(IND)   =2: CONSTANT DISCHARGE VOLUME PRESSURE
  220 LEH         = ((PST(NIT(IND)) - PI(NIT(IND)))/TOL)
      ISTART(IND) = SERCH(IND,LEH,FGES(IND),PI(NIT(IND))-PST(NIT(IND)))
      GO TO 298
C     JCON(IND)   =3: CONSTANT DISCHARGE PRESSURE
  230 LEH         = ((PP(IND) - PD(NIT(IND)))/TOL)
      ISTART(IND) =SERCH(IND,LEH,FGES(IND),PD(NIT(IND))-PP(IND))
      GO TO 298
C     JCON(IND)   =4: CHOKED FLOW EXPANDER
  240 J           = NIT(IND)
      AREA        = FI(J)*DSQRT(R(J)*TI(J))*ZI(J)**.25/PI(J)
      LEH         = ((AREA-A(J))/(TOL*100.))
      ISTART(IND) = SERCH(IND, LEH, FGES(IND), AREA-A(J))
      GO TO 298
C     JCON(IND)   =5: SIDE STREAM FLOW AND PRESSURE
C                     FOR FIRST SECTION OF SIDELOAD MACHINES
  250 J           = NIT(IND)
      K           = INCO(IND)
      IF(TIME.GT.0.) GO TO 251
      FERR        = 0.
      VMCAL       = TRINT(J,FERR,DTC(J))
      PST(J)      = VMCAL*ZD(J)*R(J)*TD(J)/(VOL(J)*SQF)
CCC      LEH         = ((PD(J)-PI(J+1))/TOL)
CCC      ISTART(IND) = SERCH(IND,LEH,PI(K),PD(J)-PI(J+1))
         LEH        =((PI(JLAST) - PST(JLAST))/TOL)
         ISTART(IND)=SERCH(IND,LEH,PI(K),PI(JLAST)-PST(JLAST))
      IF(PI(K).LT..01) PI(K) = .01
*        if (abs(pi(jlast) - pst(jlast)) .gt. 0.01 .and.
*    &         istart(ind)) then
*           ipass(ind) = 0
*           istart(ind) = .false.
*        end if
      GO TO 298
  251 fold(j)     = fi(j+1) - fsum(j+1,1)
      fd(j)       = fold(j) + fsum(j,2)
      FERR        = (FI(J)-FD(J))/S
      VMCAL       = TRINT(J,FERR,DTC(J))
      PST(J)      = VMCAL*ZD(J)*R(J)*TD(J)/(VOL(J)*SQF)
      LEH         = ((PST(J)-PI(J+1))/TOL)
      ISTART(IND) = SERCH(IND,LEH,FGES(IND),PI(J+1)-PST(J))
      GO TO 298
C     JCON(IND)   =6: SIDE STREAM FLOW AND PRESSURE
C                     FOR INTERMEDIATE SECTION(S) OF SIDELOAD MACHINES
  260 J           = NIT(IND)
      K           = INCO(IND)
      IF(TIME.GT.0.) GO TO 261
      FERR        = 0.
      VMCAL       = TRINT(J,FERR,DTC(J))
      PST(J)      = VMCAL*ZD(J)*R(J)*TD(J)/(VOL(J)*SQF)
CCC      LEH         = ((PD(J)-PI(J+1))/TOL)
CCC      ISTART(IND) = SERCH(IND,LEH,PI(K),PD(J)-PI(J+1))
CCC      IF(PI(K).LT..01) PI(K) = .01
         ISTART(IND) = .TRUE.
      GO TO 298
  261 fold(j)     = fi(j+1) - fsum(j+1,1)
      fd(j)       = fold(j) + fsum(j,2)
      FERR        = (FI(J)-FD(J))/S
      VMCAL       = TRINT(J,FERR,DTC(J))
      PST(J)      = VMCAL*ZD(J)*R(J)*TD(J)/(VOL(J)*SQF)
      LEH         = ((PST(J)-PI(J))/TOL)
      ISTART(IND) = SERCH(IND,LEH,FGES(IND),PI(J)-PST(J))
      GO TO 298
C     JCON(IND)   =7: LAST SECTION OF SIDELOAD MACHINE
C                     CONSTANT DISCHARGE VOLUME PRESSURE, VARY P FOR S.S
  270 J           = NIT(IND)
      K           = INCO(IND)
      IF(TIME.GT.0.) GO TO 271
CCC      LEH        =((PI(J) - PST(J))/TOL)
CCC      ISTART(IND)=SERCH(IND,LEH,PI(K),PI(J)-PST(J))
CCC      IF(PI(K).LT..01) PI(K) = .01
         JLAST = J
         ISTART(IND) = .TRUE.
      GO TO 298
  271 LEH        =((PST(J) - PI(J))/TOL)
      ISTART(IND)=SERCH(IND,LEH,FGES(IND),PI(J)-PST(J))
  298 IF(FGES(IND).LE..0) FGES(IND) = .0
      IF(ISTART(IND))    IPASS(IND) = 0
      RETURN
      END
