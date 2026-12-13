C MEMBER NAME  DYNAMS
      SUBROUTINE DYNAMS(IND,INDI,INDG)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       SOLUTION OF THE SPEED EQUATION
C
C  INPUT---
C     IND - SHAFT NUMBER
C     INDI - CONTROLLER NUMBER FOR SPEED GOVERNOR (0 IF MOTOR DRIVE)
C     INDG - SYNCHRONOUS Motor/GENERATOR COMPONENT NUMBER (0 IF NONE)
      LOGICAL DUMMY,SSERCH,SERCH,ANY
#include "/home/edscan/src/ELEIIHCO"
      REAL*8 RPMS(10)
      INTEGER NLOP(10)
      INTEGER NLOOP(10)
      DATA    NLOP    /10*0/
      DATA    NLOOP    /10*0/
      SUMHP    = 0.
      RPMS(IND)= 0.
      SSINER   = 0.
      ANY      = .FALSE.
      DO 50 I = 1,NPART
      IF (ISHAFT(I) .NE. IND) GOTO 50
      IF(.NOT.ANY) RPMS(IND)= RPM(I)
      if (i .ne. indg) SUMHP    = SUMHP + GHP(I)
      SSINER   = SSINER + CCINER(I)
      ANY      = .TRUE.
   50 CONTINUE
      if (indg .ne. 0) then
         if (vr(indg) .ne. 0.) then ! torque-limited synchronous motor
            if (rpm(indg) .lt. rpmd(indg)) then
               ghp(indg) = ghpd(indg) * rpm(indg) / rpmd(indg)
            else
               ghp(indg) = ghpd(indg)
            endif
            sumhp = sumhp + ghp(indg)
         endif
      end if
      IF(.NOT.ANY) RPMS(IND) = RPMS(IND-1)
      IF(RAMPS) GOTO 400
      XNDOT = 0.
      IF(TIME.EQ.0.) GOTO 100
      IF(.NOT.ANY) GOTO 100
C NORMAL ITERATION FOR TIME > 0
      XNTURB = DMAX1(1d0,T*DABS(DOTN(IND)))*1.1
      XNDOT    = SPCON*SUMHP/(SSINER*RPMS(IND))
      DOTN(IND) = XNDOT
*     IF(NLOP(IND).LE.0) DUMMY = SSERCH(30+IND,15,3,IMAX,XNTURB)
      if (nlop(ind) .le. 0) then ! first pass: initialize power iteration
         if (indg .eq. 0. .or. ghpd(indg) .eq. 0. .or. ! if no active synchronous motor or generator
     &         vr(indg) .ne. 0.) then ! or torque-limited synchronous motor
            dummy = sserch(30+ind,15,3,imax,xnturb) ! iterate speed to match computed speed
         else
            dummy = sserch(30+ind,7,3,imax,xnturb) ! this set-up should never be used
         end if
      end if
C       TRAPEZOIDAL INTEGRATION FOR SPEED
      RPMC     = SPINT(IND,XNDOT,RPMS(IND))
C       SPEED ITERATION
      loc       = ind + 2490
      if (indg .eq. 0. .or. ghpd(indg) .eq. 0. .or. ! if no active synchronous component
     &      vr(indg) .ne. 0.) then ! or torque-limited synchronous motor
         LEH      = ((RPMS(IND)- RPMC)/.01)
         IF (NLOP(IND).GT.0)
     &         SPEED(IND) = SERCH(30+IND,LEH,RPMS(IND),RPMC) ! iterate on speed for convergence within 0.01 RPM
         if (rpms(ind) .lt. 0.1) rpms(ind) = 0.1
         NLOP(IND) = 1
         IF(RPMS(IND).LE..1) RPMS(IND)= .1
         if (indg .ne. 0.) then
            if (ghpd(indg) .gt. 0. .and. vr(indg) .ne. 0) then ! torque-limited synchronous motor
               rpmlim = vr(indg) * rpmd(indg) 
               if (rpms(ind) .ge. rpmlim) then ! reached synchronous speed
                  rpms(ind) = rpmlim ! limit speed increase
                  if (speed(ind)) then ! if converged, calculate power for print & plot
                     xndot     = (rpms(ind) - timr(1,loc)) / t ! calculate actual acceleration
                     dotn(ind) = xndot
                     xt(2,loc) = xndot
                     ghp(indg) = ssiner * rpms(ind) * xndot / spcon - 
     &                  sumhp + ghp(indg) ! adjust power for limited acceleration
                  end if
               end if
            endif
         endif
      else ! active synchronous component with no torque limit
         rpms(ind) = rpmd(indg) ! force correct speed
*        if (vr(indg) .ne. 0.) rpms(ind) = rpmd(indg) * vr(indg) ! this line should be unnecessary
         if (nlop(ind) .gt. 0.) then ! calculate power on second pass, then declare convergence
            xndot     = (rpms(ind) - timr(1,loc)) / t
            dotn(ind) = xndot
            xt(2,loc) = xndot
            speed(ind) = .true.
            ghp(indg) = ssiner * rpms(ind) * xndot / spcon - sumhp
         end if
         nlop(ind) = 1
      end if
      timr(2,loc) = rpms(ind)
      if (speed(ind) .and. indg .ne.0) ! calculate torque for plotting
     &   tor(indg) = bh * ghp(indg) / (2. * py * rpm(indg))
      IF(SPEED(IND)) NLOP(IND) = 0
      DO 60 I = 1,NPART
      IF(ISHAFT(I).EQ.IND) RPM(I) = RPMS(IND)
   60 CONTINUE
C NO GHPITR TYPE ACTION IS REQUIRED
      RETURN
C INITIALIZE INTEGRATION FOR TIME = 0 OR NO COMPONENTS
  100 RPMC     = SPINT(IND,XNDOT,RPMS(IND))
      RPMS(IND) = RPMC
      NLOP(IND) = 0
      if (indg .ne. 0) then
         if (rpmd(indg) .lt. 0) rpmd(indg) = abs(rpm(indg))
      endif
      DO 70 I = 1,NPART
      IF(ISHAFT(I).EQ.IND) RPM(I) = RPMS(IND)
   70 CONTINUE
C DO GHPITR TYPE ACTION
      GOTO 1300
C SET SPEEDS FOR RAMPS
  400 NLOP(IND) = 0
      if (indg .ne. 0) then
         if (rpmd(indg) .lt. 0) rpmd(indg) = abs(rpm(indg))
      endif
      DO 80 I = 1,NPART
      IF(ISHAFT(I).EQ.IND) RPM(I) = RPMS(IND)
   80 CONTINUE
C DO GHPITR TYPE ACTION
C
C       TURBINE/MOTOR HORSEPOWER ITERATION CALCULATION
C
      SPEED(IND) = .TRUE.
C IF RAMPS IS FALSE, WE CAN'T GET HERE
C     IF(TIME.GT.0. .AND. .NOT.RAMPS) RETURN
C     IF(.NOT.RAMPS) GOTO 1300
      IF(INDI.EQ.0) GOTO 1300
      IF(CLIM(INDI).LT.0.) RETURN
      IF(ICONT(INDI).EQ.13) GOTO 1300
      IF(ICONT(INDI).EQ.10) GOTO 1300
      IF(TIME.GT.0) RETURN
 1300 SPEED(IND) = .TRUE.
      IF(.NOT.ANY) RETURN
         speed(ind) = indg .ne. 0 .and. ghpd(indg) .ne. 0 .and.
     &      rpmd(indg) .gt. 0
      IF(TIME.GT.0.) GOTO 1600
      IF(INDI.EQ.0) GOTO 1550
      IF(SUMHP.LT.0..AND.POPEN(INDI).GE.1.) GOTO 1550
      IF(SUMHP.GT.0..AND.POPEN(INDI).LE.0.) GOTO 1550
      GOTO 1700
 1550 IF(NLOOP(IND).GT.1) GOTO 1100
      PTURB       = 1.
      DUMMY       = SSERCH(40+IND,7,3,IMAX,PTURB)
      NLOOP(IND)  = 2
      SPEED(IND)  = .FALSE.
      IF(INDI.EQ.0) RETURN
      GOTO 1100
 1600 IF(RAMPS) DOTN(IND)=DERIV(IND+300,RPMS(IND))
C     IF(TIME.GT.0.) SUMHP=SUMHP-SSINER*RPMS(IND)*DOTN(IND)/SPCON
      SUMHP       = SUMHP-SSINER*RPMS(IND)*DOTN(IND)/SPCON
 1700 IF(NLOOP(IND).GT.0) GOTO 1100
      PTURB       = DMAX1(.03*POPEN(INDI),.005d0)
      DUMMY       = SSERCH(40+IND,7,3,IMAX,PTURB)
      NLOOP(IND)  = 1
      SPEED(IND)  = .FALSE.
      RETURN
 1100 LEH         = (SUMHP/.5)
      IF(NLOOP(IND).GT.1) GOTO 1800
      SPEED(IND)  = SERCH(40+IND,LEH,POPEN(INDI),SUMHP)
      POPEN(INDI) = DMAX1(0d0,DMIN1(POPEN(INDI),1d0))
      GOTO 1900
 1800 if (speed(ind)) goto 1900
      SPEED(IND)  = SERCH(40+IND,-LEH,RPMS(IND),SUMHP)
      if (rpms(ind) .lt. 0.1) rpms(ind) = 0.1
      DO 1810 I = 1,NPART
      IF(ISHAFT(I).EQ.IND) RPM(I) = RPMS(IND)
 1810 CONTINUE
 1900 IF(SPEED(IND)) NLOOP(IND) = 0
      RETURN
      END
