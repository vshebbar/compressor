C MEMBER NAME  ZCALC
      FUNCTION ZCALC(PR,TR)
      IMPLICIT REAL*8 (A-H,O-Z)
      CBRT(X)  =X*(X*X)**(-.3333333)
      TRX      =DMAX1(TR, 1D-10)
      C        =.0867*PR/TRX
      D        =.4278*PR/(TRX*TRX*DSQRT(TRX))
      P        =-1.
      Q        =-C*C-C+D
      R        =-D*C
      A        =(3.*Q-P*P)/3.
      B        =(2.*P*P*P-9.*P*Q+27.*R)/27.
      S1       =B*B/4.+A*A*A/27.
      IF(S1.LE.0.) GO TO 20
      S        =DSQRT(S1)
      AA       =-B/2.+S
      if (aa .ne. 0.) then
         AA       =CBRT(AA)
      end if
      BB       =-B/2.-S
      if (bb .ne. 0.) then
         BB       =CBRT(BB)
      end if
      Z        =AA+BB-P/3.
      GO TO 30
   20 S        =DSQRT(-S1)
      RAD      =DSQRT(-A/3.)
      ANG      =DATAN2(S,-B/2.)/3.
      Z1       =RAD*DCOS(ANG)
      Z        =2.*Z1-P/3.
      Z1       =-Z1-P/3.
      Z2       =RAD*DSIN(ANG)*1.732051
      IF(Z2.LT.0.) Z2 =-Z2
      IF(Z1+Z2.GT.Z) Z = Z1+Z2
   30 CONTINUE
      ZCALC    = Z
      RETURN
      END
