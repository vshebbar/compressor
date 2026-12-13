C MEMBER NAME  COMMAP
      SUBROUTINE COMMAP(MAPNO,DAT,qdes,rpmdes,hddes,wkdes)
      IMPLICIT REAL*8 (A-H,O-Z)
      REAL*8 DAT(1020),QDES,RPMDES,HDDES,EFDES,RPMOR,QOL
      INTEGER MAPNO,NY,I,IY,NX,IX
      REAL*8 QOLOQ
      LOGICAL WKINP
	  common /iout/iout
#if defined(sun) || defined(linux)
      IF(MAPNO.GT.0) READ(10,REC=MAPNO)
#else
      IF(MAPNO.GT.0) READ(10'MAPNO)
#endif
     .   QDES,RPMDES,HDDES,EFDES,DAT
      IF(MAPNO.LE.0) READ(5,*) QDES,RPMDES,HDDES,EFDES,DAT
      WKINP = EFDES .GT. HDDES
      IF (WKINP) THEN
         WKDES = EFDES
         EFDES = HDDES / WKDES
      ELSE
         WKDES = HDDES / EFDES
      END IF
      NY = DAT(1)
      I = 3
      rpmorp = 0.
      DO 20 IY = 1,NY
        RPMOR = DAT(I-1)/RPMDES
        if (iy .gt. 1 .and. rpmor .le. rpmorp) then
          write (iout, 100) iy, rpmor, rpmorp
          stop
        end if
        DAT(I-1) = RPMOR
        NX = DAT(I)
        QOL = QDES*QOLOQ(RPMOR)
        DO 10 IX = 1,NX
          IF (WKINP) THEN
             WK = DAT(I+IX+2*NX)
          ELSE IF (DAT(I+IX+2*NX) .GT. 0.) THEN
             WK = DAT(I+IX+NX) / DAT(I+IX+2*NX)
          END IF
          DAT(I+IX) = DAT(I+IX)/QOL
          DAT(I+IX+NX) = DAT(I+IX+NX)/(HDDES*RPMOR**2)
          DAT(I+IX+2*NX) = WK / (WKDES*RPMOR**2)
          if (ix .gt. 1 .and. dat(i+ix) .le. dat(i+ix-1)) then
            write (iout, 110) ix, iy, dat(i+ix) * qol, dat(i+ix-1) * qol
			call dumpmap(dat, i+ix, qol, hddes, rpmdes)
            stop
          end if
   10   CONTINUE
   20 I = I+2+3*NX
      RETURN
  100 format(' Speed ', i2, ' of ', f10.2, ' is less than previous spe',
     &       'ed of ', f10.2, '.'
     +       ' Run aborted: speed lines must be in increasing order.')
  110 format(' Flow ', i2, ' in speed line ', i2, ' of ', f10.2, ' is ',
     &       'less than previous flow of ', f10.2, '.'/
     +       ' Run aborted: flows must be in increasing order for each',
     &       ' speed line.')
      END
	  subroutine dumpmap(dat, limit, qol, hddes, rpmdes)
	  real*8 dat(limit)
      IMPLICIT REAL*8 (A-H,O-Z)
	  common /iout/iout
	  i = 1
	  write (iout, 1) dat(1)
5	  write (iout, 2) dat(i+1) * rpmdes
	  rpmor = dat(i+1)
	  write (iout, 3) dat(i+2)
	  nx = dat(i+2)
	  write (iout, 4) (dat(i+2+j), j=1,nx)
	  write (iout, 4) (dat(i+2+nx+j), j=1,nx)
	  write (iout, 4) (dat(i+2+nx+nx+j), j=1,nx)
	  i = i + 2 + 3 * nx
	  if (i .lt. limit) go to 5
	  return
1	  format(f5.0, ' Speeds')
2	  format(g14.7, ' RPM')
3	  format(f5.0, ' Points')
4	  format(5g14.7/(14x,4g14.7))
	  end
