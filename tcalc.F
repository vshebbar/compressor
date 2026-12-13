# 1 "tcalc.F"
      real*8 function tcalc(px, hx)
      real*8 px, hx
# 1 "/home/svsrc/gaspro/eleifkbk" 1 
      COMMON/BKSUB/P,T,H,S,V,XM,CPR,WTV,HI,SI,ZM,GM,WTM,VIS,SONVEL,TCEXP
     *,THERMO,PRANO,CV,GAMMA,CPI
      REALP,T,H,S,V,XM,CPR,WTV,HI,SI,ZM,GM,WTM,VIS,SONVEL,TCEXP,THERMO,P
     *RANO,CV,GAMMA,CPI
# 4 "tcalc.F" 2 
      p = px
      h = hx
      call phrg
      tcalc = t
      return
      end
