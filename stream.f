C MEMBER NAME  STREAM
      SUBROUTINE STREAM(INDI,INDC)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     SIDE STREAM REFERENCE POINT
C
#include "/home/edscan/src/ELEIIHCO"
      COMMON /IOUT/ IOUT
      LOGICAL DUMMY,SSERCH,SERCH,FCFL
      ind = iabs(indi)
      IF(.NOT.DESGN(IND)) GO TO 100
      XK(IND)   = DK(IND)
      RD(IND)   = 1545./WGD(IND)
      WG(IND)   = WGD(IND)
      R(IND)    = RD(IND)
      PRD(IND)  = PDD(IND)/PID(IND)
      RP        = PID(IND) / PC(IND)
      if (dh(ind) .ge. 0.) then
         TID(IND)  = TSAT(RP,CT(IND),ACF) + dh(ind)
      end if
      RT        = TID(IND) / CT(IND)
      ZID(IND)  = ZCALC(RP,RT)
      ZDD(IND)  = ZCALC(RP*PRD(IND),RT)
      CALL PVALV(IND,INDC,FID(IND),TID(IND),PID(IND))
      CALL DVALV(IND,INDC,FID(IND),TID(IND),PID(IND))
      DESGN(IND)= .FALSE.
  100 CONTINUE
      CPG(IND)  = R(IND)*XK(IND)/(BT*(XK(IND)-1.))
      PDREQ     = PD(IND)
      if (time .eq. 0.) PI(IND)   = PDREQ + DELP(IND)
      IF(TRACER(NSYS)) WRITE (IOUT, 1000) PDREQ, FI(IND)
 1000 FORMAT(T7,'PSV=',F9.4,T30,'FSL=',F8.2)
      IF(FI(IND).LE..1.and. time.eq.0.) PI(IND) = PDREQ
      PTURB     = .005*PI(IND)
      DUMMY     = SSERCH(89,7,3,IMAX,PTURB)
  200 RP        = PI(IND) / PC(IND)
      if (fi(ind) .lt. 0.) then
         ti(ind) = td(ind)
      else if (dh(ind) .ge. 0) then
         TI(IND)   = TSAT(RP,CT(IND),ACF) + dh(ind)
      else
         ti(ind) = -dh(ind)
      end if
      RT        = TI(IND) / CT(IND)
      ZI(IND)   = ZCALC(RP,RT)
      VI(IND)   =(ZI(IND)*R(IND)*TI(IND))/(PI(IND)*SQF)
      QI(IND)   = FI(IND) * VI(IND)
      if (time .gt. 0.) then ! fixed pressure in transient
         pr(ind)    = pd(ind)/pi(ind)
         if (indi .gt. 0 .and. pr(ind) .gt. 1) pr(ind) = 1.
         if (pr(ind) .gt. 1.) then
            prs     = pr(ind)
            pr(ind) = 1. / prs
            if(pr(ind).le.0.000001) pr(ind)=.000001
            call dvalv(ind, indc, fi(ind), td(ind), pd(ind))
            ti(ind) = td(ind)
            fi(ind) = -fi(ind)
            pr(ind) = prs
         else
            if(pr(ind).le.0.000001) pr(ind)=.000001
            call dvalv(ind, indc, fi(ind), ti(ind), pi(ind))
         end if
         goto 300
      endif
      if (fi(ind) .eq. 0.) goto 300
      if (fi(ind) .ge. 0.) then
         CALL PVALV(IND,INDC,FI(IND),TI(IND),PI(IND))
         IF (TRACER(NSYS)) WRITE (IOUT, 1100) PI(IND), TI(IND), PD(IND)
 1100    FORMAT(T7,'PSL=',F9.4,T30,'TSL=',F8.2,T53,'PCAL=',F9.4)
         LEH       = ((PD(IND)-PDREQ)/TOL)
         FCFL      = SERCH(89,LEH,PI(IND),PD(IND)-PDREQ)
         IF(.NOT. FCFL) GO TO 200
      else
         pi(ind) = pdreq
         call pvalv(ind,ndc,-fi(ind),ti(ind),pi(ind))
         pi(ind) = pd(ind)
         pd(ind) = pdreq
         rp = pd(ind) / pc(ind)
      end if
  300 FD(IND)   = FI(IND)
      if (fi(ind) .ge. 0.) TD(IND)   = TI(IND)
      ZD(IND)   = ZCALC(RP*PR(IND),RT)
      VD(IND)   =(ZD(IND)*R(IND)*TD(IND))/(PD(IND)*SQF)
      QD(IND)   = FD(IND) * VD(IND)
      DELP(IND) = PI(IND) - PD(IND)
      RETURN
      END
