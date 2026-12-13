C PROGRAM ELEIHL24 VERSION 012 AS OF 08/13/80
C
C     PLOTTING PROGRAM FOR ELEIHL
C
c format of a plot request: abccddeeffgghhiijjkk... where
c     a - line type (1 - line only, 2 - line with some symbols, 3 - line with all symbols, 4 - dashed line with end symbols,
c         5 - dashed line with all symbols, 6 - smooth curve with end symbols, 7 smooth curve with all symbols)
c     b - axis location (0 - normal, 1 - Y on right, 2 - X on right, 3 - X on left)
c     cc - type code (MM or CC) for X axis variable
c     dd - component/valve/controller number for X axis variable
c     ee - paramater code for X axis variable
c     ff - type code for first Y axis variable
c     gg - component/valve/controller number for first Y axis variable
c     hh - parameter code for first Y axis variable
c     ii,jj,kk - same for second Y axis variable
c     ...
c
c plot request trailer
c     0x - suppress grid if x is nonzero
CPR    SUBROUTINE MAIN /* PR1ME */
CPR   COMMON /BIGCOM/ UPT, IPT, IPNT, PLOTRQ, SAVE /* PR1ME */
#define MAXPLOT 24576
#define GRID 1
#define CURVE 3
      INTEGER*4 TC(5),PC(50)
      integer*4 mm, tb
      INTEGER*2 NTC,NPC,NUC,UPT(50,5),NPT(5),IPT(50,5),NET(5)
      REAL*8 UC(15)
      REAL*8 TITLE(10), TIM, DAT
      INTEGER*2 IPNT(50,100,5),PLOTRQ(3,14,12)
      REAL SAVE(MAXPLOT,25),MINMAX(2,25)
      INTEGER*2 TCTIME, PCTIME
      INTEGER*4 BUFF(41)
      INTEGER*4 CBUFF(41)
      EQUIVALENCE (BUFF,CBUFF)
#define MAXCODE 128
      character command*80, code*6(MAXCODE), text*72(MAXCODE), xcode*6
      integer age(MAXCODE)
      integer icsv(14)
      character*6 ccsv(14)
      character*72 lcsv(14)
      REAL DATA(50)
      INTEGER*2 UAX(4),APP(2,8)
      REAL MMAX(4,4)
      REAL BUF(200),ID(12)
      REAL LAX(4)             ,OAX(2,4)               ,AAX(4)
      INTEGER NAX(4)
      logical anynan, forget, dogrid
      data mm/'MM'/, tb/'T '/
      DATA             APP     /1,2, 1,4, 3,2, 3,4, 2,1, 4,1, 2,3, 4,3/
      DATA LAX   /9.,6.,9.,6./,OAX     /5*0.,6.,9.,0./,AAX   /0.,
     1 90.,0.,90./
      DATA    NAX   /-8,8,8,-8/
      data code / MAXCODE * ' ' /
CPR   CALL ATTDEV(7, 8, 3, 263) /* PR1ME */
      IOUT = 6
      IOUT = 3 /* TEK */
      OPEN (5, FILE='PLOT', STATUS='OLD', FORM='FORMATTED') /* TEK */
      OPEN (IOUT, FILE='PLOT.list', STATUS='UNKNOWN', FORM='FORMATTED') /* TEK */
      OPEN (7, FILE='PLDATA', STATUS='OLD', FORM='UNFORMATTED') /* TEK */
      OPEN (8, FILE='PLOT.plot', STATUS='UNKNOWN', FORM='FORMATTED') /* TEK */
      open (9, file='PLOT.csv', STATUS='UNKNOWN', FORM='FORMATTED')
C
C     READ PLOT FILE PARAMETERS  (1ST TWO RECORDS)
      READ(7,END=1130) NTC,NPC,NUC,(TC(I),I=1,NTC),(PC(I),I=1,NPC),
     1 (UC(I),I=1,NUC),((UPT(I,J),I=1,NPC),J=1,NTC),(NPT(I),I=1,NTC),
     2 ((IPT(I,J),I=1,NPC),J=1,NTC), TIM, DAT
      READ(7) (NET(I),I=1,NTC)
C
C     DETERMINE LOCATION OF TIME (TO SEPARATE MULTIPLE RUNS)
      DO 1 TCTIME = 1,NTC
      IF (TC(TCTIME) .EQ. mm) GOTO 2
   1  CONTINUE
      GOTO 4
   2  DO 3 PCTIME = 1,NPC
      IF (PC(PCTIME) .NE. tb) GOTO 3
      IF(UPT(PCTIME,TCTIME).EQ.0) GOTO 4
      IF(IPT(PCTIME,TCTIME)) 5,4,5
   3  CONTINUE
   4  TCTIME = 0
      PCTIME = 0
   5  CONTINUE
      WRITE (IOUT, 6)
   6  FORMAT('1')
C
C     INITIALIZE PLOTTING ROUTINES
      CALL PLOTS(BUF,200,8)
      CALL PLEDGE(12.,1.)
      CALL PLOTID(1.,ID)
  200 CONTINUE
C
C     INITIALIZE IPNT ARRAY
      DO 210 I=1,NTC
      J2=NET(I)
      IF(J2.LE.0) GO TO 210
      DO 205 J=1,J2
      DO 205 K=1,NPC
  205 IPNT(K,J,I)=0
  210 CONTINUE
C
C     READ & LIST TITLE CARD
      READ(5,215,END=1120) TITLE
215   FORMAT(10A8)
      WRITE(IOUT,220) TITLE
220   FORMAT('0',10A8)
C
C     INITIALIZE NSAVE,NPLOTR
      NSAVE=0
      NPLOTR=0
C
C     SAVE TIME FOR MULTIPLE RUN TEST
      IF (TCTIME .EQ. 0) GOTO 300
      IF (PCTIME .EQ. 0) GOTO 300
      NSAVE = 1
      IPNT(PCTIME,1,TCTIME) = NSAVE
C
C     READ & LIST PLOT REQUEST CARD
  300 CONTINUE
      read(5, '(a)', end=1120) command
      write (iout, '(1x, a)') command
      if (command(1:1) .eq. 'L') then
         jc = 0
         do ic = 1,MAXCODE
            if (code(ic) .eq. command(3:8)) then
* entry already in table: replace or delete it
               if (command(9:80) .eq. ' ') then
                  jc = ic
                  code(ic) = '??????'
               else
                  text(ic) = command(9:80)
                  age(ic) = 0 ! brand new
               end if
               goto 300 ! entry deleted or replaced: get next line
            else if (code(ic) .eq. '??????') then
* note deleted entry
               jc = ic
            else if (code(ic) .eq. ' ') then
* reached free entry
               if (jc .eq. 0) jc = ic
               if (command(9:80) .ne. ' ') then
                  code(jc) = command(3:8)
                  text(jc) = command(9:80)
                  age(jc) = 0 ! brand new
               end if
               goto 300 ! new entry added: get next line
            end if
         end do
* if we get here, the table is full
         if (jc .ne. 0) then
            write (iout, '(a, a, 1x, a)')
     &         ' Too many labels: purging LRU ', code(jc), text(jc)
            code(jc) = command(3:8)
            text(jc) = command(9:80)
            age(jc) = 0 ! brand new
            goto 300
         end if
* table is really full: replace oldest entry
         jc=1
         do ic = 2,MAXCODE
            if (age(ic) .gt. age(jc)) jc = ic
         end do
         code(jc) = command(3:8)
         text(jc) = command(9:80)
         age(jc) = 0 ! brand new
         goto 300
      end if
      read(command,305) buff
*      READ(5,305,END=1120) BUFF
  305 FORMAT(2I1,13(A2,I2,A2))
*      WRITE(IOUT,310) BUFF
*  310 FORMAT(1X,2I1,13(A2,I2,A2))
C     TEST FOR END OF REQUESTS: ZERO CARD
      IF(BUFF(1).EQ.0) GO TO 500
C     COLLECT VARIABLE INFORMATION: TYPE,NO.,PARM.
      DO 415 I=1,13
      IF(BUFF(3*I+1).EQ.0) GO TO 420
C     LOOK UP TYPE CODE
      DO 315 J=1,NTC
      IF(CBUFF(3*I).EQ.TC(J)) GO TO 400
  315 CONTINUE
      GO TO 420
C     LOOK UP PARAMETER CODE
  400 DO 405 K=1,NPC
      IF(CBUFF(3*I+2).EQ.PC(K)) GO TO 410
  405 CONTINUE
      GO TO 420
C     SAVE VARIABLE INFORMATION
* j - type code index, k - parameter code index
  410 IF(UPT(K,J).EQ.0 .OR. IPT(K,J).EQ.0) GO TO 420
      PLOTRQ(1,I+1,NPLOTR+1)=J ! type index
      PLOTRQ(2,I+1,NPLOTR+1)=BUFF(3*I+1) ! comp/valv/cont index
      PLOTRQ(3,I+1,NPLOTR+1)=K ! parameter index
C     MARK IT TO BE SAVED
      L=BUFF(3*I+1)
      IF(IPNT(K,L,J).NE.0) GO TO 415
      NSAVE=NSAVE+1
      IPNT(K,L,J)=NSAVE
  415 CONTINUE
      I=14
  420 PLOTRQ(1,1,NPLOTR+1)=BUFF(1)
      PLOTRQ(2,1,NPLOTR+1)=BUFF(2)
      PLOTRQ(3,1,NPLOTR+1)=I-2 ! number of curves in this set
      IF(I.GT.2) NPLOTR=NPLOTR+1
      GO TO 300
C     READ & SAVE DATA FOR PLOT
  500 continue
*     suppresss grid if terminator is 0x with x != 0
      dogrid = buff(2) .eq. 0
      do ic = 1,MAXCODE
         age(ic) = age(ic) + 1
      end do
      IF(NPLOTR.EQ.0) GO TO 200
      REWIND 7
      READ(7)
      READ(7)
      NPOINT=0
  505 IF (NPOINT .GE. MAXPLOT-3) GO TO 600
      forget = .false.
      DO 515 I=1,NTC
      J2=NET(I)
      K2=NPT(I)
      IF(J2.LE.0) GO TO 515
      DO 510 J=1,J2
      READ(7,END=600,ERR=600) (DATA(K),K=1,K2)
#ifndef linux
      if (anynan(data,k2)) forget = .true.
#endif
* store values needed for this plot
      DO 510 L=1,NPC
      M1=IPT(L,I)
      M2=UPT(L,I)
      M3=IPNT(L,J,I)
      IF(M1.EQ.0 .OR. M2.EQ.0 .OR. M3.EQ.0) GO TO 510
      SAVE(NPOINT+1,M3)=DATA(M1)
  510 CONTINUE
  515 CONTINUE
      if (.not. forget) NPOINT=NPOINT+1
      GO TO 505
  600 IPOINT = 1
      IF (TCTIME .EQ. 0) GOTO 602
      IF (PCTIME .EQ. 0) GOTO 602
      IPOINT = NPOINT
  601 IF (IPOINT .LE. 1) GOTO 602
      IF (SAVE(IPOINT-1,1) .GT. SAVE(IPOINT,1)) GOTO 602
      IPOINT = IPOINT - 1
      GOTO 601
  602 CONTINUE
C     GET MINIMUM & MAXIMUM VALUES OF DATA SAVED
      DO 610 I=1,NSAVE
      SMIN=SAVE(IPOINT,I)
      SMAX=SAVE(IPOINT,I)
      DO 605 J=IPOINT,NPOINT
      IF(SAVE(J,I).LT.SMIN) SMIN=SAVE(J,I)
      IF(SAVE(J,I).GT.SMAX) SMAX=SAVE(J,I)
  605 CONTINUE
      MINMAX(1,I)=SMIN
  610 MINMAX(2,I)=SMAX
C     FIND MIN/MAX VALUES FOR EACH AXIS & DETERMINE THE CORRECT UNITS
  700 UAX(1)=0
      UAX(2)=0
      UAX(3)=0
      UAX(4)=0
      DO 810 I=1,NPLOTR
      J2=PLOTRQ(3,1,I)+1
      K=PLOTRQ(2,1,I)
C     APP SELECTS THE AXIS: 1 2 3 4 = B L T R
C     K1=IND VAR AXIS, K2=DEP VAR AXIS
      K1=APP(1,K+1)
      K2=APP(2,K+1)
      K=K1
      DO 810 J=1,J2
      L1=PLOTRQ(1,J+1,I)
      L2=PLOTRQ(2,J+1,I)
      L3=PLOTRQ(3,J+1,I)
      L=IPNT(L3,L2,L1)
      IF(UAX(K).NE.0) GO TO 805
C     FIRST TIME FOR THIS AXIS
      UAX(K)=UPT(L3,L1)
      MMAX(1,K)=MINMAX(1,L)
      MMAX(2,K)=MINMAX(2,L)
      GO TO 810
C     AGAIN FOR THIS AXIS
  805 IF(MMAX(1,K).GT.MINMAX(1,L)) MMAX(1,K)=MINMAX(1,L)
      IF(MMAX(2,K).LT.MINMAX(2,L)) MMAX(2,K)=MINMAX(2,L)
  810 K=K2
*     CALL STACK(11.,8.5,1.,1.)
      call stack(10.5, 7.8, 0.75, 0.75)
      call newpen(CURVE)
      CALL SYMBOL(6.,-.45,.126,'Run at ',0.,7)
      CALL SYMBOL(999.,999.,.126,TIM,0.,8)
      CALL SYMBOL(999.,999.,.126,' on ',0.,4)
      CALL SYMBOL(999.,999.,.126,DAT,0.,8)
C     SCALE & DRAW AXIS AS REQUIRED
      DO 905 I=1,4
      J=UAX(I)
      IF(J.LE.0) GO TO 905
C SET MINIMUM AXIS INCREMENT TO .1% OF MIDPOINT VALUE ON AXIS
      RANGE = 0.00005 * ABS(MMAX(1,I) + MMAX(2,I)) * (LAX(I) - 0.99)
      if (range .lt. 0.001) range = 0.001
      IF(MMAX(2,I)-MMAX(1,I).GT.RANGE) GOTO 9051
      MMAX(1,I) = 0.5 * (MMAX(1,I) + MMAX(2,I) - RANGE)
      MMAX(2,I) = MMAX(1,I) + RANGE
*9051 CALL SKALE(MMAX(1,I),LAX(I),2,1)
 9051 call skale(mmax(1,i),lax(i)+0.04,2,1)
      if (mmax(1,i) .lt. 0. .and. mmax(2,i) .gt. 0.) then
         d2 = 0.5 * mmax(4,i)
         nneg = -mmax(3,i) / d2 + 0.5
         if (abs(nneg * d2 + mmax(3,i)) .gt. 0.0001 * d2) then
            print *, i, (mmax(ii,i), ii = 1,4)
            npos = 2 * lax(i) - nneg
            dneg = mmax(1,i) + nneg * d2
            dpos = npos * d2 - mmax(2,i)
            print *, nneg, npos, dneg, dpos
            if (dneg .lt. 0 .and. dpos .gt. 0.) then
               dpos = dpos - d2
               if (dpos .ge. 2. * dneg) nneg = nneg + 1
            end if
            mmax(3,i) = -d2 * nneg
            print *, (mmax(ii,i), ii = 1,4)
         end if
      end if
      call newpen(GRID)
      CALL AKIS(OAX(1,I),OAX(2,I),UC(J),NAX(I),LAX(I),AAX(I),MMAX(3,I),
     1 MMAX(4,I))
  905 CONTINUE
      if (dogrid) call grid(0., 0., 0.5, 0.5, 18, 12)
      call newpen(CURVE)
C     PLOT TITLE
*     CALL SYMBOL(.05,7.32,.126,TITLE,0.,80)
      call symbol(.05,6.82,.126,title,0.,80)
      ISYMB=0
      ybase = 6.82
      DO 1115 I=1,NPLOTR
      ybase = ybase - .19
      J2=PLOTRQ(3,1,I)+1
      K=PLOTRQ(2,1,I)
      K1=APP(1,K+1)
      K2=APP(2,K+1)
      M=PLOTRQ(1,1,I)
C     PLOT REQUEST DIGITS
*     YBASE=7.32-.19*FLOAT(I)
*     ybase=6.82-.19*float(i)
*     CALL NUMBER(.05,YBASE,.105,FLOAT(M),0.,-1)
*     CALL NUMBER(999.,999.,.105,FLOAT(K),0.,-1)
      x = -.71 + .76 * i
      call newpen(GRID)
      call symbol(x, -.35, .070, '(', 0., 1)
      call number(999.,999.,.07,float(m),0.,-1)
      call number(999.,999.,.07,float(k),0.,-1)
      L1=PLOTRQ(1,2,I)
      L2=PLOTRQ(2,2,I)
      L3=PLOTRQ(3,2,I)
      write (xcode, '(a2, i2, a2)') tc(L1), L2, pc(L3)
      if (xcode(3:3) .eq. ' ') xcode(3:3) = '0'
      call symbol(999., 999., .070, xcode, 0., 6)
      call symbol(999., 999., .070, ')', 0., 1)
      call newpen(CURVE)
      ccsv(1) = xcode
      lcsv(1) = ''
      K=K1
      L=IPNT(L3,L2,L1)
      icsv(1) = l
      SAVE(NPOINT+1,L)=MMAX(3,K)
      SAVE(NPOINT+2,L)=MMAX(4,K)
      NPLOT = NPOINT - IPOINT + 1
      IF(K.EQ.1 .OR. K.EQ.3) IX=L
      IF(K.EQ.2 .OR. K.EQ.4) IY=L
      K=K2
      xbase = -.48 + .76
      DO 1110 J=2,J2
      L1=PLOTRQ(1,J+1,I)
      L2=PLOTRQ(2,J+1,I)
      L3=PLOTRQ(3,J+1,I)
C     PLOT REQUEST TABLE
*     XBASE=-.48+.76*FLOAT(J)
      write (xcode, '(a2, i2, a2)') tc(L1), L2, pc(L3)
      if (xcode(3:3) .eq. ' ') xcode(3:3) = '0'
      ccsv(j) = xcode
      lcsv(j) = ''
      do ic = 1,MAXCODE
         if (xcode .eq. code(ic)) then
            age(ic) = 0 ! it's been used
            n = lnblnk(text(ic))
            if (xbase + .69 + .105 * n .gt. 9.0) then
               xbase = -.48 + .76
               ybase = ybase - .19
            end if
            if (j .ne. 1)
     &         call symbol(xbase-.06, ybase+.0505, .07, isymb, 0., -1)
            call symbol(xbase, ybase, .105, text(ic), 0., n)
            lcsv(j) = text(ic) ! save Y value label for CSV file
            call newpen(GRID)
            call symbol(999., ybase+.008, .070, '(', 0., 1)
            call symbol(999., ybase+.008, .070, xcode, 0., 6)
            call symbol(999., ybase+.008, .070, ')', 0., 1)
            call newpen(CURVE)
            xbase = xbase + .72 + .105 * n
            goto 999
         end if
      end do
      IF(J.NE.1) CALL SYMBOL(XBASE-.06,YBASE+.0505,.07,ISYMB,0.,-1)
*     CALL SYMBOL(XBASE,YBASE,.105,TC(L1),0.,2)
*     CALL NUMBER(999.,999.,.105,FLOAT(L2),0.,-1)
*     CALL SYMBOL(999.,999.,.105,PC(L3),0.,2)
      call symbol(xbase, ybase, .105, xcode, 0., 6)
      xbase = xbase + .76
  999 continue
      L=IPNT(L3,L2,L1)
      icsv(j) = l
      SAVE(NPOINT+1,L)=MMAX(3,K)
      SAVE(NPOINT+2,L)=MMAX(4,K)
      NPLOT = NPOINT - IPOINT + 1
      IF(K.EQ.1 .OR. K.EQ.3) IX=L
      IF(K.EQ.2 .OR. K.EQ.4) IY=L
      IF(J.LE.1) GO TO 1110
C     DRAW LINES W/SYMBOLS AS REQUIRED
      GO TO (1010,1020,1030,1040,1050,1060,1070),M
 1010 CALL LINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1,-1,ISYMB)
      GO TO 1100
*1020 CALL LINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1,NPLOT-1,ISYMB)
 1020 CONTINUE
      IF (J2 .GT. 2) THEN
*        INTRVL = MAX0(1,(NPLOT-1)/9)
         if (nplot .lt. 14) then
            intrvl = 1
         else
            nb = nplot
            if (nplot .le. 30) then
               intrvl = 3
               nx = 0
            else
               do ni = 7,13
                  intrvl = (nplot - 1) / ni
                  if (mod(nplot - 1, intrvl) .le. nb) then
                     ib = intrvl
                     nb = mod(nplot - 1, intrvl)
                  end if
               end do
               intrvl = ib
               nx = ni / 3
            end if
            if (mod(nplot - 1, intrvl) .gt. nx .and.
     &              save(npoint+2,ix) .ne. 0 .and.
     &              save(npoint+2,iy) .ne. 0.) then
               xe = (save(npoint,ix) - save(npoint+1,ix)) /
     &            save(npoint+2,ix)
               ye = (save(npoint,iy) - save(npoint+1,iy)) /
     &            save(npoint+2,iy)
               call symbol(xe, ye, .08, isymb, 0., -1)
            end if
         end if
      ELSE
          INTRVL = NPLOT-1
      END IF
      CALL LINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1,INTRVL,ISYMB)
      GO TO 1100
 1030 CALL LINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1,1,ISYMB)
      GO TO 1100
 1040 CALL DASHLN(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1)
      CALL LINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1,1-NPLOT,ISYMB)
      GO TO 1100
 1050 CALL DASHLN(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1)
      CALL LINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),NPLOT,1,-1,ISYMB)
      GO TO 1100
 1060 CALL FLINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),-NPLOT,1,NPLOT-1,ISYMB)
      GO TO 1100
 1070 CALL FLINE(SAVE(IPOINT,IX),SAVE(IPOINT,IY),-NPLOT,1,1,ISYMB)
 1100 CONTINUE
      ISYMB=ISYMB+1
 1110 K=K2
 9000 format(14(a,','))
 9001 format(14(g14.7,','))
 9002 format(10a8)
      write (9, 9002) title
      write (9, 9000) (ccsv(j), j=1,j2)
      write (9, 9000) (lcsv(j), j=1,j2)
      do k = 1,nplot
         kk = ipoint + k - 1
         write (9, 9001) (save(kk,icsv(j)), j=1,j2)
      end do
 1115 continue
      NPOINT = IPOINT - 1
      IF (NPOINT .GT. 0) GOTO 600
      GO TO 200
 1120 CALL ESTACK
      CALL PLOT(0.,0.,999)
 1130 STOP
      END

#ifndef linux
      logical function anynan(larray,npts)
      integer npts, pattern
      logical larray(npts), lpattern
      equivalence (pattern, lpattern)
      data pattern/x'7f800000'/

      anynan = .false.
      do i = 1,npts
         if ((larray(i) .and. lpattern) .eq. lpattern) then
            larray(i) = .false.
            anynan = .true.
         end if
      end do
      return
      end
#endif
