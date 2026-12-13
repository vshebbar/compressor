C MEMBER NAME  AUTOS
      SUBROUTINE AUTOS(NVAR, VINC, FIV, VIN, INDV, NP, NPLOT)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     AUTOMATIC SYSTEM INCREMENTING PROGRAM
C
#include "ELEIIHCO"
      common/autovars/NTIME, NT
      NTIME      = IDINT((FIV-VIN)/VINC + .01 + 1.)
      CALL DATEA(CURDAT)
      CALL TIMEA(CURTIM)
            LNCNT = 100
      DO 800 NT = 1, NTIME
      CALL VAR(NVAR, VINC, FIV, VIN, NT, INDV)
      IF(NVAR.EQ.1.AND.TIME .GT.0.) CALL TIMVAR
	  if (interesting) then
         call datap
         if (nplot .gt. 0) call datapl
      endif
      CALL CONFIG
      if (interesting .or. mod(nt-1, np) .eq. 0 .or. NT .eq. NTIME) then
		 interesting = .false.
         call datap
         if (nplot.gt.0) call datapl
      end if
  800 CONTINUE
      call flush(iout)
      RETURN
      END
