C MEMBER NAME  DELZRT
      SUBROUTINE DELZRT(IND)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C       CHANGING MAP OUTPUT WITH CHANGING SUCTION CONDITIONS
C
#include "ELEIIHCO"
      IF(R(IND).NE.RD(IND)) GO TO 100
      IF(XK(IND).EQ.DK(IND)) RETURN
  100 IF(HD(IND).GT.1.) GO TO 200
*     HD(IND) = 0.
      RETURN
  200 XPZ      = XK(IND)*EF(IND)/(XK(IND)-1.)
      XPD      = DK(IND)*EF(IND)/(DK(IND)-1.)
      EXPX = XPZ+1./XPZ
      EXPXD = XPD+1./XPD
C     HZRT     = HD(IND)/(ZI(IND)*R(IND)*TI(IND)*XPZ)+1.
C     HZRTD    = HD(IND)/(ZI(IND)*RD(IND)*TI(IND)*XPD)+1.
C     DHDD     = HD(IND)*(-1.+SQRT((XPZ/XPD)
C    2                *(HZRT**EXPX-1.)/(HZRTD**EXPXD-1.)))
      HZRT     = HD(IND)/(ZI(IND)*R(IND)*TI(IND)*XPZ)
      HZRTX    = (HZRT +1.)**EXPX -1.
      IF (HZRTX .EQ. 0.) HZRTX = HZRT * EXPX
      HZRTD    = HD(IND)/(ZI(IND)*RD(IND)*TI(IND)*XPD)
      HZRTDX   = (HZRTD+1.)**EXPXD-1.
      IF (HZRTDX .EQ. 0.) HZRTDX = HZRTD * EXPXD
      DHDD     = HD(IND)*(-1.+SQRT((XPZ/XPD)*HZRTX/HZRTDX))
      if (dhdd .ne. 0.) then
         EF(IND)  =(EF(IND)/HD(IND))*DHDD + EF(IND)
         HD(IND)  = DHDD                 + HD(IND)
      end if
      RETURN
      END
