C MEMBER NAME  DATAPL
      SUBROUTINE DATAPL
      IMPLICIT REAL*8 (A-H,O-Z)
#include "ELEIIHCO"
      INTEGER*2 NTC   ,NPC    ,NUC
      INTEGER*2 NET(2),NPT(2)
      CHARACTER*4 TC(2),PX(40)
      CHARACTER*8 UC(12)
      INTEGER*2 UPT(40,2)
      INTEGER*2 IPT(40,2)
            REAL*4 PARTD(27), CONTD(13)
      integer getuid
      LOGICAL BEFORE
      DATA      NTC/2/,NPC/40/,NUC/12/
      DATA      TC   /'MM','CC'/,       NPT   /27,13/
      DATA      PX    /'PI','TI','VI','ZI','QI','FI',
     2                 'PD','TD','VD','ZD','QD','FD',
     3                 'DP','SM','HP','TQ','EF','HD','SP',
     4                 'PR','TR','VR','RI','RQ','T ','RF','SQ',
     5                 'CS','IS','SV','ER','PB','RT','DT',
     6                 'CK','CP','UP','CO','VO','CL'/
      DATA   UC    /'PSIA    ','DEGREE-R','CU-FT/#M','UNITLESS',
     2              'CFM     ','#/Min   ','Seconds ','Horspowr',
     3              'FT-#F   ','FT-#/#  ','RPM     ','PSID    '/
      DATA      UPT      /1,2,3,4,5,6,1,2,3,4,5,6,12,4,8,9,4,10,11,
     2     4,4,4,6,6,7,6,5,0,0,0,0,0,0,0,0,0,0,0,0,0,
     3                  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
     4     0,0,0,0,0,0,0,4,4,4,4,4,7,7,4,4,4,4,4,4/
      DATA      IPT      /1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,
     2     18,19,20,21,22,23,24,25,26,27,0,0,0,0,0,0,0,0,0,0,0,0,0,
     3                  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
     4     0,0,0,0,0,0,0,0,0,1,2,3,4,5,6,7,8,9,10,11,12,13/
      DATA    BEFORE/.FALSE./
      IF(BEFORE) GOTO 10
      BEFORE = .TRUE.
      NET(1)     = NPART
      NET(2)     = NCONT
      WRITE(7) NTC,NPC,NUC,TC,PX,UC,UPT,NPT,IPT,CURTIM,CURDAT
CPR   CALL WRBIN(7, NET, 2) /* PR1ME */
CIS   WRITE(7) NET
      WRITE(7) NET /* TEK */
   10 CONTINUE
      DO 20 I = 1,NPART
      PARTD(01) = PI(I)
      PARTD(02) = TI(I)
      PARTD(03) = VI(I)
      PARTD(04) = ZI(I)
      PARTD(05) = QI(I)
      PARTD(06) = FI(I)
      PARTD(07) = PD(I)
      PARTD(08) = TD(I)
      PARTD(09) = VD(I)
      PARTD(10) = ZD(I)
      PARTD(11) = QD(I)
      PARTD(12) = FD(I)
      PARTD(13) = DELP(I)
      PARTD(14) = SMG(I)
      if (partd(14) .gt. 2.) partd(14) = 2.
      PARTD(15) = GHP(I)
      PARTD(16) = TOR(I)
*      if (getuid() .eq. 5581 .and. iconfg(i) .eq. 2) then
*         partd(15) = -partd(15)
*         partd(16) = -partd(16)
*      end if
      PARTD(17) = EF(I)
      PARTD(18) = HD(I)
      PARTD(19) = RPM(I)
      PARTD(20) = PR(I)
      PARTD(21) = TR(I)
      PARTD(22) = VR(I)
      PARTD(23) = FOLI(I)
      PARTD(24) = FOLD(I)
      PARTD(25) = TIME
      PARTD(26) = FI2(I)
      PARTD(27) = QSSG(I)
      call fixup(partd, 27)
CPR20 CALL WRBIN(7, PARTD, 54) /* PR1ME */
CIS20 WRITE(7) PARTD
   20 WRITE(7) PARTD /* TEK */
      IF (NCONT .LE. 0) GO TO 40
      DO 30 J = 1, NCONT
      CONTD(01) = SETP(J)
      CONTD(02) = PIDI(J)
      CONTD(03) = SENS(J)
      CONTD(04) = ERR(J)
      CONTD(05) = PROP(J)
      CONTD(06) = REST(J)
      CONTD(07) = DERT(J)
      CONTD(08) = CKPRNT(J)
      CONTD(09) = CPPRNT(J)
      CONTD(10) = UPPRNT(J)
      CONTD(11) = PIDO(J)
      CONTD(12) = POPEN(J)
      CONTD(13) = CLIM(J)
      call fixup(contd, 13)
CPR30 CALL WRBIN(7, CONTD, 26) /* PR1ME */
CIS30 WRITE(7) CONTD
   30 WRITE(7) CONTD /* TEK */
   40 CONTINUE
      ENDFILE 7 /* TEK */
      call flush(7)
      RETURN
      END
      subroutine fixup(ibuf, len)
      integer*4 len
      integer*4 ibuf(len)
      do i = 1,len
         if (and(ibuf(i), x'7f800000') .eq. x'7f800000') then
            call dump
            call abort
            ibuf(i) = 0 ! replace Inf or NaN with 0 to keep plots from running wild
         end if
      end do
      return
      end
      subroutine dump
      IMPLICIT REAL*8 (A-H,O-Z)
#include "ELEIIHCO"
      print *, 'WGI(100)', WGI
      print *, 'WG(100)', WG
      print *, 'R(100)', R
      print *, 'XK(100)', XK
      print *, 'PI(100)', PI
      print *, 'TI(100)', TI
      print *, 'VI(100)', VI
      print *, 'ZI(100)', ZI
      print *, 'FI(100)', FI
      print *, 'QI(100)', QI
      print *, 'FIT(20,100)', FIT
      print *, 'FI2(20)', FI2
      print *, 'FGES(10)', FGES
      print *, 'FOLI(100)', FOLI
      print *, 'FOLD(100)', FOLD
      print *, 'PR(100)', PR
      print *, 'TR(100)', TR
      print *, 'VR(100)', VR
      print *, 'PD(100)', PD
      print *, 'TD(100)', TD
      print *, 'VD(100)', VD
      print *, 'ZD(100)', ZD
      print *, 'FD(100)', FD
      print *, 'QD(100)', QD
      print *, 'FDT(20,100)', FDT
      print *, 'HD(100)', HD
      print *, 'EF(100)', EF
      print *, 'WK(100)', WK
      print *, 'RPM(100)', RPM
      print *, 'GHP(100)', GHP
      print *, 'QOL(100)', QOL
      print *, 'TOR(100)', TOR
      print *, 'EFSG(100)', EFSG
      print *, 'HDSG(100)', HDSG
      print *, 'QSSG(100)', QSSG
      print *, 'QSST(100)', QSST
      print *, 'SMG(100)', SMG
      print *, 'XNDOT', XNDOT
      print *, 'SVA(100)', SVA
      print *, 'WKSG(100)', WKSG
      print *, 'SR(100)', SR
      print *, 'DH(100)', DH
      print *, 'FEX(100)', FEX
      print *, 'PEX(100)', PEX
      print *, 'VPFLO(100,10)', VPFLO
      print *, 'PST(100)', PST
      print *, 'VCUTI(100,10)', VCUTI
      print *, 'VCUTO(100,10)', VCUTO
      print *, 'POPEN(100)', POPEN
      print *, 'SETP(100)', SETP
      print *, 'DELP(100)', DELP
      print *, 'TAUF(100)', TAUF
      print *, 'VPI(20)', VPI
      print *, 'VPD(20)', VPD
      print *, 'VTI(20)', VTI
      print *, 'VTD(20)', VTD
      print *, 'VQI(20)', VQI
      print *, 'VQD(20)', VQD
      return
      end
