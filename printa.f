C MEMBER NAME  PRINTA
      SUBROUTINE PRINTA(NVAR,VINC,FIV,VIN,INDV,NP,NPLOT)
      IMPLICIT REAL*8 (A-H,O-Z)
C
C     PRINTING OF AUTOMATIC INCREMENTING
C
#include "ELEIIHCO"
      COMMON /IOUT/ IOUT
      CHARACTER*4 IPARM(  46)
      DATA    IPARM      /'    ','TIME','    ',' RPM','    ','  PI',
     A      '    ','  TI','    ','  WG','    ','  XK','    ','  PP',
     B      '    ','GHPD','    ',' SVA','    ','  PD','    ',' PEX',
     C      '    ',' FEX','    ','  FC','    ',' TCI','    ','   A',
     D      '    ','  CV','   P','OPEN','    ',' CPC','    ','PFLO',
     E      '    ','CLIM','    ',' TOR','    ',' TDD','    ','DLPD'/
      WRITE(IOUT,1000)
 1000 FORMAT('1',T25,'****  ELLIOTT DYNAMIC SIMULATION COMPUTER',
     2               ' ANALYSIS CASE INPUT  ****'//1X)
      WRITE(IOUT,2000)
 2000 FORMAT(' ',T25,'----------------------- RUN MODE INPUT CARD',
     2               ' -----------------------'/1X)
      WRITE(IOUT,3000) IPARM(NVAR*2-1),IPARM(NVAR*2),NVAR
 3000 FORMAT(' ',T25,'INCREMENTED VARIABLE IS',T49,A4,A4,T60,'FOR NVAR',
     2               ' = ',I2)
      WRITE(IOUT,3001)
 3001 FORMAT(' ',T49,'--------',T71,'--'/1X)
      WRITE(IOUT,4000) VINC
 4000 FORMAT(' ',T25,'VARIABLE INCREMENT IS =',T49,F8.2)
      WRITE(IOUT,4001)
 4001 FORMAT(' ',T49,'--------'/1X)
      WRITE(IOUT,5000) FIV
 5000 FORMAT(' ',T25,'FINAL VALUE IS        =',T49,F8.2)
      WRITE(IOUT,5001)
 5001 FORMAT(' ',T49,'--------'/1X)
      WRITE(IOUT,6000) VIN
 6000 FORMAT(' ',T25,'INITIAL VALUE IS      =',T49,F8.2)
      WRITE(IOUT,6001)
 6001 FORMAT(' ',T49,'--------'/1X)
      WRITE(IOUT,7000) INDV
 7000 FORMAT(' ',T25,'VARIABLE INDEX NO. IS =',T55,I2)
      WRITE(IOUT,7001)
 7001 FORMAT(' ',T55,'--'/1X)
      WRITE(IOUT,8000) NP
 8000 FORMAT(' ',T25,'PRINT OPTION IS       =',T51,I6)
      WRITE(IOUT,8001)
 8001 FORMAT(' ',T55,'--'/1X)
      WRITE(IOUT,9000) NPLOT
 9000 FORMAT(' ',T25,'PLOT OPTION IS        =',T55,I2)
      WRITE(IOUT,9001)
 9001 FORMAT(' ',T55,'--'/1X)
      WRITE(IOUT,9002)
 9002 FORMAT(' ',T25,67('-')/1X)
      RETURN
      END
