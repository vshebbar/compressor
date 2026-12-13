# 1 "tmix.F"
      real*8 function tmix(p1, t1, f1, p2, t2, f2, p3, t3, f3, pf)
      real*8 p1, t1, f1, p2, t2, f2, p3, t3, f3, pf
# 1 "/home/svsrc/gaspro/eleifkbk" 1 
      COMMON/BKSUB/P,T,H,S,V,XM,CPR,WTV,HI,SI,ZM,GM,WTM,VIS,SONVEL,TCEXP
     *,THERMO,PRANO,CV,GAMMA,CPI
      REALP,T,H,S,V,XM,CPR,WTV,HI,SI,ZM,GM,WTM,VIS,SONVEL,TCEXP,THERMO,P
     *RANO,CV,GAMMA,CPI
# 4 "tmix.F" 2 
      if (f1 + f2 + f3 .eq. 0.) then
         tmix = t1
      else
         if (f1 .ne. 0) then
            p = p1
            t = t1
            call ptrg
            h1 = h
         else
            h1 = 0.
         endif
         if (f2 .ne. 0) then
            p = p2
            t = t2
            call ptrg
            h2 = h
         else
            h2 = 0
         endif
         if (f3 .ne. 0) then
            p = p3
            t = t3
            call ptrg
            h3 = h
         else
            h3 = 0
         end if
         h = (f1 * h1 + f2 * h2 + f3 * h3) / (f1 + f2 + f3) 
         p = pf
         call phrg
         tmix = t
      end if
      return
      end
