C MEMBER NAME  PFAMC
      SUBROUTINE PFAMC(DAT,T,NT,XT,NXT,YT,NYT,ZT,NZT,NYD)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PLOT A FAMC FAMILY OF CURVES
C
      REAL*8 DAT(1)
      INTEGER NT,NXT,NYT,NZT,NYD
CCC      LOGICAL*1 T(NT),XT(NXT),YT(NYT),ZT(NZT)
	  CHARACTER*(*) T,XT,YT,ZT
C
      REAL*8 X,Z,XS(4),ZS(4),XP(32),ZP(32)
      INTEGER NY,IY,NX,IX,ID
C
      NY = DAT(1)
      ID = 3
      DO 30 IY = 1,NY
        NX = DAT(ID)
        DO 20 IX = 1,NX
          X = DAT(ID+IX)
          Z = DAT(ID+IX+NX)
          IF(IX.EQ.1 .AND. IY.EQ.1) GO TO 10
            XS(1) = AMIN1(XS(1),X)
            XS(2) = AMAX1(XS(2),X)
            ZS(1) = AMIN1(ZS(1),Z)
            ZS(2) = AMAX1(ZS(2),Z)
          GO TO 20
   10       XS(1) = X
            XS(2) = X
            ZS(1) = Z
            ZS(2) = Z
   20   CONTINUE
   30 ID = ID+2+2*NX
      CALL SCALE(XS,10.,2,1)
      CALL SCALE(ZS,7.5,2,1)
      CALL STACK(11.,8.5,.5,.5)
      CALL AXIS(0.,0.,XT,-NXT,10.,0.,XS(3),XS(4))
      CALL AXIS(0.,0.,ZT,NZT,7.5,90.,ZS(3),ZS(4))
      CALL SYMBOL(0.,7.85,.105,T,0.,NT)
      CALL SYMBOL(0.,7.695,.105,YT,0.,NYT)
      CALL SYMBOL(0.,7.545,.105,'SYMBOL',0.,6)
      ID = 3
      DO 120 IY = 1,NY
        CALL NUMBER(.1+.75*FLOAT(IY),7.695,.105,DAT(ID-1),0.,NYD)
        CALL SYMBOL(.15+.75*FLOAT(IY),7.6,.105,IY-1,0.,-1)
        NX = DAT(ID)
        DO 110 IX = 1,NX
          XP(IX) = DAT(ID+IX)
          ZP(IX) = DAT(ID+IX+NX)
  110   CONTINUE
        XP(NX+1) = XS(3)
        XP(NX+2) = XS(4)
        ZP(NX+1) = ZS(3)
        ZP(NX+2) = ZS(4)
        CALL LINE(XP,ZP,NX,1,1,IY-1)
  120 ID = ID+2+2*NX
      CALL GRID(0.,0.,.5,.5,20,15)
      RETURN
      END
