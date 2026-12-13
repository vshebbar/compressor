# 1 "tsat.F"
C MEMBER NAME  TSAT
      FUNCTION TSAT(PR,CT,ACF)
      IMPLICIT REAL*8 (A-H,O-Z)
C SATURATION TEMPERATURE AS A FUNCTION OF REDUCED PRESSURE,
C      CRITICAL TEMPERATURE, AND ACENTRIC FACTOR
      if (PR .lt. 1) then
         X    = 5.37 * (1. + ACF)
         TR   = X / (X - DLOG(PR))
      else
         tr   = 1.
      end if
      TSAT = TR * CT
      RETURN
      END
