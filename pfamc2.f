C MEMBER NAME  PFAMC2
      SUBROUTINE PFAMC2(DAT,T,NT,XT,NXT,YT,NYT,ZT,NZT,WT,NWT,NYD,
     &   xcal, ycal, zcal, wcal, pcal, nogrid)
C
C     PLOT A FAMC2 FAMILY OF CURVES
C
      REAL*8 DAT(1)
      INTEGER NT,NXT,NYT,NZT,NWT,NYD
CCC      LOGICAL*1 T(NT),XT(NXT),YT(NYT),ZT(NZT),WT(NWT)
      CHARACTER*(*) T(1),XT(1),YT(1),ZT(1),WT(1)
C
      REAL X,Z,W,XS(4),ZS(4),WS(4),XP(64),ZP(64),WP(64)
      INTEGER NY,IY,NX,IX,ID
      integer pcal
C
      NY = DAT(1)
      ID = 3
      xs(1) = xcal
      xs(2) = xcal
      zs(1) = zcal
      zs(2) = zcal
      ws(1) = wcal
      ws(2) = wcal
      DO 30 IY = 1,NY
        NX = DAT(ID)
        DO 20 IX = 1,NX
          X = DAT(ID+IX)
          Z = DAT(ID+IX+NX)
          W = DAT(ID+IX+2*NX)
*         IF(IX.EQ.1 .AND. IY.EQ.1) GO TO 10
            XS(1) = AMIN1(XS(1),X)
            XS(2) = AMAX1(XS(2),X)
            ZS(1) = AMIN1(ZS(1),Z)
            ZS(2) = AMAX1(ZS(2),Z)
            WS(1) = AMIN1(WS(1),W)
            WS(2) = AMAX1(WS(2),W)
*         GO TO 20
*  10       XS(1) = X
*           XS(2) = X
*           ZS(1) = Z
*           ZS(2) = Z
*           WS(1) = W
*           WS(2) = W
   20   CONTINUE
   30 ID = ID+2+3*NX
      CALL SCALE(XS,7.5,2,1)
      CALL SCALE(ZS,5.,2,1)
      CALL SCALE(WS,5.,2,1)
      CALL STACK(8.5,11.,.5,.5)
      CALL AXIS(0.,0.,XT,-NXT,7.,0.,XS(3),XS(4))
      CALL AXIS(0.,0.,ZT,NZT,4.,90.,ZS(3),ZS(4))
      CALL AXIS(0.,5.,WT,NWT,4.,90.,WS(3),WS(4))
      CALL SYMBOL(0.,10.35,.105,T,0.,NT)
      CALL SYMBOL(0.,10.195,.105,YT,0.,NYT)
      CALL SYMBOL(0.,10.045,.105,'SYMBOL',0.,6)
      ID = 3
      DO 120 IY = 1,NY
        Y = DAT(ID-1)
        CALL NUMBER(.1+.75*FLOAT(IY),10.195,.105,Y,0.,NYD)
        CALL SYMBOL(.15+.75*FLOAT(IY),10.1,.105,IY-1,0.,-1)
        NX = DAT(ID)
        DO 110 IX = 1,NX
          XP(IX) = DAT(ID+IX)
          ZP(IX) = DAT(ID+IX+NX)
          WP(IX) = DAT(ID+IX+2*NX)
  110   CONTINUE
        XP(NX+1) = XS(3)
        XP(NX+2) = XS(4)
        ZP(NX+1) = ZS(3)
        ZP(NX+2) = ZS(4)
        WP(NX+1) = WS(3)-5.*WS(4)
        WP(NX+2) = WS(4)
        CALL LINE(XP,ZP,NX,1,1,IY-1)
        CALL LINE(XP,WP,NX,1,1,IY-1)
  120 ID = ID+2+3*NX
      if (nogrid .eq. 0.) CALL GRID(0.,0.,.5,.5,15,20)
      if (pcal .ne. 0.) then
         px = (xcal - xs(3)) / xs(4)
         py = (zcal - zs(3)) / zs(4)
         call calpt(px, py, 0.25, ycal, .105, nyd)
         py = (wcal - ws(3)) / ws(4) + 5.
         call calpt(px, py, 0.25, ycal, .105, nyd)
      end if
      call plot(7.5, 10., 3)
      call plot(7.5, 10., 2)
      RETURN
      END
      subroutine calpt(px, py, size, ycal, ht, nyd)
      real px, py, size, ycal, ht
      integer nyd
      call plot(px-size, py, 3)
      call plot(px+size, py, 2)
      call plot(px, py-size, 2)
      call plot(px, py+size, 2)
      call plot(px, py-size, 2)
      call plot(px-size, py, 2)
      call plot(px, py+size, 2)
      call plot(px+size, py, 2)
      call number(px+size+0.5*ht, py-0.5*ht, ht, ycal, 0., nyd)
      return
      end
