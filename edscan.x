1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0001
 R*8    Module:  ACOMPR
 Variable Use Codes: e - in Equivalence Statement.                      Variable Type Codes:
                     d - Initialized in Data or Type Statement.                               Type:  Logical  Integer  Real  Complex
                     i - Input in Read Statement.                                    Standard Length:  L*4     I*4     R*4     C*8
                     o - Output in Write, Print, or Punch Statement.                 Optional Length:  L*1     I*2     R*8     C*16
                     xx (x - External, xs -External Subroutine, xf - External Function,
                         s - Current Subroutine, f - Current Function, sf - Statement Function).
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   ASURGE    
                                      78c 
0                xs  R*8   AXMAP     
                                      76c 
0                    I     IND       
                                       3s    76a    77     77a    78     78a 
0DESIGN              I     MAP       (100)
                                      36s    77     78  
0                xs  R*8   SVAMAP    
                                      77c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0002
 R*4    Module:  ASCBTM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*4   ASCBTM    (DUMMY) 
                                      82     84m 
0                xf  R*4   ETIME     
                                      84  
0                    R*4   TARRAY    (2)
                                      83s    84a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0003
 R*8    Module:  ASURGE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DSQRT     
                                     174    175    177    191  
0DESIGN              R*8   FID       (100)
                                      97s   124s   175  
0                    R*8   FSG       
                                     191m   192  
0                    I     I         
                                      94s   178m   179    181m   182    182    182    182    182    182  
0                    I     IND       
                                      89s   174    174    174    175    175    175    175    175    177    177    177    185  
                                     188    190    191    191    191    192    192  
0                    I     J         
                                      94s   184m   185    187m   188    188    188    188    188    188  
0          d         I     NPASS     
                                     172d   173    176m 
0PARAMS              R*8   PI        (100)
                                      97s   138s   191  
0DESIGN              R*8   PID       (100)
                                      97s   124s   175  
0                    R*8   QNSG      
                                     190m   191  
0          d         R*8   QOQ       (7)
                                     165s   169d   182    182    182  
0                    R*8   QSURG     
                                     182m   190  
0PARAMS              R*8   R         (100)
                                      97s   138s   191  
0DESIGN              R*8   RD        (100)
                                      97s   124s   175  
0          d         R*8   ROR       (7)
                                     164s   168d   179    182    182    182  
0PARAMS              R*8   RPM       (100)
                                      97s   138s   177  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0004
 R*8    Module:  ASURGE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   RPMC      
                                     177m   179    182  
0                    R*8   RPMCD     (100)
                                      95s   174m   177  
0DESIGN              R*8   RPMD      (100)
                                      97s   124s   174  
0          d         R*8   SQQ       (8)
                                     167s   171d   188    188    188  
0          d         R*8   SQV       (8)
                                     166s   170d   185    188    188    188  
0PARAMS              R*8   SVA       (100)
                                      97s   138s   185    188  
0                    R*8   SVASG     
                                     188m   190  
0PARAMS              R*8   TI        (100)
                                      97s   138s   177a   191  
0DESIGN              R*8   TID       (100)
                                      97s   124s   174a   175  
0PARAMS              R*8   VI        (100)
                                      97s   138s   192  
0                    R*8   WACSD     (100)
                                      95s   175m   190  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0005
 R*8    Module:  ASURGE
0  Label    Line   Line Numbers where Referenced
010        180     178   
020        182     179   
030        186     184   
040        188     185   
0100       176     173   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0006
 R*8    Module:  AUTOS 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   CONFIG    
                                     277c 
0TITLES              R*8   CURDAT    
                                     221s   226s   271a 
0TITLES              R*8   CURTIM    
                                     221s   226s   272a 
0                xs  R*8   DATAP     
                                     279c 
0                xs  R*8   DATAPL    
                                     280c 
0                xs  R*8   DATEA     
                                     271c 
0                    R*8   FIV       
                                     197s   270    275a 
0                xf  I     IDINT     
                                     270  
0                    I     INDV      
                                     197s   275a 
0TITLES              I     LNCNT     
                                     226s   273m 
0                xf  I     MOD       
                                     278  
0                    I     NP        
                                     197s   278a 
0                    I     NPLOT     
                                     197s   280  
0                    I     NT        
                                     274m   275a   278  
0                    I     NTIME     
                                     270m   274  
0                    I     NVAR      
                                     197s   275a   276  
0BLOGIC              R*8   TIME      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0007
 R*8    Module:  AUTOS 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                     203s   228s   276  
0                xs  R*8   TIMEA     
                                     272c 
0                xs  R*8   TIMVAR    
                                     276c 
0                xs  R*8   VAR       
                                     275c 
0                    R*8   VIN       
                                     197s   270    275a 
0                    R*8   VINC      
                                     197s   270    275a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0008
 R*8    Module:  AUTOS 
0  Label    Line   Line Numbers where Referenced
0800       281     274    278   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0009
 R*8    Module:  AVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AREA      
                                     381m   382m   382a   383  
0                    R*8   AREAV     (20)
                                     359s   375m   381  
0                 f  R*8   AVALVE    (IND,PAREA,PUPS,TUPS,FPR,NTO,TAUL,NTU,FLOV) 
                                     286    385m 
0BLOGIC              L     CALCZ     (100)
                                     307s   317s   377  
0                xf  R*8   DMAX1     
                                     384  
0                xf  R*8   DSQRT     
                                     366    375    378    383  
0                    R*8   FLOV      
                                     286s   383m   384m   384a 
0                    R*8   FP        
                                     369m   374m   375  
0                xf  R*8   FPARM     
                                     369  
0                    R*8   FPMAX     (20)
                                     359s   366m   369    374    378m   383  
0                    R*8   FPR       
                                     286s   383    385a 
0                xf  R*8   FPRM2     
                                     385  
0SCALAR              R*8   GC        
                                     292s   311s   366    378  
0                    I     IND       
                                     286s   361    362    363    364    365    365    366    366    366    366    366    366  
                                     368    368    369    369    370    371    373    373    373    373    374    374    375  
                                     375    376    377    377    378    380    381    383  
0          d         I     JJV       (20)
                                     359s   360d   364    376m 
0                    I     LOC1      
                                     361m   369a   385a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0010
 R*8    Module:  AVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     LOC2      
                                     362m   369a   385a 
0                    I     LOC3      
                                     363m   369a   385a 
0                    I     NTO       
                                     286s   366    370    371    372    372    377    378    378    378    378    378    378  
                                     380    380    380    385  
0                    I     NTU       
                                     286s   382  
0                    R*8   PAREA     
                                     286s   381  
0                    R*8   PRC       
                                     368m   369a   374  
0                    R*8   PRFAC     (20)
                                     359s   373m   374    380m 
0                    R*8   PUPS      
                                     286s   375    383  
0PARAMS              R*8   R         (100)
                                     292s   333s   370m   377    378  
0                    R*8   RV        (20)
                                     359s   365m   366    370    377  
0SCALAR              R*8   S         
                                     292s   311s   375    383  
0SCALAR              R*8   SQF       
                                     292s   311s   375    383  
0                    R*8   TAUL      
                                     286s   382a 
0                xf  R*8   TIMCC     
                                     382  
0                    R*8   TUPS      
                                     286s   375a   383a 
0DESIGN              R*8   VFID      (20)
                                     292s   319s   375  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0011
 R*8    Module:  AVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   VK        (20)
                                     292s   319s   366    366    366    366    369a   371    373    373    373  
0DESIGN              R*8   VMW       (20)
                                     292s   319s   365  
0DESIGN              R*8   VPDD      (20)
                                     292s   319s   368  
0DESIGN              R*8   VPID      (20)
                                     292s   319s   368  
0PARAMS              R*8   XK        (100)
                                     292s   333s   371m   378    378    378    378    380    380    380    385a 
0PARAMS              R*8   ZI        (100)
                                     292s   333s   372m   378  
0DESIGN              R*8   ZID       (100)
                                     292s   319s   366    372  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0012
 R*8    Module:  AVALVE
0  Label    Line   Line Numbers where Referenced
0100       376     364   
0200       381     377   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0013
 R*8    Module:  AXCOM 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   ACOMPR    
                                     493c 
0SCALAR              R*8   BH        
                                     402s   421s   478    506    508  
0                xs  R*8   BLOCIN    
                                     484c 
0DESIGN              R*8   BRGL      (100)
                                     402s   429s   507  
0BLOGIC              L     DESGN     (100)
                                     417s   427s   469    479m 
0DESIGN              R*8   DK        (100)
                                     402s   429s   475    475  
0PARAMS              R*8   EF        (100)
                                     402s   443s   494    494m   495    506  
0DESIGN              R*8   EFD       (100)
                                     402s   429s   475    478  
0PARAMS              R*8   FD        (100)
                                     402s   443s   489    492m 
0PARAMS              R*8   FGES      (10)
                                     402s   443s   486m   490  
0PARAMS              R*8   FI        (100)
                                     402s   443s   485    486    489m   490m   491    492    506  
0DESIGN              R*8   FID       (100)
                                     402s   429s   478  
0FSUM$C              R*8   FSUM      (100,2)
                                     402s   465s   486    486  
0                    R*8   GASHP     
                                     506m   507  
0PARAMS              R*8   GHP       (100)
                                     402s   443s   507m   508  
0PARAMS              R*8   HD        (100)
                                     402s   443s   496m   506  
0DESIGN              R*8   HDD       (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0014
 R*8    Module:  AXCOM 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                     402s   429s   477    478  
0SCALAR              I     INCO      (10)
                                     421s   486    489    490    491  
0                    I     IND       
                                     390s   469    473a   474a   474    474    475    475    475    476    476    476    477  
                                     477    477    478    478    478    478    479    484a   486    489    489    489    490  
                                     490    491    491    491    491    492    492    493a   494    494    495    495    495  
                                     496    496    496    496    496    496    498    498    498    499    499    499    500  
                                     500    500    501    501    501    502    502    502    502    502    503    503    503  
                                     504    504    504    505    505    505    506    506    506    507    507    507    507  
                                     508    508    508    509a 
0SCALAR              I     NCO       (10)
                                     421s   485    486    486    486    486    486  
0SCALAR              I     NSYS      
                                     421s   485    486    486    486    486    486    486    486    489    490    490    491  
0PARAMS              R*8   PD        (100)
                                     402s   443s   486    499m   501    502  
0                    R*8   PEXP      
                                     495m   496    496    498  
0                    R*8   PEXPD     
                                     475m   477    477  
0PARAMS              R*8   PI        (100)
                                     402s   443s   486    499    501  
0PARAMS              R*8   PR        (100)
                                     402s   443s   496    498    499  
0DESIGN              R*8   PRD       (100)
                                     402s   429s   477  
0SCALAR              R*8   PY        
                                     402s   421s   508  
0PARAMS              R*8   QI        (100)
                                     402s   443s   491m   504    505  
0PARAMS              R*8   QSSG      (100)
                                     402s   443s   505  
0PARAMS              R*8   R         (100)
                                     402s   443s   496    502  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0015
 R*8    Module:  AXCOM 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   RD        (100)
                                     402s   429s   476  
0PARAMS              R*8   RPM       (100)
                                     402s   443s   507    508  
0DESIGN              R*8   RPMD      (100)
                                     402s   429s   507  
0                xs  R*8   SCFAC     
                                     474c 
0                xs  R*8   SETIN     
                                     473c 
0DESIGN              R*8   SFP       (100)
                                     402s   429s   477m   496  
0DESIGN              R*8   SFT       (100)
                                     402s   429s   498  
0SCALAR              R*8   SQF       
                                     402s   421s   502  
0                xs  R*8   TAUCAL    
                                     509c 
0PARAMS              R*8   TD        (100)
                                     402s   443s   500m   502  
0PARAMS              R*8   TI        (100)
                                     402s   443s   496    500  
0DESIGN              R*8   TID       (100)
                                     402s   429s   474a   476  
0BLOGIC              R*8   TIME      
                                     402s   427s   486  
0PARAMS              R*8   TR        (100)
                                     402s   443s   498m   500  
0PARAMS              R*8   VD        (100)
                                     402s   443s   502m   503  
0PARAMS              R*8   VI        (100)
                                     402s   443s   491    503  
0PARAMS              R*8   VR        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0016
 R*8    Module:  AXCOM 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                     402s   443s   503m   504  
0PARAMS              R*8   XK        (100)
                                     402s   443s   495    495  
0PARAMS              R*8   ZD        (100)
                                     402s   443s   502  
0PARAMS              R*8   ZI        (100)
                                     402s   443s   496  
0DESIGN              R*8   ZID       (100)
                                     402s   429s   474a   476  
0                    R*8   ZRT       
                                     476m   477  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0017
 R*8    Module:  AXCOM 
0  Label    Line   Line Numbers where Referenced
0100       480     469   
0200       489     485   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0018
 R*8    Module:  AXMAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,NDAT     
                                     622d 
0                    R*8   AWACS     (100)
                                     590s   629m   667m   682  
0                xf  R*8   BIVC      
                                     685  
0                    R*8   DPDES     (100)
                                     590s   625m   682    684  
0                xf  R*8   DPFL      
                                     684  
0                    R*8   DPMAP     
                                     682m   683    684  
0                    R*8   DPRD      
                                     684m   685a 
0                xf  R*8   DSQRT     
                                     626    627    634    635    687  
0DESIGN              R*8   EFD       (100)
                                     520s   547s   685  
0          d         R*8   EFDAT     (113)
                                     589s   613d   685a 
0PARAMS              R*8   FI        (100)
                                     520s   561s   635  
0DESIGN              R*8   FID       (100)
                                     520s   547s   627  
0                    I     IDELP     
                                     652m   657    659m   659    667    667  
0                    I     IND       
                                     514s   623    625    625    625    626    626    626    627    627    627    627    627  
                                     628    629    634    634    634    635    635    635    635    642    667    682    682  
                                     683    683    683    684    685    685    685    686    687    687    687    687    687  
0                    I     IRPMC     
                                     645m   646    647    648m   648    650    650    650    653  
0                    I     IWAC      
                                     653m   654    654    655m   655    656    656    660m   660    662    662  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0019
 R*8    Module:  AXMAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     NDAT      
                                     591s   624m   624    628  
0                    I     NDELP     
                                     644m   653    657  
0          d         I     NPASS     (100)
                                     591s   622d   623    628m   685  
0                    I     NRPMC     
                                     643m   644    646    653    655    660    667    667  
0DESIGN              R*8   PDD       (100)
                                     520s   547s   625  
0PARAMS              R*8   PI        (100)
                                     520s   561s   635    687  
0DESIGN              R*8   PID       (100)
                                     520s   547s   625    627    683    683  
0          d         R*8   PRDAT     (199)
                                     588s   593d   643    644    647    650    650    650    654    654    656    656    662  
                                     662    667    667  
0                    R*8   QN        
                                     686m   687  
0                xf  R*8   QOLOQ     
                                     686  
0PARAMS              R*8   R         (100)
                                     520s   561s   635    687  
0DESIGN              R*8   RD        (100)
                                     520s   547s   627  
0PARAMS              R*8   RPM       (100)
                                     520s   561s   634  
0                    R*8   RPMC      
                                     634m   647    650    684a   685a   686a 
0                    R*8   RPMCD     (100)
                                     590s   626m   634  
0DESIGN              R*8   RPMD      (100)
                                     520s   547s   626  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0020
 R*8    Module:  AXMAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   TI        (100)
                                     520s   561s   634a   635    687  
0DESIGN              R*8   TID       (100)
                                     520s   547s   626a   627  
0PARAMS              R*8   VI        (100)
                                     520s   561s   687  
0                    R*8   WAC1      
                                     654m   661m   664    664    666    666  
0                    R*8   WAC2      
                                     656m   658    661    662m   665    665    666  
0                    R*8   WACR      
                                     635m   642  
0                    R*8   WACS      
                                     642m   658    664    664m   665    665m   666    682  
0                    R*8   WACSD     (100)
                                     590s   627m   642    686  
0                    R*8   XRPMC     
                                     650m   654    654    656    656    662    662  
0                    R*8   XWAC      
                                     666m   667    667  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0021
 R*8    Module:  AXMAP 
0  Label    Line   Line Numbers where Referenced
0100       630     623   
0110       646     649   
0120       650     646    647   
0130       657     663   
0140       664     657    658   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0022
 R*8    Module:  BIVC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*8   BIVC      (IND,XDAT,XINP,YINP) 
                                     693    745m 
0                    R*8   DELX      
                                     735m   745  
0                    R*8   DELY      
                                     737m   743    744  
0                    I     I         
                                     725m   726    728m   735    735    735    739    740    741    742    746    750m   751  
                                     753m 
0                    I     IDAT      
                                     721m   722    725    728    730    732    736    738    739    740    741    742    749  
                                     750    757  
0                    I     IND       
                                     693s   723    729    746    747  
0                    I     IX        
                                     749m   750  
0                    I     IY        
                                     755m   756  
0                    I     IYDAT     
                                     722m   731    734    738    755    756  
0                    I     J         
                                     731m   732    734m   736    739    740    741    742    747    756m   757    759m 
0          d         I     JJB       (2,200)
                                     719s   720d   723    729    746m   747m 
0                    I     JN        
                                     723m   724    725  
0                    I     JY        
                                     729m   730    731  
0                    I     MM        
                                     736m   737    737    737  
0                    I     NZ        
                                     738m   739    740    741    742  
0                    I     NZ1       
                                     739m   743    743  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0023
 R*8    Module:  BIVC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     NZ2       
                                     740m   743  
0                    I     NZ3       
                                     741m   744    744  
0                    I     NZ4       
                                     742m   744  
0                    R*8   XDAT      (1)
                                     693s   719s   721    722    724    726    730    732    735    735    735    737    737  
                                     737    743    743    743    744    744    744    751    757  
0                    R*8   XINP      
                                     693s   724    726    735    751  
0                    R*8   YINP      
                                     693s   730    732    737    757  
0                    R*8   ZI1       
                                     743m   745    745  
0                    R*8   ZI2       
                                     744m   745  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0024
 R*8    Module:  BIVC  
0  Label    Line   Line Numbers where Referenced
031        749     724   
032        755     730   
041        727     725   
042        733     731   
051        729     726    751    754   
052        735     732    757    760   
061        752     749   
062        758     755   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0025
 R*8    Module:  BLOCIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     CALCZ     (100)
                                     785s   795s   858  
0DESIGN              R*8   CT        (100)
                                     770s   797s   858  
0BLOGIC              L     EXTRAC    (100)
                                     785s   795s   839    840    841    846  
0PARAMS              R*8   FD        (100)
                                     770s   811s   843m   844  
0PARAMS              R*8   FI        (100)
                                     770s   811s   842m   844m   860  
0PARAMS              R*8   FOLD      (100)
                                     770s   811s   843  
0PARAMS              R*8   FOLI      (100)
                                     770s   811s   842  
0FSUM$C              R*8   FSUM      (100,2)
                                     770s   833s   842    843  
0SCALAR              I     INCO      (10)
                                     789s   846  
0                    I     IND       
                                     764s   837    837    838    839    840    841    842    842    842    843    843    843  
                                     844    844    844    845    846    846    847    847    848    848    849    849    850  
                                     850    851    851    852    852    853    853    854    854    856    856    857    857  
                                     857    857    858    858    858    858    858    858    859    859    859    859    859  
                                     860    860    860  
0SCALAR              I     INTB      (10)
                                     789s   838    844  
0SCALAR              I     NSYS      
                                     789s   838    844    846  
0DESIGN              R*8   PC        (100)
                                     770s   797s   858  
0PARAMS              R*8   PD        (100)
                                     770s   811s   847  
0PARAMS              R*8   PI        (100)
                                     770s   811s   847m   858    859  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0026
 R*8    Module:  BLOCIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   QD        (100)
                                     770s   811s   851  
0PARAMS              R*8   R         (100)
                                     770s   811s   837m   854m   854    857m   859  
0DESIGN              R*8   RD        (100)
                                     770s   797s   837  
0SCALAR              R*8   SQF       
                                     770s   789s   859  
0PARAMS              R*8   TD        (100)
                                     770s   811s   848  
0PARAMS              R*8   TI        (100)
                                     770s   811s   848m   858    859  
0PARAMS              R*8   VD        (100)
                                     770s   811s   850  
0PARAMS              R*8   VI        (100)
                                     770s   811s   850m   859m   860  
0PARAMS              R*8   WG        (100)
                                     770s   811s   853m   853    857    857  
0DESIGN              R*8   WGD       (100)
                                     770s   797s   857  
0PARAMS              R*8   XK        (100)
                                     770s   811s   852m   852  
0                xf  R*8   ZCALC     
                                     858  
0PARAMS              R*8   ZD        (100)
                                     770s   811s   849  
0PARAMS              R*8   ZI        (100)
                                     770s   811s   849m   856m   858m   859  
0DESIGN              R*8   ZID       (100)
                                     770s   797s   856  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0027
 R*8    Module:  BLOCIN
0  Label    Line   Line Numbers where Referenced
0100       842     838   
0200       856     839    840    841    845    846   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0028
 R*8    Module:  BVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AREA      
                                     983m   986  
0                    R*8   AREAV     (20)
                                     961s   978m   983  
0                 f  R*8   BVALVE    (IND,PAREA,PUPS,PDS,TUPS,NTO,TAUL,NTU) 
                                     867    987m 
0                xf  R*8   DMAX1     
                                     987  
0                xf  R*8   DSQRT     
                                     969    978    981    986  
0                    R*8   FLOV      
                                     986m   987a 
0                    R*8   FP        
                                     972m   977m   978    985m   986  
0                xf  R*8   FPARM     
                                     972    985  
0                    R*8   FPMAX     (20)
                                     961s   969m   972    977    981m   985  
0SCALAR              R*8   GC        
                                     894s   913s   969    981  
0                    I     IND       
                                     867s   963    964    965    966    967    967    968    969    969    969    969    969  
                                     969    971    971    972    972    973    974    976    976    976    976    977    977  
                                     978    978    978    979    981    983    985  
0          d         I     JJV       (20)
                                     961s   962d   966    979m 
0                    I     LOC1      
                                     963m   972a   985a 
0                    I     LOC2      
                                     964m   972a   985a 
0                    I     LOC3      
                                     965m   972a   985a 
0                    I     NTO       
                                     867s   973    974    975    975    978    980    981    981    981    981    981    985  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0029
 R*8    Module:  BVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                     986  
0                    R*8   PAREA     
                                     867s   983  
0                    R*8   PDS       
                                     867s   984  
0                    R*8   PRC       
                                     971m   972a   977  
0                    R*8   PRFAC     (20)
                                     961s   976m   977  
0                    R*8   PRV       
                                     984m   985a 
0                    R*8   PUPS      
                                     867s   984    986  
0PARAMS              R*8   R         (100)
                                     894s   935s   973m   981  
0                    R*8   RV        (20)
                                     961s   967m   969    973  
0SCALAR              R*8   S         
                                     894s   913s   978    986  
0SCALAR              R*8   SQF       
                                     894s   913s   978    986  
0                    R*8   TUPS      
                                     867s   968m   978    986  
0DESIGN              R*8   VFID      (20)
                                     894s   921s   978  
0DESIGN              R*8   VK        (20)
                                     894s   921s   969    969    969    969    972a   974    976    976    976  
0DESIGN              R*8   VMW       (20)
                                     894s   921s   967  
0DESIGN              R*8   VPDD      (20)
                                     894s   921s   971  
0DESIGN              R*8   VPID      (20)
                                     894s   921s   971    978  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0030
 R*8    Module:  BVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   VTID      (20)
                                     894s   921s   968  
0BLOGIC              L     WGCHG     (110)
                                     909s   919s   980  
0PARAMS              R*8   XK        (100)
                                     894s   935s   974m   981    981    981    981    985a 
0PARAMS              R*8   ZD        (100)
                                     894s   935s   986  
0DESIGN              R*8   ZID       (100)
                                     894s   921s   975    978  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0031
 R*8    Module:  BVALVE
0  Label    Line   Line Numbers where Referenced
0100       979     966   
0200       983     980   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0032
 R*8    Module:  CENCOM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   BETA      
                                    1090m  1091  
0SCALAR              R*8   BH        
                                     998s  1017s  1071   1105   1107   1109  
0                xs  R*8   BLOCIN    
                                    1075c 
0DESIGN              R*8   BRGL      (100)
                                     998s  1025s  1108  
0BLOGIC              L     CALCZ     (100)
                                    1013s  1023s  1098  
0                xs  R*8   COMPRS    
                                    1086c 
0DESIGN              R*8   CT        (100)
                                     998s  1025s  1098  
0                xs  R*8   DELZRT    
                                    1087c 
0BLOGIC              L     DESGN     (100)
                                    1013s  1023s  1065   1072m 
0PARAMS              R*8   EF        (100)
                                     998s  1039s  1088   1105  
0DESIGN              R*8   EFD       (100)
                                     998s  1025s  1071  
0PARAMS              R*8   EFSG      (100)
                                     998s  1039s  1107  
0PARAMS              R*8   FD        (100)
                                     998s  1039s  1082   1085m 
0PARAMS              R*8   FGES      (10)
                                     998s  1039s  1081m  1083  
0PARAMS              R*8   FI        (100)
                                     998s  1039s  1076   1080   1082m  1083m  1084   1085   1105  
0DESIGN              R*8   FID       (100)
                                     998s  1025s  1071  
0                    R*8   FSG       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0033
 R*8    Module:  CENCOM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1106m  1107  
0FSUM$C              R*8   FSUM      (100,2)
                                     998s  1061s  1080   1081  
0                    R*8   GASHP     
                                    1105m  1107m  1108  
0PARAMS              R*8   GHP       (100)
                                     998s  1039s  1108m  1109  
0PARAMS              R*8   HD        (100)
                                     998s  1039s  1089   1093   1105  
0DESIGN              R*8   HDD       (100)
                                     998s  1025s  1071  
0PARAMS              R*8   HDSG      (100)
                                     998s  1039s  1107  
0                    R*8   HDZR      
                                    1089m  1090  
0SCALAR              I     INCO      (10)
                                    1017s  1081   1082   1083   1084  
0                    I     IND       
                                     992s  1065   1069a  1070a  1070   1070   1071   1071   1071   1071   1071   1072   1075a 
                                    1081   1082   1082   1082   1083   1083   1084   1084   1084   1084   1085   1085   1086a 
                                    1087a  1088   1088   1088   1089   1089   1089   1090   1090   1091   1091   1092   1092  
                                    1093   1093   1094   1094   1094   1095   1095   1095   1096   1096   1096   1097   1097  
                                    1097   1098   1098   1098   1098   1098   1098   1099   1099   1099   1099   1099   1100  
                                    1100   1100   1101   1101   1101   1102   1102   1102   1102   1103   1103   1104   1104  
                                    1105   1105   1105   1105   1106   1106   1106   1107   1107   1107   1107   1108   1108  
                                    1108   1108   1109   1109   1109   1110a 
0SCALAR              I     NCO       (10)
                                    1017s  1076   1080   1080   1081  
0SCALAR              I     NSYS      
                                    1017s  1076   1080   1080   1081   1081   1081   1082   1083   1083   1084  
0DESIGN              R*8   PC        (100)
                                     998s  1025s  1098  
0PARAMS              R*8   PD        (100)
                                     998s  1039s  1095m  1097   1098   1099  
0                    R*8   PEXP      
                                    1088m  1091   1091   1094  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0034
 R*8    Module:  CENCOM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   PI        (100)
                                     998s  1039s  1095   1097  
0PARAMS              R*8   PR        (100)
                                     998s  1039s  1091m  1092   1092m  1093m  1094   1095  
0SCALAR              R*8   PY        
                                     998s  1017s  1109  
0PARAMS              R*8   QI        (100)
                                     998s  1039s  1084m  1101   1102   1102   1103  
0PARAMS              R*8   QSSG      (100)
                                     998s  1039s  1102   1106  
0PARAMS              R*8   R         (100)
                                     998s  1039s  1089   1099  
0PARAMS              R*8   RPM       (100)
                                     998s  1039s  1108   1109  
0DESIGN              R*8   RPMD      (100)
                                     998s  1025s  1108  
0                xs  R*8   SCFAC     
                                    1070c 
0                xs  R*8   SETIN     
                                    1069c 
0DESIGN              R*8   SFP       (100)
                                     998s  1025s  1091  
0DESIGN              R*8   SFT       (100)
                                     998s  1025s  1094  
0PARAMS              R*8   SMG       (100)
                                     998s  1039s  1102m  1103m  1104   1104m  1106   1107  
0SCALAR              R*8   SQF       
                                     998s  1017s  1099  
0                xs  R*8   TAUCAL    
                                    1110c 
0PARAMS              R*8   TD        (100)
                                     998s  1039s  1096m  1098   1099  
0PARAMS              R*8   TI        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0035
 R*8    Module:  CENCOM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                     998s  1039s  1090   1096  
0DESIGN              R*8   TID       (100)
                                     998s  1025s  1070a 
0BLOGIC              R*8   TIME      
                                     998s  1023s  1079  
0PARAMS              R*8   TR        (100)
                                     998s  1039s  1094m  1096  
0PARAMS              R*8   VD        (100)
                                     998s  1039s  1099m  1100  
0PARAMS              R*8   VI        (100)
                                     998s  1039s  1084   1100   1106  
0PARAMS              R*8   VR        (100)
                                     998s  1039s  1100m  1101  
0PARAMS              R*8   XK        (100)
                                     998s  1039s  1088   1088  
0DESIGN              R*8   XSTG      (100)
                                     998s  1025s  1071   1090   1105   1107  
0                xf  R*8   ZCALC     
                                    1098  
0PARAMS              R*8   ZD        (100)
                                     998s  1039s  1098m  1099  
0PARAMS              R*8   ZI        (100)
                                     998s  1039s  1089  
0DESIGN              R*8   ZID       (100)
                                     998s  1025s  1070a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0036
 R*8    Module:  CENCOM
0  Label    Line   Line Numbers where Referenced
0100      1073    1065   
0200      1082    1076   1079   1080   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0037
 R*8    Module:  COMBIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    1194c 
0SCALAR              R*8   BT        
                                    1124s  1143s  1201   1207   1213   1219   1226  
0BLOGIC              L     CALCZ     (100)
                                    1139s  1149s  1229  
0DESIGN              R*8   CPG       (100)
                                    1124s  1151s  1201m  1202   1207m  1208   1213m  1214   1219m  1220   1226m  1227  
0DESIGN              R*8   CT        (100)
                                    1124s  1151s  1229  
0BLOGIC              L     DESGN     (100)
                                    1139s  1149s  1191   1193m 
0                    R*8   FCPT      
                                    1197m  1202m  1208m  1208   1214m  1214   1220m  1220   1227  
0PARAMS              R*8   FD        (100)
                                    1124s  1165s  1202   1203   1204   1208   1209   1210   1214   1215   1216   1220   1221  
                                    1222   1223m 
0PARAMS              R*8   FI        (100)
                                    1124s  1165s  1196m  1204m  1210m  1210   1216m  1216   1222m  1222   1223   1224   1224  
                                    1227   1227   1234  
0                    R*8   FWG       
                                    1198m  1203m  1209m  1209   1215m  1215   1221m  1221   1224  
0                    I     IND       
                                    1115s  1191   1192a  1193   1194a  1195   1195   1196   1204   1210   1210   1216   1216  
                                    1222   1222   1223   1223   1224   1224   1224   1224   1225   1225   1225   1225   1226  
                                    1226   1226   1226   1227   1227   1227   1227   1228   1228   1229   1229   1229   1229  
                                    1229   1229   1231   1231   1232   1232   1232   1232   1232   1233   1233   1234   1234  
                                    1234   1235   1235  
0                    I     IND1      
                                    1115s  1199   1200  
0                    I     IND2      
                                    1115s  1205   1206  
0                    I     IND3      
                                    1115s  1211   1212  
0                    I     IND4      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0038
 R*8    Module:  COMBIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1115s  1217   1218  
0                    I     INDX      
                                    1200m  1201   1201   1201   1201   1202   1202   1202   1203   1203   1204   1206m  1207  
                                    1207   1207   1207   1208   1208   1208   1209   1209   1210   1212m  1213   1213   1213  
                                    1213   1214   1214   1214   1215   1215   1216   1218m  1219   1219   1219   1219   1220  
                                    1220   1220   1221   1221   1222  
0SCALAR              I     NCO       (10)
                                    1143s  1200   1206   1212   1218  
0DESIGN              R*8   PC        (100)
                                    1124s  1151s  1229  
0PARAMS              R*8   PI        (100)
                                    1124s  1165s  1195   1229   1232  
0PARAMS              R*8   QI        (100)
                                    1124s  1165s  1234m  1235  
0PARAMS              R*8   R         (100)
                                    1124s  1165s  1201   1207   1213   1219   1225m  1226   1232  
0                xs  R*8   SETIN     
                                    1192c 
0SCALAR              R*8   SQF       
                                    1124s  1143s  1232  
0PARAMS              R*8   TI        (100)
                                    1124s  1165s  1202   1208   1214   1220   1227m  1228   1229   1232  
0PARAMS              R*8   VI        (100)
                                    1124s  1165s  1232m  1233   1234  
0PARAMS              R*8   WG        (100)
                                    1124s  1165s  1203   1209   1215   1221   1224m  1225   1225  
0BLOGIC              L     WGCHG     (110)
                                    1139s  1149s  1224  
0DESIGN              R*8   WGD       (100)
                                    1124s  1151s  1225  
0PARAMS              R*8   XK        (100)
                                    1124s  1165s  1201   1201   1207   1207   1213   1213   1219   1219   1226   1226  
0                xf  R*8   ZCALC     
                                    1229  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0039
 R*8    Module:  COMBIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   ZI        (100)
                                    1124s  1165s  1229m  1231   1232  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0040
 R*8    Module:  COMBIN
0  Label    Line   Line Numbers where Referenced
0100      1194    1191   
0110      1205    1199   
0120      1211    1205   
0130      1217    1211   
0140      1223    1217   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0041
 R*8    Module:  COMITR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     DESGN     (100)
                                    1265s  1275s  1320  
0                    L     DUMMY     
                                    1317s  1324m 
0BLOGIC              L     EITR      (100)
                                    1265s  1275s  1323m  1327m  1335  
0PARAMS              R*8   FD        (100)
                                    1250s  1291s  1326   1327  
0PARAMS              R*8   FI        (100)
                                    1250s  1291s  1326   1327  
0SCALAR              I     IMAX      
                                    1269s  1324a 
0                    I     IND       
                                    1240s  1320   1321   1321   1326   1326   1327   1327   1327   1328   1328   1329   1329  
                                    1330   1331   1332   1333   1334   1334   1335   1335  
0                    I     IND1      
                                    1240s  1330   1330  
0                    I     IND2      
                                    1240s  1331   1331  
0                    I     IND3      
                                    1240s  1332   1332  
0                    I     IND4      
                                    1240s  1333   1333  
0                    I     INDI      
                                    1240s  1322   1323   1324   1324   1327   1327  
0          d         I     IPASS     (30)
                                    1318s  1319d  1322   1334m  1334   1335m 
0                    R*8   LEH       
                                    1315s  1326m  1327a 
0PARAMS              R*8   PI        (100)
                                    1250s  1291s  1321m  1327a  1328   1328m  1329   1329m  1330   1331   1332   1333  
0DESIGN              R*8   PID       (100)
                                    1250s  1277s  1321   1324  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0042
 R*8    Module:  COMITR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   PMAX      
                                    1240s  1329   1329  
0                    R*8   PMIN      
                                    1240s  1328   1328  
0                xf  L     SERCH     
                                    1317s  1327  
0                xf  L     SSERCH    
                                    1317s  1324  
0SCALAR              R*8   TOL       
                                    1250s  1269s  1326  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0043
 R*8    Module:  COMITR
0  Label    Line   Line Numbers where Referenced
0100      1322    1320   
0200      1326    1322   
0300      1330    1325   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0044
 R*8    Module:  COMMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   APNO      
                                    1347  
0            i       R*8   DAT       (1020)
                                    1340s  1342s  1350i  1351   1354   1355m  1356   1359m  1359   1360m  1360   1361m  1361  
0            i       R*8   EFDES     
                                    1342s  1350i  1361  
0            i       R*8   HDDES     
                                    1342s  1350i  1360  
0                    I     I         
                                    1343s  1352m  1354   1355   1356   1359   1359   1360   1360   1361   1361   1363m  1363  
0                    I     IX        
                                    1343s  1358m  1359   1359   1360   1360   1361   1361  
0                    I     IY        
                                    1343s  1353m 
0                    I     MAPNO     
                                    1340s  1343s  1347   1350  
0                    I     NX        
                                    1343s  1356m  1358   1360   1360   1361   1361   1363  
0                    I     NY        
                                    1343s  1351m  1353  
0            i       R*8   QDES      
                                    1342s  1350i  1357  
0                    R*8   QOL       
                                    1342s  1357m  1359  
0                xf  R*8   QOLOQ     
                                    1344s  1357  
0                sf  R*8   READ      (10,REC=MAPNO)
                                    1347s 
0                    R*8   REC       
                                    1347  
0            i       R*8   RPMDES    
                                    1342s  1350i  1354  
0                    R*8   RPMOR     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0045
 R*8    Module:  COMMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1342s  1354m  1355   1357a  1360  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0046
 R*8    Module:  COMMAP
0  Label    Line   Line Numbers where Referenced
010       1362    1358   
020       1363    1353   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0047
 R*8    Module:  COMPRS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,IDAT     
                                    1441d 
0                xs  R*8   COMMAP    
                                    1445c 
0COMPR$              R*8   DAT       (1020,20)
                                    1438s  1439s  1445a  1452a  1458a 
0                    R*8   DQ        
                                    1448m  1449   1450   1451   1457  
0                xf  R*8   DSQRT     
                                    1448  
0PARAMS              R*8   EF        (100)
                                    1371s  1412s  1455m  1456   1456m 
0DESIGN              R*8   EFD       (100)
                                    1371s  1398s  1455   1461  
0                    R*8   EFOE      
                                    1452a  1455   1458a  1461  
0PARAMS              R*8   EFSG      (100)
                                    1371s  1412s  1461m  1462   1462m 
0                xs  R*8   FAMC2     
                                    1452c  1458c 
0PARAMS              R*8   HD        (100)
                                    1371s  1412s  1453m  1454   1454m 
0DESIGN              R*8   HDD       (100)
                                    1371s  1398s  1453   1459  
0                    R*8   HDOH      
                                    1452a  1453   1458a  1459  
0PARAMS              R*8   HDSG      (100)
                                    1371s  1412s  1459m  1460   1460m 
0                    I     IDAT      (100)
                                    1440s  1442   1444m  1452   1458  
0                    I     IND       
                                    1368s  1440s  1442   1444   1445   1446   1446   1447   1447   1448   1448   1448   1448  
                                    1448   1448   1449   1449   1449   1449   1450   1450   1450   1450   1451   1451   1452a 
                                    1452   1453   1453   1454   1454   1455   1455   1456   1456   1457   1457   1458a  1458  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0048
 R*8    Module:  COMPRS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1459   1459   1460   1460   1461   1461   1462   1462  
0DESIGN              I     MAP       (100)
                                    1398s  1445a 
0          d         I     NDAT      
                                    1440s  1441d  1443m  1443   1444   1445  
0PARAMS              R*8   QI        (100)
                                    1371s  1412s  1451  
0DESIGN              R*8   QID       (100)
                                    1371s  1398s  1447   1449   1450  
0PARAMS              R*8   QOL       (100)
                                    1371s  1412s  1447m  1449   1450   1451   1457  
0                xf  R*8   QOLOQ     
                                    1447  
0                    R*8   QOQ       
                                    1451m  1452a  1457m  1458a 
0DESIGN              R*8   QSGD      (100)
                                    1371s  1398s  1449  
0PARAMS              R*8   QSSG      (100)
                                    1371s  1412s  1449m  1457  
0DESIGN              R*8   QSTD      (100)
                                    1371s  1398s  1450  
0PARAMS              R*8   R         (100)
                                    1371s  1412s  1448  
0DESIGN              R*8   RD        (100)
                                    1371s  1398s  1448  
0PARAMS              R*8   RPM       (100)
                                    1371s  1412s  1446  
0DESIGN              R*8   RPMD      (100)
                                    1371s  1398s  1446  
0                    R*8   RPMOR     
                                    1446m  1447a  1452a  1453   1458a  1459  
0PARAMS              R*8   TI        (100)
                                    1371s  1412s  1448  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0049
 R*8    Module:  COMPRS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   TID       (100)
                                    1371s  1398s  1448  
0PARAMS              R*8   ZI        (100)
                                    1371s  1412s  1448  
0DESIGN              R*8   ZID       (100)
                                    1371s  1398s  1448  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0050
 R*8    Module:  COMPRS
0  Label    Line   Line Numbers where Referenced
010       1446    1442   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0051
 R*4    Module:  CONFIG
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0052
 R*8    Module:  CONVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   A         (100)
                                    1481s  1508s  1588   1589  
0                    R*8   AREA      
                                    1587m  1588   1589  
0SCALAR              R*8   DQIN      
                                    1481s  1500s  1570  
0                xf  R*8   DSQRT     
                                    1587  
0DESIGN              R*8   DTC       (100)
                                    1481s  1508s  1597a  1608a  1619a  1629a 
0                    L     DUMMY     
                                    1479s  1563m 
0BLOGIC              L     EXTRAC    (100)
                                    1496s  1506s  1561  
0PARAMS              R*8   FD        (100)
                                    1481s  1522s  1605m  1606   1607   1626m  1627   1628  
0                    R*8   FERR      
                                    1596m  1597a  1607m  1608a  1618m  1619a  1628m  1629a 
0PARAMS              R*8   FGES      (10)
                                    1481s  1522s  1554   1554m  1555   1575a  1579a  1583a  1589a  1611a  1632a  1646a  1647  
                                    1647m 
0PARAMS              R*8   FI        (100)
                                    1481s  1522s  1587   1605   1607   1626   1628  
0SCALAR              I     IMAX      
                                    1500s  1563a 
0SCALAR              I     INCO      (10)
                                    1500s  1559   1561   1562   1562   1562   1594   1616   1637  
0                    I     IND       
                                    1472s  1550   1551   1552   1554   1554   1555   1558   1559   1561   1562   1562   1562  
                                    1563a  1564   1564   1567   1570   1570   1571   1572   1573   1574   1575   1575a  1575  
                                    1575   1578   1578   1579   1579a  1579   1579   1579   1582   1582   1583   1583a  1583  
                                    1583   1583   1586   1589   1589a  1589   1593   1594   1602   1602a  1611   1611a  1611  
                                    1615   1616   1624   1632   1632a  1632   1636   1637   1643   1646   1646a  1646   1647  
                                    1647   1648   1648  
0SCALAR              I     IOL       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0053
 R*8    Module:  CONVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1500s  1571   1572   1573  
0          d         I     IPASS     (30)
                                    1548s  1549d  1551   1564m  1564   1648m 
0BLOGIC              L     ISTART    (20)
                                    1496s  1506s  1552m  1575m  1579m  1583m  1589m  1602m  1611m  1624m  1632m  1643m  1646m 
                                    1648  
0                    I     J         
                                    1586m  1587   1587   1587   1587   1587   1588   1589   1593m  1597a  1597   1598   1598  
                                    1598   1598   1598   1605   1605   1606   1606   1607   1607   1608a  1608   1609   1609  
                                    1609   1609   1609   1610   1610   1611   1611   1615m  1619a  1619   1620   1620   1620  
                                    1620   1620   1626   1626   1627   1627   1628   1628   1629a  1629   1630   1630   1630  
                                    1630   1630   1631   1631   1632   1632   1636m  1642   1645   1645   1646   1646  
0SCALAR              I     JCON      (10)
                                    1500s  1558   1567  
0                    I     JCONX     
                                    1567m  1568  
0                    I     JLAST     
                                    1601   1601   1602   1602   1642m 
0                    I     K         
                                    1594m  1602   1603   1603   1616m  1637m 
0                    R*8   LEH       
                                    1546s  1574m  1575a  1578m  1579a  1582m  1583a  1588m  1589a  1601m  1602a  1610m  1611a 
                                    1631m  1632a  1645m  1646a 
0SCALAR              I     NIT       (10)
                                    1500s  1570   1570   1571   1572   1573   1574   1575   1578   1578   1579   1579   1582  
                                    1583   1586   1593   1615   1636  
0SCALAR              I     NSYS      
                                    1500s  1550m 
0PARAMS              R*8   PD        (100)
                                    1481s  1522s  1562   1582   1583  
0PARAMS              R*8   PI        (100)
                                    1481s  1522s  1559   1562   1562m  1578   1579   1587   1601   1602a  1602   1603   1603m 
                                    1610   1611   1631   1632   1645   1646  
0SCALAR              R*8   PP        (10)
                                    1481s  1500s  1582   1583  
0PARAMS              R*8   PST       (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0054
 R*8    Module:  CONVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1481s  1522s  1578   1579   1598m  1601   1602   1609m  1610   1611   1620m  1630m  1631  
                                    1632   1645   1646  
0                    R*8   PTURB     
                                    1555m  1556   1556m  1559m  1560   1560m  1563a 
0PARAMS              R*8   QI        (100)
                                    1481s  1522s  1574   1575  
0PARAMS              R*8   QOL       (100)
                                    1481s  1522s  1570   1570   1571  
0                    R*8   QREQ      
                                    1570m  1571m  1572m  1573m  1574   1575  
0PARAMS              R*8   QSSG      (100)
                                    1481s  1522s  1573  
0PARAMS              R*8   QSST      (100)
                                    1481s  1522s  1572  
0PARAMS              R*8   R         (100)
                                    1481s  1522s  1587   1598   1609   1620   1630  
0SCALAR              R*8   S         
                                    1481s  1500s  1607   1628  
0                xf  L     SERCH     
                                    1479s  1575   1579   1583   1589   1602   1611   1632   1646  
0SCALAR              R*8   SQF       
                                    1481s  1500s  1598   1609   1620   1630  
0                xf  L     SSERCH    
                                    1479s  1563  
0SCALAR              R*8   T         
                                    1481s  1500s  1553  
0PARAMS              R*8   TD        (100)
                                    1481s  1522s  1598   1609   1620   1630  
0PARAMS              R*8   TI        (100)
                                    1481s  1522s  1587  
0BLOGIC              R*8   TIME      
                                    1481s  1506s  1553   1557   1595   1617   1638  
0SCALAR              R*8   TOL       
                                    1481s  1500s  1574   1578   1582   1588   1601   1610   1631   1645  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0055
 R*8    Module:  CONVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   TRINT     
                                    1597   1608   1619   1629  
0                    R*8   VMCAL     
                                    1597m  1598   1608m  1609   1619m  1620   1629m  1630  
0DESIGN              R*8   VOL       (100)
                                    1481s  1508s  1598   1609   1620   1630  
0PARAMS              R*8   ZD        (100)
                                    1481s  1522s  1598   1609   1620   1630  
0PARAMS              R*8   ZI        (100)
                                    1481s  1522s  1587  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0056
 R*8    Module:  CONVG 
0  Label    Line   Line Numbers where Referenced
010       1555    1553   
020       1563    1557   1558   1561   
0200      1567    1551   
0210      1570    1568   
0220      1578    1568   
0230      1582    1568   
0240      1586    1568   
0250      1593    1568   
0251      1605    1595   
0260      1615    1568   
0261      1626    1617   
0270      1636    1568   
0271      1645    1638   
0298      1647    1576   1580   1584   1590   1604   1612   1625   1633   1644   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0057
 R*8    Module:  DATAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   ASCBTM    
                                    1745  
0DYN           o     R*8   CKPRNT    (100)
                                    1663s  1717s  1792o 
0DYN           o     R*8   CLIM      (100)
                                    1663s  1717s  1792o 
0          d   o     I*4   CONFNM    (21)
                                    1659s  1733d  1774o  1792o 
0DYN           o     R*8   CPPRNT    (100)
                                    1663s  1717s  1792o 
0          d   o     R*8   CPUCUM    
                                    1732d  1746   1747m  1765o 
0                    R*8   CPUCUR    
                                    1745m  1746   1747  
0              o     R*8   CPUDEL    
                                    1746m  1765o 
0TITLES        o     R*8   CURDAT    
                                    1681s  1686s  1752o 
0TITLES        o     R*8   CURTIM    
                                    1681s  1686s  1752o 
0DYN           o     R*8   DERT      (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   EF        (100)
                                    1663s  1704s  1774o 
0DYN           o     R*8   ERR       (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   FD        (100)
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   FI        (100)
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   FI2       (20)
                                    1663s  1704s  1782o  1782o 
0PARAMS        o     R*8   GHP       (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0058
 R*8    Module:  DATAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   HD        (100)
                                    1663s  1704s  1774o 
0              o     I     I         
                                    1773m  1774   1774o  1774   1774   1774   1774   1774   1774   1774   1774   1774   1774  
                                    1774   1774   1774   1781m  1782o  1782   1782   1782   1782   1782   1782   1782   1782  
0TITLES              I     ICONFG    (100)
                                    1686s  1774  
0TITLES              I     ICONT     (100)
                                    1686s  1792  
0IOUT                I     IOUT      
                                    1730s  1752   1759   1765   1774   1782   1787   1792   1799  
0TITLES        o     I     IPAGE     
                                    1686s  1751m  1751   1752o 
0              o     I     J         
                                    1791m  1792   1792o  1792   1792   1792   1792   1792   1792   1792   1792   1792   1792  
                                    1792   1792   1792  
0TITLES              I     LNCNT     
                                    1686s  1748m  1748   1749m  1749   1750   1756m  1757m  1757  
0TITLES              I     NCONT     
                                    1686s  1749   1749   1757   1757   1786   1791  
0TITLES              I     NPART     
                                    1686s  1748   1756   1773  
0TITLES              I     NVALV     
                                    1686s  1748   1756   1780   1781  
0PARAMS        o     R*8   PD        (100)
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   PI        (100)
                                    1663s  1704s  1774o 
0DYN           o     R*8   PIDI      (100)
                                    1663s  1717s  1792o 
0DYN           o     R*8   PIDO      (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   POPEN     (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0059
 R*8    Module:  DATAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1663s  1704s  1792o 
0DYN           o     R*8   PROP      (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   QD        (100)
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   QI        (100)
                                    1663s  1704s  1774o 
0DYN           o     R*8   REST      (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   RPM       (100)
                                    1663s  1704s  1774o 
0DYN           o     R*8   SENS      (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   SETP      (100)
                                    1663s  1704s  1792o 
0PARAMS        o     R*8   SMG       (100)
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   TD        (100)
                                    1663s  1704s  1774o 
0PARAMS        o     R*8   TI        (100)
                                    1663s  1704s  1774o 
0BLOGIC        o     R*8   TIME      
                                    1663s  1688s  1752o  1759o 
0DYN           o     R*8   UPPRNT    (100)
                                    1663s  1717s  1792o 
0PARAMS        o     R*8   VPD       (20)
                                    1663s  1704s  1782o 
0PARAMS        o     R*8   VPI       (20)
                                    1663s  1704s  1782o 
0PARAMS        o     R*8   VQD       (20)
                                    1663s  1704s  1782o 
0PARAMS        o     R*8   VQI       (20)
                                    1663s  1704s  1782o 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0060
 R*8    Module:  DATAP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS        o     R*8   VTI       (20)
                                    1663s  1704s  1782o  1782o 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0061
 R*8    Module:  DATAP 
0  Label    Line   Line Numbers where Referenced
0100      1759    1750   
0200      1765    1758   
0300      1774    1773   
0400      1792    1791   
0500      1786    1780   
0600      1782    1781   
0700      1798    1786   
05000     1753    1752   
05100     1760    1759   
05200     1766    1765   
05300     1777    1774   
05400     1788    1787   
05500     1795    1792   
05600     1784    1782   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0062
 R*8    Module:  DATAPL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,NPC      
                                    1882d 
0          d         ?     ,NPT      
                                    1883d 
0          d         ?     ,NUC      
                                    1882d 
0                    ?     7         
                                    1961  
0          d         L     BEFORE    
                                    1881s  1901d  1902   1903m 
0DYN                 R*8   CKPRNT    (100)
                                    1807s  1861s  1951  
0DYN                 R*8   CLIM      (100)
                                    1807s  1861s  1956  
0              o     R*4   CONTD     (13)
                                    1880s  1944m  1945m  1946m  1947m  1948m  1949m  1950m  1951m  1952m  1953m  1954m  1955m 
                                    1956m  1959o 
0DYN                 R*8   CPPRNT    (100)
                                    1807s  1861s  1952  
0TITLES        o     R*8   CURDAT    
                                    1825s  1830s  1906o 
0TITLES        o     R*8   CURTIM    
                                    1825s  1830s  1906o 
0PARAMS              R*8   DELP      (100)
                                    1807s  1848s  1924  
0DYN                 R*8   DERT      (100)
                                    1807s  1861s  1950  
0PARAMS              R*8   EF        (100)
                                    1807s  1848s  1928  
0DYN                 R*8   ERR       (100)
                                    1807s  1861s  1947  
0PARAMS              R*8   FD        (100)
                                    1807s  1848s  1923  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0063
 R*8    Module:  DATAPL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   FI        (100)
                                    1807s  1848s  1917  
0PARAMS              R*8   FI2       (20)
                                    1807s  1848s  1937  
0PARAMS              R*8   FOLD      (100)
                                    1807s  1848s  1935  
0PARAMS              R*8   FOLI      (100)
                                    1807s  1848s  1934  
0PARAMS              R*8   GHP       (100)
                                    1807s  1848s  1926  
0PARAMS              R*8   HD        (100)
                                    1807s  1848s  1929  
0                    I     I         
                                    1911m  1912   1913   1914   1915   1916   1917   1918   1919   1920   1921   1922   1923  
                                    1924   1925   1926   1927   1928   1929   1930   1931   1932   1933   1934   1935   1937  
                                    1938  
0          d   o     I*2   IPT       (40,2)
                                    1879s  1897d  1906o 
0                    I     J         
                                    1943m  1944   1945   1946   1947   1948   1949   1950   1951   1952   1953   1954   1955  
                                    1956  
0TITLES              I     NCONT     
                                    1830s  1905   1942   1943  
0              o     I*2   NET       (2)
                                    1875s  1904m  1905m  1909o 
0TITLES              I     NPART     
                                    1830s  1904   1911  
0              o     I*2   NPC       
                                    1874s  1906o 
0              o     I*2   NPT       (2)
                                    1875s  1906o 
0          d   o     I*2   NTC       
                                    1874s  1882d  1906o 
0              o     I*2   NUC       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0064
 R*8    Module:  DATAPL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1874s  1906o 
0              o     R*4   PARTD     (27)
                                    1880s  1912m  1913m  1914m  1915m  1916m  1917m  1918m  1919m  1920m  1921m  1922m  1923m 
                                    1924m  1925m  1926m  1927m  1928m  1929m  1930m  1931m  1932m  1933m  1934m  1935m  1936m 
                                    1937m  1938m  1941o 
0PARAMS              R*8   PD        (100)
                                    1807s  1848s  1918  
0PARAMS              R*8   PI        (100)
                                    1807s  1848s  1912  
0DYN                 R*8   PIDI      (100)
                                    1807s  1861s  1945  
0DYN                 R*8   PIDO      (100)
                                    1807s  1861s  1954  
0PARAMS              R*8   POPEN     (100)
                                    1807s  1848s  1955  
0PARAMS              R*8   PR        (100)
                                    1807s  1848s  1931  
0DYN                 R*8   PROP      (100)
                                    1807s  1861s  1948  
0          d   o     I*4   PX        (40)
                                    1876s  1884d  1906o 
0PARAMS              R*8   QD        (100)
                                    1807s  1848s  1922  
0PARAMS              R*8   QI        (100)
                                    1807s  1848s  1916  
0PARAMS              R*8   QSSG      (100)
                                    1807s  1848s  1938  
0DYN                 R*8   REST      (100)
                                    1807s  1861s  1949  
0PARAMS              R*8   RPM       (100)
                                    1807s  1848s  1930  
0DYN                 R*8   SENS      (100)
                                    1807s  1861s  1946  
0PARAMS              R*8   SETP      (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0065
 R*8    Module:  DATAPL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    1807s  1848s  1944  
0PARAMS              R*8   SMG       (100)
                                    1807s  1848s  1925  
0          d   o     I*4   TC        (2)
                                    1876s  1883d  1906o 
0PARAMS              R*8   TD        (100)
                                    1807s  1848s  1919  
0PARAMS              R*8   TI        (100)
                                    1807s  1848s  1913  
0BLOGIC              R*8   TIME      
                                    1807s  1832s  1936  
0PARAMS              R*8   TOR       (100)
                                    1807s  1848s  1927  
0PARAMS              R*8   TR        (100)
                                    1807s  1848s  1932  
0          d   o     R*8   UC        (12)
                                    1877s  1890d  1906o 
0DYN                 R*8   UPPRNT    (100)
                                    1807s  1861s  1953  
0          d   o     I*2   UPT       (40,2)
                                    1878s  1893d  1906o 
0PARAMS              R*8   VD        (100)
                                    1807s  1848s  1920  
0PARAMS              R*8   VI        (100)
                                    1807s  1848s  1914  
0PARAMS              R*8   VR        (100)
                                    1807s  1848s  1933  
0PARAMS              R*8   ZD        (100)
                                    1807s  1848s  1921  
0PARAMS              R*8   ZI        (100)
                                    1807s  1848s  1915  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0066
 R*8    Module:  DATAPL
0  Label    Line   Line Numbers where Referenced
010       1910    1902   
020       1941    1911   
030       1959    1943   
040       1960    1942   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0067
 R*4    Module:  DATEA 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CURDAT    
                                    1966s  1970s  1971a 
0                xs  R*4   DATE      
                                    1971c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0068
 R*8    Module:  DCNVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   A         (100)
                                    2020s  2084   2086   2087   2109   2111  
0                    R*8   AREA      
                                    2083m  2084   2086   2087   2108m  2109   2111  
0                xf  R*8   DABS      
                                    2071a 
0                xf  R*8   DMAX1     
                                    2067   2068   2069   2071   2073  
0                xf  R*8   DSQRT     
                                    2083   2108  
0DESIGN              R*8   DTC       (100)
                                    1993s  2020s  2121a 
0                    L     DUMMY     
                                    2060s  2074m  2075m 
0PARAMS              R*8   FD        (100)
                                    1993s  2034s  2091   2093   2095   2100   2102   2118m  2119   2123   2125  
0                    R*8   FERR      
                                    2119m  2120m  2121a  2131m  2132   2134a 
0PARAMS              R*8   FGES      (10)
                                    1993s  2034s  2066   2087a  2095a  2137   2137m 
0PARAMS              R*8   FI        (100)
                                    1993s  2034s  2083   2091   2093   2095   2100   2102   2108   2117   2118   2119   2123  
                                    2125   2131   2131   2131   2139  
0FSUM$C              R*8   FSUM      (100,2)
                                    1993s  2056s  2118  
0TITLES              I     ICONFG    (100)
                                    2016s  2139  
0SCALAR              I     IMAX      
                                    2012s  2074a  2075a 
0                    I     IND       
                                    1985s  2063   2064   2065   2066   2068   2069   2069   2069   2071   2071   2073   2073  
                                    2074a  2075   2075a  2077   2079   2082   2086   2086a  2086   2087   2087a  2087   2090  
                                    2093   2093a  2093   2095   2095a  2095   2099   2102   2102a  2102   2103   2103   2103  
                                    2103   2107   2111   2111a  2111   2112   2112   2112   2112   2116   2125   2125a  2126  
                                    2126a  2130   2131   2131   2134   2134a  2134   2135   2135   2135   2135   2137   2137  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0069
 R*8    Module:  DCNVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2138   2138   2139   2139   2141   2141   2141   2141   2142   2142  
0SCALAR              I     INTB      (10)
                                    2012s  2068   2069   2073   2086   2093   2102   2103   2103   2103   2103   2111   2112  
                                    2112   2112   2112   2131   2134   2135   2135   2135   2135   2138   2138   2139   2139  
                                    2141   2141  
0          d         I     IPASS     (30)
                                    2061s  2062d  2064   2077m  2142m 
0BLOGIC              L     ISTART    (20)
                                    2008s  2018s  2065m  2086m  2087m  2093m  2095m  2102m  2111m  2125m  2126m  2134m  2142  
0                    I     J         
                                    2082m  2083   2083   2083   2083   2083   2084   2086   2087   2090m  2091   2091   2093  
                                    2093   2095   2095   2099m  2100   2100   2102   2102   2107m  2108   2108   2108   2108  
                                    2108   2109   2111   2116m  2117   2117   2118   2118   2118   2119   2119   2121a  2121  
                                    2122   2122   2122   2122   2123   2123   2124   2125   2125   2125   2126   2127   2127  
                                    2127   2127   2130m  2131  
0SCALAR              I     JCON      (10)
                                    2012s  2069   2069   2071   2073   2075   2079  
0                    I     JCONX     
                                    2079m  2080  
0                    R*8   LEH       
                                    2058s  2084m  2085m  2085   2086a  2087a  2091m  2092m  2092   2093a  2095a  2100m  2101m 
                                    2101   2102a  2109m  2110m  2110   2111a  2123m  2124m  2125a  2126a  2132m  2133m  2133  
                                    2134a 
0SCALAR              I     NIT       (10)
                                    2012s  2071   2082   2090   2099   2107   2116   2130  
0SCALAR              I     NSYS      
                                    2012s  2063m 
0SCALAR              I     NTB       (10)
                                    2012s  2131   2141   2141  
0PARAMS              R*8   PD        (100)
                                    1993s  2034s  2086a  2093a  2102a  2103   2103m  2111a  2112   2112m  2124   2125a  2126a 
                                    2127   2127m  2134a  2135   2135m  2138   2138m  2141   2141   2141m  2141  
0                    R*8   PEXC      
                                    2122m  2124   2126a 
0PARAMS              R*8   PI        (100)
                                    1993s  2034s  2068   2069   2073   2083   2103   2103   2108   2112   2112   2127   2127  
                                    2135   2135  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0070
 R*8    Module:  DCNVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   PTURB     
                                    2066m  2067m  2067a  2068m  2069m  2071m  2073m  2074a  2075a 
0PARAMS              R*8   R         (100)
                                    1993s  2034s  2083   2108   2122  
0SCALAR              R*8   S         
                                    1993s  2012s  2119  
0                xf  L     SERCH     
                                    2060s  2086   2087   2093   2095   2102   2111   2125   2126   2134  
0SCALAR              R*8   SQF       
                                    1993s  2012s  2122  
0                xf  L     SSERCH    
                                    2060s  2074   2075  
0SCALAR              R*8   T         
                                    1993s  2012s  2071  
0PARAMS              R*8   TAUF      (100)
                                    1993s  2034s  2071  
0PARAMS              R*8   TD        (100)
                                    1993s  2034s  2122  
0PARAMS              R*8   TI        (100)
                                    1993s  2034s  2083   2108  
0BLOGIC              R*8   TIME      
                                    1993s  2018s  2068   2071   2075   2085   2086   2087   2092   2093   2095   2120   2123  
                                    2124   2125   2126  
0SCALAR              R*8   TOL       
                                    1993s  2012s  2084   2091   2100   2109   2123   2124   2132  
0                xf  R*8   TRINT     
                                    2121  
0                    R*8   VMCAL     
                                    2121m  2122  
0DESIGN              R*8   VOL       (100)
                                    1993s  2020s  2122  
0PARAMS              R*8   ZD        (100)
                                    1993s  2034s  2122  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0071
 R*8    Module:  DCNVG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   ZI        (100)
                                    1993s  2034s  2083   2108  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0072
 R*8    Module:  DCNVG 
0  Label    Line   Line Numbers where Referenced
0200      2079    2064   
0210      2082    2080   
0220      2090    2080   
0230      2099    2080   
0240      2107    2080   
0250      2116    2080   
0260      2130    2080   
0298      2137    2088   2097   2105   2114   2128   
0300      2142    2139   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0073
 R*8    Module:  DCOOLR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    2223c 
0BLOGIC              L     CALCZ     (100)
                                    2168s  2178s  2238  
0DESIGN              R*8   CT        (100)
                                    2153s  2180s  2238  
0DESIGN              R*8   CV        (100)
                                    2153s  2180s  2235  
0PARAMS              R*8   DELP      (100)
                                    2153s  2194s  2235m  2236  
0BLOGIC              L     DESGN     (100)
                                    2168s  2178s  2220   2222m 
0DESIGN              R*8   DK        (100)
                                    2153s  2180s  2232  
0DESIGN              R*8   DPDC      (100)
                                    2153s  2180s  2235  
0PARAMS              R*8   FD        (100)
                                    2153s  2194s  2224   2225m  2240  
0PARAMS              R*8   FI        (100)
                                    2153s  2194s  2224m  2225  
0                    R*8   FLAVG     
                                    2234m  2235  
0                xs  R*8   HETXFR    
                                    2226c 
0                    I     IND       
                                    2147s  2220   2221a  2222   2223a  2224   2224   2225   2225   2225   2226a  2227   2227  
                                    2227   2228   2228   2228   2228   2229   2230   2230   2232   2232   2233   2233   2233  
                                    2233   2234a  2235   2235   2235   2235   2236   2236   2236   2237   2237   2238   2238  
                                    2238   2238   2238   2238   2239   2239   2239   2239   2239   2240   2240   2240  
0DESIGN              R*8   PC        (100)
                                    2153s  2180s  2238  
0PARAMS              R*8   PD        (100)
                                    2153s  2194s  2236m  2237   2237m  2238   2239  
0DESIGN              R*8   PFLO      (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0074
 R*8    Module:  DCOOLR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2153s  2180s  2225  
0PARAMS              R*8   PI        (100)
                                    2153s  2194s  2236  
0PARAMS              R*8   R         (100)
                                    2153s  2194s  2233m  2239  
0                xs  R*8   SETIN     
                                    2221c 
0                xf  R*8   SFLAVG    
                                    2234  
0SCALAR              R*8   SQF       
                                    2153s  2172s  2239  
0PARAMS              R*8   TD        (100)
                                    2153s  2194s  2227m  2228m  2238   2239  
0DESIGN              R*8   TDD       (100)
                                    2153s  2180s  2227   2228  
0PARAMS              R*8   TI        (100)
                                    2153s  2194s  2228  
0DESIGN              R*8   TID       (100)
                                    2153s  2180s  2228  
0DESIGN              R*8   U         (100)
                                    2153s  2180s  2227  
0PARAMS              R*8   VD        (100)
                                    2153s  2194s  2239m  2240  
0PARAMS              R*8   VI        (100)
                                    2153s  2194s  2235  
0PARAMS              R*8   WG        (100)
                                    2153s  2194s  2230m  2233   2233  
0BLOGIC              L     WGCHG     (110)
                                    2168s  2178s  2229  
0DESIGN              R*8   WGD       (100)
                                    2153s  2180s  2230   2233  
0                xf  R*8   ZCALC     
                                    2238  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0075
 R*8    Module:  DCOOLR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   ZD        (100)
                                    2153s  2194s  2238m  2239  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0076
 R*8    Module:  DCOOLR
0  Label    Line   Line Numbers where Referenced
0100      2223    2220   
0200      2233    2229   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0077
 R*8    Module:  DELPT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BG        
                                    2252s  2271s  2348  
0BLOGIC              L     DESGN     (100)
                                    2267s  2277s  2322  
0                    R*8   DHC       
                                    2340m  2341   2343   2369m  2370   2370m  2371   2372  
0                    R*8   DHO       
                                    2332m  2341   2368m  2369  
0DESIGN              R*8   DK        (100)
                                    2252s  2279s  2328m  2347   2347   2349  
0                    R*8   DT        
                                    2374m  2375  
0PARAMS              R*8   EF        (100)
                                    2252s  2293s  2369  
0                    R*8   EFC       
                                    2341m  2342  
0DESIGN              R*8   EFD       (100)
                                    2252s  2279s  2342   2346   2348  
0PARAMS              R*8   FI        (100)
                                    2252s  2293s  2371  
0DESIGN              R*8   FID       (100)
                                    2252s  2279s  2340   2346   2348  
0                xf  R*8   GAMMA     
                                    2250s  2328  
0DESIGN              R*8   GHPD      (100)
                                    2252s  2279s  2340   2346   2348  
0blank#              R*4   H         
                                    2319s  2320s  2326   2332   2343m  2365   2368   2372m 
0                    R*8   HIN       
                                    2326m  2328a  2332   2343   2365m  2368   2372  
0                    I     IND       
                                    2245s  2322   2323   2324   2328   2328   2329   2340   2340   2342   2342   2345   2345  
                                    2345   2345   2346   2346   2346   2346   2347   2347   2347   2348   2348   2348   2348  
                                    2349   2349   2352   2353   2366   2369   2369   2371   2371   2374   2375   2375   2375  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0078
 R*8    Module:  DELPT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2376   2379   2380   2380   2380   2380   2380  
0blank#              R*4   P         
                                    2319s  2320s  2324m  2329m  2352m  2366m 
0PARAMS              R*8   PD        (100)
                                    2252s  2293s  2366   2380  
0DESIGN              R*8   PDD       (100)
                                    2252s  2279s  2329  
0                xs  R*8   PH        
                                    2344c  2373c 
0PARAMS              R*8   PI        (100)
                                    2252s  2293s  2352  
0DESIGN              R*8   PID       (100)
                                    2252s  2279s  2324   2328a 
0                xs  R*8   PS        
                                    2331c  2367c 
0                xs  R*8   PT        
                                    2325c  2364c  2377c 
0PARAMS              R*8   R         (100)
                                    2252s  2293s  2380  
0SCALAR              R*8   S         
                                    2252s  2271s  2340   2346   2348   2371  
0                    R*8   SFDT      (100)
                                    2321s  2345m  2375  
0                    R*8   SFE       (100)
                                    2321s  2342m  2369  
0SCALAR              R*8   SQF       
                                    2252s  2271s  2380  
0blank#              R*4   SS        
                                    2319s  2320s  2327   2330m 
0                    R*8   SSIN      
                                    2327m  2330  
0PARAMS              R*8   TD        (100)
                                    2252s  2293s  2375m  2376   2380  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0079
 R*8    Module:  DELPT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   TDD       (100)
                                    2252s  2279s  2345  
0PARAMS              R*8   TI        (100)
                                    2252s  2293s  2353   2374   2375  
0DESIGN              R*8   TID       (100)
                                    2252s  2279s  2323   2345   2345  
0blank#              R*4   TT        
                                    2319s  2320s  2323m  2345   2353m  2374   2376m 
0blank#              R*4   V         
                                    2319s  2320s  2379  
0PARAMS              R*8   VD        (100)
                                    2252s  2293s  2379m  2380  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0080
 R*8    Module:  DELPT 
0  Label    Line   Line Numbers where Referenced
0100      2351    2322   
0200      2394     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0081
 R*8    Module:  DELZRT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DHDD      
                                    2490m  2491   2492  
0DESIGN              R*8   DK        (100)
                                    2404s  2431s  2472   2477   2477  
0PARAMS              R*8   EF        (100)
                                    2404s  2445s  2476   2477   2491m  2491   2491  
0                    R*8   EXPX      
                                    2478m  2485   2486  
0                    R*8   EXPXD     
                                    2479m  2488   2489  
0PARAMS              R*8   HD        (100)
                                    2404s  2445s  2473   2474m  2484   2487   2490   2491   2492m  2492  
0                    R*8   HZRT      
                                    2484m  2485   2486  
0                    R*8   HZRTD     
                                    2487m  2488   2489  
0                    R*8   HZRTDX    
                                    2488m  2489   2489m  2490  
0                    R*8   HZRTX     
                                    2485m  2486   2486m  2490  
0                    I     IND       
                                    2398s  2471   2471   2472   2472   2473   2474   2476   2476   2476   2477   2477   2477  
                                    2484   2484   2484   2484   2487   2487   2487   2487   2490   2491   2491   2491   2491  
                                    2492   2492  
0PARAMS              R*8   R         (100)
                                    2404s  2445s  2471   2484  
0DESIGN              R*8   RD        (100)
                                    2404s  2431s  2471   2487  
0                xf  R*8   SQRT      
                                    2490  
0PARAMS              R*8   TI        (100)
                                    2404s  2445s  2484   2487  
0PARAMS              R*8   XK        (100)
                                    2404s  2445s  2472   2476   2476  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0082
 R*8    Module:  DELZRT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   XPD       
                                    2477m  2479   2479   2487   2490  
0                    R*8   XPZ       
                                    2476m  2478   2478   2484   2490  
0PARAMS              R*8   ZI        (100)
                                    2404s  2445s  2484   2487  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0083
 R*8    Module:  DELZRT
0  Label    Line   Line Numbers where Referenced
0100      2473    2471   
0200      2476    2473   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0084
 R*8    Module:  DERIV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*8   DERIV     (IND,X) 
                                    2497   2589m 
0                    I     IND       
                                    2497s  2587   2588   2589   2589  
0SCALAR              R*8   T         
                                    2520s  2539s  2589  
0BLOGIC              R*8   TIME      
                                    2520s  2545s  2588  
0                    R*8   X         
                                    2497s  2587   2588  
0DYN                 R*8   XT        (2,2700)
                                    2520s  2574s  2587m  2588m  2589   2589  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0085
 R*8    Module:  DIVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    2675c 
0BLOGIC              L     CALCZ     (100)
                                    2617s  2627s  2708  
0DESIGN              R*8   CT        (100)
                                    2602s  2629s  2708  
0DESIGN              R*8   CV        (100)
                                    2602s  2629s  2684   2685   2695  
0PARAMS              R*8   DELP      (100)
                                    2602s  2643s  2693m  2694   2694m  2695  
0BLOGIC              L     DESGN     (100)
                                    2617s  2627s  2672   2674m 
0                xf  R*8   DMAX1     
                                    2683  
0DESIGN              R*8   DPDC      (100)
                                    2602s  2629s  2685   2695  
0                xf  R*8   DSQRT     
                                    2695  
0                    L     DUMMY     
                                    2669s  2682m 
0                    L     FCFL      
                                    2669s  2678m  2705m  2706  
0PARAMS              R*8   FD        (100)
                                    2602s  2643s  2677   2688m  2696m  2699  
0                    R*8   FERR      
                                    2699m  2700m  2701a 
0PARAMS              R*8   FI        (100)
                                    2602s  2643s  2677m  2683   2689m  2691a  2692a  2699  
0PARAMS              R*8   FOLD      (100)
                                    2602s  2643s  2683m  2684m  2685   2685   2688   2689   2695m  2696   2710  
0FSUM$C              R*8   FSUM      (100,2)
                                    2602s  2665s  2683   2688   2689   2696  
0SCALAR              I     IMAX      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0086
 R*8    Module:  DIVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2621s  2682a 
0                    I     IND       
                                    2594s  2672   2673a  2674   2675a  2676   2676   2677   2677   2679   2679   2680   2680  
                                    2681   2683   2683   2683   2684   2684   2685   2685   2685   2685   2685   2685   2685  
                                    2685   2687   2688   2688   2688   2689   2689   2689   2690   2690   2690   2691a  2691  
                                    2692a  2692   2693   2693   2693   2694   2694   2695   2695   2695   2695   2696   2696  
                                    2696   2697   2697   2697   2697   2697   2697   2699   2699   2701a  2701   2703   2703  
                                    2703   2703   2704   2705   2708   2708   2708   2708   2708   2708   2709   2709   2709  
                                    2709   2709   2710   2710   2710  
0                    R*8   LEH       
                                    2667s  2704m  2705a 
0                xs  I     MOLWT     
                                    2691c 
0SCALAR              I     NSYS      
                                    2621s  2685   2687  
0DESIGN              R*8   PC        (100)
                                    2602s  2629s  2708  
0PARAMS              R*8   PD        (100)
                                    2602s  2643s  2685   2687m  2693   2708   2709  
0                    R*8   PEXC      
                                    2703m  2704   2705a 
0PARAMS              R*8   PI        (100)
                                    2602s  2643s  2679   2681   2685   2697  
0SCALAR              R*8   PP        (10)
                                    2602s  2621s  2685   2687  
0PARAMS              R*8   PST       (100)
                                    2602s  2643s  2679m  2685m  2693   2704   2705a 
0                    R*8   PTURB     
                                    2681m  2682a 
0PARAMS              R*8   R         (100)
                                    2602s  2643s  2697   2703   2709  
0SCALAR              R*8   S         
                                    2602s  2621s  2699  
0                xf  L     SERCH     
                                    2669s  2705  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0087
 R*8    Module:  DIVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   SETIN     
                                    2673c 
0SCALAR              R*8   SQF       
                                    2602s  2621s  2697   2703   2709  
0                xf  L     SSERCH    
                                    2669s  2682  
0PARAMS              R*8   TD        (100)
                                    2602s  2643s  2680m  2690   2703   2708   2709  
0PARAMS              R*8   TI        (100)
                                    2602s  2643s  2680   2690   2697  
0BLOGIC              R*8   TIME      
                                    2602s  2627s  2679   2680   2683   2685   2689   2695   2697   2700   2702  
0SCALAR              R*8   TOL       
                                    2602s  2621s  2704  
0                xf  R*8   TRINT     
                                    2701  
0PARAMS              R*8   VD        (100)
                                    2602s  2643s  2709m  2710  
0                xs  R*8   VHTXFR    
                                    2692c 
0PARAMS              R*8   VI        (100)
                                    2602s  2643s  2685   2690  
0                    R*8   VMCAL     
                                    2701m  2703  
0          d         R*8   VMIC      (100)
                                    2670s  2671d  2697m  2701a 
0DESIGN              R*8   VOL       (100)
                                    2602s  2629s  2676   2676m  2697   2703  
0                    R*8   VX        
                                    2690m  2691a  2692a  2695  
0                xf  R*8   ZCALC     
                                    2708  
0PARAMS              R*8   ZD        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0088
 R*8    Module:  DIVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2602s  2643s  2708m  2709  
0PARAMS              R*8   ZI        (100)
                                    2602s  2643s  2697   2703  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0089
 R*8    Module:  DIVOLM
0  Label    Line   Line Numbers where Referenced
0100      2675    2672   
0200      2693    2706   
0300      2707    2702   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0090
 R*8    Module:  DIVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    2796c 
0BLOGIC              L     CALCZ     (100)
                                    2736s  2746s  2832  
0DESIGN              R*8   CT        (100)
                                    2721s  2748s  2832  
0BLOGIC              L     DESGN     (100)
                                    2736s  2746s  2791   2795m 
0                xf  R*8   DMAX1     
                                    2804  
0                    L     DUMMY     
                                    2788s  2803m 
0                xs  R*8   DVALV     
                                    2794c  2820c 
0                    L     FCFL      
                                    2788s  2799m  2830m  2831  
0PARAMS              R*8   FD        (100)
                                    2721s  2762s  2798   2812m  2821m  2824  
0                    R*8   FERR      
                                    2824m  2825m  2826a 
0PARAMS              R*8   FI        (100)
                                    2721s  2762s  2798m  2804   2813m  2815a  2816a  2824  
0PARAMS              R*8   FOLD      (100)
                                    2721s  2762s  2793a  2794a  2804m  2805m  2807   2809a  2812   2813   2820a  2821   2834  
0FSUM$C              R*8   FSUM      (100,2)
                                    2721s  2784s  2804   2812   2813   2821  
0SCALAR              I     IMAX      
                                    2740s  2803a 
0                    I     IND       
                                    2715s  2791   2792a  2793a  2793   2793   2793   2794a  2794   2794   2794   2795   2796a 
                                    2797   2797   2798   2798   2800   2800   2801   2801   2802   2804   2804   2804   2805  
                                    2807   2808   2808   2809a  2809   2809   2809   2810   2810   2811   2812   2812   2812  
                                    2813   2813   2813   2814   2814   2814   2815a  2815   2816a  2816   2817   2817   2817  
                                    2818   2818   2819   2819   2820a  2820   2820   2820   2821   2821   2821   2822   2822  
                                    2822   2822   2822   2822   2824   2824   2826a  2826   2828   2828   2828   2828   2829  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0091
 R*8    Module:  DIVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2830   2832   2832   2832   2832   2832   2832   2833   2833   2833   2833   2833   2834  
                                    2834   2834  
0                    I     INDC      
                                    2715s  2793a  2794a  2805   2809a  2820a 
0                    R*8   LEH       
                                    2786s  2829m  2830a 
0                xs  I     MOLWT     
                                    2815c 
0SCALAR              I     NSYS      
                                    2740s  2810   2811  
0DYN                 R*8   PAREAC    (100)
                                    2721s  2775s  2805  
0DESIGN              R*8   PC        (100)
                                    2721s  2748s  2832  
0PARAMS              R*8   PD        (100)
                                    2721s  2762s  2808   2811m  2817   2832   2833  
0                    R*8   PEXC      
                                    2828m  2829   2830a 
0PARAMS              R*8   PI        (100)
                                    2721s  2762s  2793a  2794a  2800   2802   2808   2822  
0SCALAR              R*8   PP        (10)
                                    2721s  2740s  2810   2811  
0PARAMS              R*8   PR        (100)
                                    2721s  2762s  2810   2817m  2818   2818m  2819   2819m 
0PARAMS              R*8   PST       (100)
                                    2721s  2762s  2800m  2809a  2810m  2817   2820a  2829   2830a 
0                    R*8   PTURB     
                                    2802m  2803a 
0                xs  R*8   PVALV     
                                    2793c  2809c 
0PARAMS              R*8   R         (100)
                                    2721s  2762s  2822   2828   2833  
0SCALAR              R*8   S         
                                    2721s  2740s  2824  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0092
 R*8    Module:  DIVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  L     SERCH     
                                    2788s  2830  
0                xs  R*8   SETIN     
                                    2792c 
0SCALAR              R*8   SQF       
                                    2721s  2740s  2822   2828   2833  
0                xf  L     SSERCH    
                                    2788s  2803  
0PARAMS              R*8   TD        (100)
                                    2721s  2762s  2801m  2814   2820a  2828   2832   2833  
0PARAMS              R*8   TI        (100)
                                    2721s  2762s  2793a  2794a  2801   2809a  2814   2822  
0BLOGIC              R*8   TIME      
                                    2721s  2746s  2800   2801   2804   2806   2813   2820   2822   2825   2827  
0SCALAR              R*8   TOL       
                                    2721s  2740s  2829  
0                xf  R*8   TRINT     
                                    2826  
0PARAMS              R*8   VD        (100)
                                    2721s  2762s  2833m  2834  
0                xs  R*8   VHTXFR    
                                    2816c 
0PARAMS              R*8   VI        (100)
                                    2721s  2762s  2814  
0                    R*8   VMCAL     
                                    2826m  2828  
0          d         R*8   VMIC      (100)
                                    2789s  2790d  2822m  2826a 
0DESIGN              R*8   VOL       (100)
                                    2721s  2748s  2797   2797m  2822   2828  
0                    R*8   VX        
                                    2814m  2815a  2816a 
0                xf  R*8   ZCALC     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0093
 R*8    Module:  DIVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    2832  
0PARAMS              R*8   ZD        (100)
                                    2721s  2762s  2832m  2833  
0PARAMS              R*8   ZI        (100)
                                    2721s  2762s  2822   2828  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0094
 R*8    Module:  DIVOLV
0  Label    Line   Line Numbers where Referenced
0100      2796    2791   
0110      2809    2807   
0120      2811    2806   2808   
0200      2817    2831   
0300      2832    2827   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0095
 R*8    Module:  DPFL  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*8   DPFL      (RPMOR) 
                                    2839   2853m 
0                    I     I         
                                    2846s  2849m  2850   2852m  2853   2853   2853   2853   2853   2853  
0          d         R*8   POP       (12)
                                    2845s  2848d  2853   2853   2853  
0          d         R*8   ROR       (12)
                                    2844s  2847d  2850   2853   2853   2853  
0                    R*8   RPMOR     
                                    2839s  2850   2853  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0096
 R*8    Module:  DPFL  
0  Label    Line   Line Numbers where Referenced
010       2851    2849   
020       2853    2850   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0097
 R*8    Module:  DROP  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*8   DROP      (IND,ICOUNT,RATIO) 
                                    2859   2872m  2874m 
0                    I     ICOUNT    
                                    2859s  2870  
0                    I     IND       
                                    2859s  2870  
0                    I     LOC       
                                    2870m  2872a 
0          d         R*8   PRDAT     (43)
                                    2864s  2865d  2872a 
0                    R*8   RATIO     
                                    2859s  2871   2872a 
0                xf  R*8   UNIVC     
                                    2872  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0098
 R*8    Module:  DROP  
0  Label    Line   Line Numbers where Referenced
0100      2874    2871   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0099
 R*4    Module:  SYSTEM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0100
 R*4    Module:  XSYSTM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0101
 R*4    Module:  YSYSTM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0102
 R*4    Module:  ZSYSTM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0103
 R*8    Module:  DVALV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AREA      
                                    3001m  3004  
0                    R*8   AREAV     (100)
                                    2988s  2996m  3001  
0BLOGIC              L     CALCZ     (100)
                                    2936s  2946s  2998  
0BLOGIC              L     DESGN     (100)
                                    2936s  2946s  2992   2997  
0DESIGN              R*8   DK        (100)
                                    2921s  2948s  2993   2993   2993   2993   2995a 
0                xf  R*8   DSQRT     
                                    2993   2996   2999   3004  
0DESIGN              R*8   FID       (100)
                                    2921s  2948s  2996  
0                    R*8   FP        
                                    2995m  2996   3003m  3004  
0                xf  R*8   FPARM     
                                    2995   3003  
0                    R*8   FPMAX     (100)
                                    2988s  2993m  2995   2999m  3003  
0                    R*8   FX        
                                    2908s  3004m 
0SCALAR              R*8   GC        
                                    2921s  2940s  2993   2999  
0                    I     IND       
                                    2908s  2989   2990   2991   2992   2993   2993   2993   2993   2993   2993   2993   2995  
                                    2995   2995   2996   2996   2996   2996   2997   2998   2998   2998   2999   2999   2999  
                                    2999   2999   2999   2999   3001   3003   3003   3003  
0                    I     INDC      
                                    2908s  3001  
0                    I     LOC1      
                                    2989m  2995a  3003a 
0                    I     LOC2      
                                    2990m  2995a  3003a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0104
 R*8    Module:  DVALV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     LOC3      
                                    2991m  2995a  3003a 
0DYN                 R*8   PAREAC    (100)
                                    2921s  2975s  3001  
0DESIGN              R*8   PID       (100)
                                    2921s  2948s  2996  
0PARAMS              R*8   PR        (100)
                                    2921s  2962s  3003a 
0DESIGN              R*8   PRD       (100)
                                    2921s  2948s  2995a 
0                    R*8   PX        
                                    2908s  3004  
0PARAMS              R*8   R         (100)
                                    2921s  2962s  2998   2999  
0DESIGN              R*8   RD        (100)
                                    2921s  2948s  2993   2998  
0SCALAR              R*8   S         
                                    2921s  2940s  2996   3004  
0SCALAR              R*8   SQF       
                                    2921s  2940s  2996   3004  
0DESIGN              R*8   TID       (100)
                                    2921s  2948s  2996a 
0                    R*8   TX        
                                    2908s  3004a 
0PARAMS              R*8   XK        (100)
                                    2921s  2962s  2999   2999   2999   2999   3003a 
0PARAMS              R*8   ZI        (100)
                                    2921s  2962s  2999  
0DESIGN              R*8   ZID       (100)
                                    2921s  2948s  2993  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0105
 R*8    Module:  DVALV 
0  Label    Line   Line Numbers where Referenced
0100      2998    2992   
0200      3001    2998   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0106
 R*8    Module:  DVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AREA      
                                    3099m  3105  
0                    R*8   AREAV     (100)
                                    3082s  3093m  3099  
0                xs  R*8   BLOCIN    
                                    3095c 
0BLOGIC              L     CALCZ     (100)
                                    3030s  3040s  3096  
0BLOGIC              L     DESGN     (100)
                                    3030s  3040s  3086   3094m 
0DESIGN              R*8   DK        (100)
                                    3015s  3042s  3090   3090   3090   3090   3092a 
0                xf  R*8   DMAX1     
                                    3106  
0                xf  R*8   DSQRT     
                                    3090   3093   3097   3105  
0PARAMS              R*8   FD        (100)
                                    3015s  3056s  3109m  3111  
0PARAMS              R*8   FI        (100)
                                    3015s  3056s  3105m  3106m  3106a  3109  
0DESIGN              R*8   FID       (100)
                                    3015s  3042s  3093  
0                    R*8   FP        
                                    3092m  3093   3103m  3105  
0                xf  R*8   FPARM     
                                    3092   3103  
0                    R*8   FPMAX     (100)
                                    3082s  3090m  3092   3097m  3103  
0SCALAR              R*8   GC        
                                    3015s  3034s  3090   3097  
0                    I     IND       
                                    3009s  3083   3084   3085   3086   3087   3088a  3089   3089   3090   3090   3090   3090  
                                    3090   3090   3090   3092   3092   3092   3093   3093   3093   3093   3094   3095a  3096  
                                    3096   3096   3097   3097   3097   3097   3097   3097   3097   3099   3100   3100   3100  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0107
 R*8    Module:  DVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3101   3101   3101   3102   3102   3102   3103   3103   3103   3104   3104   3105   3105  
                                    3105   3106   3106   3107   3107   3109   3109   3110   3110   3110   3110   3110   3111  
                                    3111   3111  
0                    I     INDC      
                                    3009s  3099   3107  
0                    I     LOC1      
                                    3083m  3092a  3103a 
0                    I     LOC2      
                                    3084m  3092a  3103a 
0                    I     LOC3      
                                    3085m  3092a  3103a 
0SCALAR              I     NSYS      
                                    3034s  3107   3107   3107  
0SCALAR              I     NTB       (10)
                                    3034s  3107   3107   3107  
0DYN                 R*8   PAREAC    (100)
                                    3015s  3069s  3099   3107  
0PARAMS              R*8   PD        (100)
                                    3015s  3056s  3089m  3100m  3101   3102m  3107   3107   3107m  3107   3110  
0DESIGN              R*8   PDD       (100)
                                    3015s  3042s  3089  
0PARAMS              R*8   PI        (100)
                                    3015s  3056s  3101   3102   3105  
0DESIGN              R*8   PID       (100)
                                    3015s  3042s  3093  
0PARAMS              R*8   PR        (100)
                                    3015s  3056s  3101m  3102   3103a 
0DESIGN              R*8   PRD       (100)
                                    3015s  3042s  3092a 
0PARAMS              R*8   PST       (100)
                                    3015s  3056s  3100   3100   3107  
0PARAMS              R*8   R         (100)
                                    3015s  3056s  3096   3097   3110  
0DESIGN              R*8   RD        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0108
 R*8    Module:  DVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3015s  3042s  3090   3096  
0SCALAR              R*8   S         
                                    3015s  3034s  3093   3105  
0                xs  R*8   SETIN     
                                    3088c 
0SCALAR              R*8   SQF       
                                    3015s  3034s  3093   3105   3110  
0PARAMS              R*8   TD        (100)
                                    3015s  3056s  3104m  3110  
0PARAMS              R*8   TI        (100)
                                    3015s  3056s  3104   3105a 
0DESIGN              R*8   TID       (100)
                                    3015s  3042s  3093a 
0PARAMS              R*8   VD        (100)
                                    3015s  3056s  3110m  3111  
0PARAMS              R*8   XK        (100)
                                    3015s  3056s  3097   3097   3097   3097   3103a 
0PARAMS              R*8   ZD        (100)
                                    3015s  3056s  3110  
0PARAMS              R*8   ZI        (100)
                                    3015s  3056s  3097  
0DESIGN              R*8   ZID       (100)
                                    3015s  3042s  3090  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0109
 R*8    Module:  DVALVE
0  Label    Line   Line Numbers where Referenced
0100      3095    3086   
0200      3099    3096   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0110
 R*8    Module:  DVOLUM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    3197c 
0DESIGN              R*8   CV        (100)
                                    3124s  3151s  3223  
0PARAMS              R*8   DELP      (100)
                                    3124s  3165s  3223m  3224  
0BLOGIC              L     DESGN     (100)
                                    3139s  3149s  3194   3196m 
0                xf  R*8   DMAX1     
                                    3222  
0DESIGN              R*8   DPDC      (100)
                                    3124s  3151s  3223  
0PARAMS              R*8   FD        (100)
                                    3124s  3165s  3207   3209m  3210   3211   3211m  3216m  3218m  3218   3226   3229  
0PARAMS              R*8   FGES      (10)
                                    3124s  3165s  3204m  3205  
0PARAMS              R*8   FI        (100)
                                    3124s  3165s  3198   3202   3205m  3206   3207m  3209a  3216  
0                    R*8   FLAVG     
                                    3222m  3223  
0FSUM$C              R*8   FSUM      (100,2)
                                    3124s  3187s  3202   3204   3218  
0SCALAR              I     INCO      (10)
                                    3143s  3204   3205   3206   3207   3218  
0                    I     IND       
                                    3116s  3191   3192   3193   3194   3195a  3196   3197a  3204   3205   3205   3206   3206  
                                    3206   3206   3207   3207   3207   3208   3209   3209a  3209   3209   3210   3210   3211  
                                    3211   3212   3212   3212   3213   3214   3214   3214   3215   3215   3215   3216   3216  
                                    3216   3217   3217   3217   3218   3218   3218   3218   3222a  3223   3223   3223   3223  
                                    3224   3224   3224   3225   3225   3226   3226   3227   3227   3227   3227   3228   3228  
                                    3228   3228   3228   3229   3229   3229   3230a 
0                    I     LOC       
                                    3191m  3212a 
0                    I     LOC1      
                                    3192m  3214a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0111
 R*8    Module:  DVOLUM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     LOC2      
                                    3193m  3215a 
0SCALAR              I     NCO       (10)
                                    3143s  3198   3202   3202   3203   3203   3204  
0SCALAR              I     NSYS      
                                    3143s  3198   3202   3202   3203   3203   3204   3204   3204   3205   3205   3206   3207  
                                    3218  
0PARAMS              R*8   PD        (100)
                                    3124s  3165s  3203   3224m  3225   3225m  3228  
0PARAMS              R*8   PI        (100)
                                    3124s  3165s  3203   3224  
0PARAMS              R*8   R         (100)
                                    3124s  3165s  3227m  3228  
0                xs  R*8   SETIN     
                                    3195c 
0                xf  R*8   SFLAVG    
                                    3222a 
0SCALAR              R*8   SQF       
                                    3124s  3143s  3228  
0                xs  R*8   TAUCAL    
                                    3230c 
0PARAMS              R*8   TAUF      (100)
                                    3124s  3165s  3209a  3212a  3214a  3215a 
0PARAMS              R*8   TD        (100)
                                    3124s  3165s  3212m  3217m  3228  
0PARAMS              R*8   TI        (100)
                                    3124s  3165s  3212a  3217  
0                xf  R*8   TIMCC     
                                    3209   3212   3214   3215  
0BLOGIC              R*8   TIME      
                                    3124s  3149s  3201  
0PARAMS              R*8   VD        (100)
                                    3124s  3165s  3228m  3229  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0112
 R*8    Module:  DVOLUM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   VI        (100)
                                    3124s  3165s  3206   3223  
0DESIGN              R*8   VOL       (100)
                                    3124s  3151s  3208   3216   3217  
0PARAMS              R*8   WG        (100)
                                    3124s  3165s  3214m  3214a  3227   3227  
0BLOGIC              L     WGCHG     (110)
                                    3139s  3149s  3213  
0DESIGN              R*8   WGD       (100)
                                    3124s  3151s  3227  
0PARAMS              R*8   XK        (100)
                                    3124s  3165s  3215m  3215a 
0PARAMS              R*8   ZD        (100)
                                    3124s  3165s  3228  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0113
 R*8    Module:  DVOLUM
0  Label    Line   Line Numbers where Referenced
0100      3197    3194   
0110      3205    3198   3201   3202   3203   
0200      3216    3208   3213   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0114
 R*8    Module:  DYNAMS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    L     ANY       
                                    3243s  3320m  3323   3326m  3328   3332   3379  
0SHAFTS              R*8   CCINER    (100)
                                    3245s  3309s  3325  
0DYN                 R*8   CLIM      (100)
                                    3245s  3299s  3374  
0                xf  R*8   DABS      
                                    3334  
0                xf  R*8   DERIV     
                                    3392  
0                xf  R*8   DMAX1     
                                    3334   3396   3404  
0                xf  R*8   DMIN1     
                                    3404a 
0DESIGN              R*8   DOTN      (10)
                                    3245s  3272s  3334a  3336m  3392m  3394  
0                    L     DUMMY     
                                    3243s  3337m  3387m  3397m 
0PARAMS              R*8   GHP       (100)
                                    3245s  3286s  3324  
0                    I     I         
                                    3321m  3322   3323   3324   3325   3346m  3347   3347   3355m  3356   3356   3362m  3363  
                                    3363   3408m  3409   3409  
0TITLES              I     ICONT     (100)
                                    3268s  3375   3376  
0SCALAR              I     IMAX      
                                    3264s  3337a  3387a  3397a 
0                    I     IND       
                                    3235s  3318   3322   3323   3328   3328   3334   3335   3336   3337   3337   3339a  3339  
                                    3341   3342   3342   3342   3342   3343   3344   3344   3345   3345   3347   3347   3352a 
                                    3352   3353   3354   3356   3356   3361   3363   3363   3369   3378   3385   3387   3388  
                                    3389   3392   3392   3392   3394   3394   3395   3397   3398   3399   3402   3403   3403  
                                    3406   3406   3406   3407   3407   3409   3409   3411   3411  
0                    I     INDI      
                                    3235s  3373   3374   3375   3376   3381   3382   3383   3390   3396   3403   3404   3404  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0115
 R*8    Module:  DYNAMS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SHAFTS              I     ISHAFT    (100)
                                    3309s  3322   3347   3356   3363   3409  
0                    R*8   LEH       
                                    3310s  3341m  3342a  3401m  3403a  3406  
0          d         I     NLOOP     (10)
                                    3314s  3316d  3385   3388m  3395   3398m  3402   3411m 
0          d         I     NLOP      (10)
                                    3313s  3315d  3337   3342   3343m  3345m  3354m  3361m 
0TITLES              I     NPART     
                                    3268s  3321   3346   3355   3362   3408  
0PARAMS              R*8   POPEN     (100)
                                    3245s  3286s  3382   3383   3396   3403a  3404m  3404a 
0                    R*8   PTURB     
                                    3386m  3387a  3396m  3397a 
0BLOGIC              L     RAMPS     
                                    3260s  3270s  3329   3392  
0PARAMS              R*8   RPM       (100)
                                    3245s  3286s  3323   3347m  3356m  3363m  3409m 
0                    R*8   RPMC      
                                    3339m  3341   3342a  3352m  3353  
0                    R*8   RPMS      (10)
                                    3312s  3318m  3323m  3328m  3328   3335   3339a  3341   3342a  3344   3344m  3347   3352a 
                                    3353m  3356   3363   3392a  3394   3406a  3407   3407m  3409  
0                xf  L     SERCH     
                                    3243s  3342   3403   3406  
0SCALAR              R*8   SPCON     
                                    3245s  3264s  3335   3394  
0BLOGIC              L     SPEED     (10)
                                    3260s  3270s  3342m  3345   3369m  3378m  3389m  3399m  3403m  3406m  3411  
0                xf  R*8   SPINT     
                                    3339   3352  
0                xf  L     SSERCH    
                                    3243s  3337   3387   3397  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0116
 R*8    Module:  DYNAMS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   SSINER    
                                    3319m  3325m  3325   3335   3394  
0                    R*8   SUMHP     
                                    3317m  3324m  3324   3335   3382   3383   3394m  3394   3401   3403a  3406a 
0SCALAR              R*8   T         
                                    3245s  3264s  3334  
0BLOGIC              R*8   TIME      
                                    3245s  3270s  3331   3377   3380  
0SCALAR              R*8   TOL       
                                    3245s  3264s  3341   3401  
0PARAMS              R*8   XNDOT     
                                    3245s  3286s  3330m  3335m  3336   3339a  3352a 
0                    R*8   XNTURB    
                                    3334m  3337a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0117
 R*8    Module:  DYNAMS
0  Label    Line   Line Numbers where Referenced
050       3327    3321   3322   
060       3348    3346   
070       3357    3355   
080       3364    3362   
0100      3352    3331   3332   
0400      3361    3329   
01100     3401    3385   3391   3395   
01300     3378    3359   3373   3375   3376   
01550     3385    3381   3382   3383   
01600     3392    3380   
01700     3395    3384   
01800     3406    3402   
01810     3410    3408   
01900     3411    3405   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0118
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,AAX      
                                    3436d 
0          d         ?     ,OAX      
                                    3436d 
0                    ?     7         
                                    3540  
0                    R*4   AAX       (4)
                                    3433s  3623a 
0                xf  R*4   ABS       
                                    3618  
0                xs  R*4   AKIS      
                                    3623c 
0          d         I*2   APP       (2,8)
                                    3430s  3435d  3590   3591   3632   3633  
0                    R*4   BUF       (200)
                                    3432s  3470a 
0              o     I*4   BUFF      (41)
                                    3428s  3504o  3507   3510   3513   3518   3524   3527   3533   3534  
0                xs  R*4   DASHLN    
                                    3665c  3668c 
0                    R*4   DAT       
                                    3612a 
0                    R*4   DATA      (50)
                                    3429s  3556  
0                    R*4   END       
                                    3448   3485   3502   3550  
0                xs  R*4   ESTACK    
                                    3680c 
0                    R*4   FILE      
                                    3442   3443   3444   3445  
0                xs  R*4   FLINE     
                                    3671c  3673c 
0                xf  R*4   FLOAT     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0119
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3636   3637a  3638a  3645   3648a 
0                    I     I         
                                    3451   3451m  3476m  3477   3481   3509m  3510   3513   3518   3523   3524   3524   3525  
                                    3527   3532m  3535   3536   3545m  3546   3547   3552   3553   3554   3571m  3572   3573  
                                    3575   3575   3576   3576   3578   3579   3585m  3586   3587   3594   3595   3596   3614m 
                                    3615   3618   3618   3618   3619   3619   3620   3620   3620   3621   3621   3622   3622  
                                    3623   3623   3623   3623   3623   3623   3623   3629m  3630   3631   3634   3636a  3641  
                                    3642   3643  
0                    R*4   ID        (12)
                                    3432s  3472a 
0                    I     IOUT      
                                    3440m  3441m  3443   3466   3487   3504  
0BIGCOM              I*2   IPNT      (50,10,5)
                                    3420s  3425s  3481m  3498m  3528   3530m  3554   3597   3650  
0                    I     IPOINT    
                                    3561m  3564m  3565   3566   3566   3567m  3567   3572   3573   3574   3653   3659   3659  
                                    3661   3661   3663   3663   3665   3665   3666   3666   3668   3668   3669   3669   3671  
                                    3671   3673   3673   3677  
0BIGCOM              I*2   IPT       (50,5)
                                    3420s  3422s  3461   3522   3552  
0                    I     ISYMB     
                                    3628m  3646a  3659a  3661a  3663a  3666a  3669a  3671a  3673a  3675m  3675  
0                    I     IX        
                                    3654m  3659   3661   3663   3665   3666   3668   3669   3671   3673  
0                    I     IY        
                                    3655m  3659   3661   3663   3665   3666   3668   3669   3671   3673  
0                    I     J         
                                    3479m  3481   3512m  3513a  3522   3522   3523   3528   3530   3549m  3554   3574m  3575  
                                    3575   3576   3576   3593m  3594   3595   3596   3615m  3616   3623   3640m  3641   3642  
                                    3643   3645a  3646   3656  
0                    I     J2        
                                    3477m  3478   3479   3546m  3548   3549   3586m  3593   3630m  3640  
0                    I     K         
                                    3480m  3481   3517m  3518a  3522   3522   3525   3528   3530   3587m  3590   3591   3592m 
                                    3598   3600   3601   3602   3605   3605   3606   3606   3607m  3631m  3632   3633   3638a 
                                    3639m  3651   3652   3654   3654   3655   3655   3676m 
0                    I     K1        
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0120
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3590m  3592   3632m  3639  
0                    I     K2        
                                    3547m  3591m  3607   3633m  3676  
0                    I     L         
                                    3527m  3528   3530   3551m  3552   3553   3554   3597m  3601   3602   3605   3605   3606  
                                    3606   3650m  3651   3652   3654   3655  
0                    I     L1        
                                    3594m  3597   3600   3641m  3647a  3650  
0                    I     L2        
                                    3595m  3597   3642m  3648a  3650  
0                    I     L3        
                                    3596m  3597   3600   3643m  3649a  3650  
0          d         R*4   LAX       (4)
                                    3433s  3436d  3618   3622a  3623a 
0                xs  I     LINE      
                                    3659c  3661c  3663c  3666c  3669c 
0                    I     M         
                                    3634m  3637a  3658  
0                    I     M1        
                                    3552m  3555   3556  
0                    I     M2        
                                    3553m  3555  
0                    I     M3        
                                    3554m  3555   3556  
0                    R*4   MINMAX    (2,25)
                                    3426s  3578m  3579m  3601   3602   3605   3605   3606   3606  
0                    I     MM        
                                    3455  
0                    R*4   MMAX      (4,4)
                                    3431s  3601m  3602m  3605   3605m  3606   3606m  3618   3618   3619   3619   3620m  3620  
                                    3620   3621m  3621   3622a  3623a  3623a  3651   3652  
0          d         I     NAX       (4)
                                    3434s  3438d  3623a 
0            i       I*2   NET       (5)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0121
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3422s  3451i  3477   3546  
0                    I*2   NPC       
                                    3422s  3458   3480   3517   3551  
0                    I     NPLOT     
                                    3653m  3659a  3661a  3661   3663a  3665a  3666a  3666   3668a  3669a  3671   3671   3673  
0                    I     NPLOTR    
                                    3492m  3523   3524   3525   3533   3534   3535   3536m  3536   3539   3585   3629  
0                    I     NPOINT    
                                    3543m  3544   3556   3559m  3559   3564   3574   3651   3652   3653   3677m  3678  
0                    I*2   NPT       (5)
                                    3422s  3547  
0                    I     NSAVE     
                                    3491m  3497m  3498   3529m  3529   3530   3571  
0                    I*2   NTC       
                                    3422s  3451   3454   3476   3512   3545  
0                xs  I     NUMBER    
                                    3637c  3638c  3648c 
0                    R*4   OAX       (2,4)
                                    3433s  3623a  3623a 
0                sf  R*4   OPEN      (5,FILE='PLOT',STATUS='OLD',FORM='FORMATTED')
                                    3442s  3443s  3444s  3445s 
0                xf  R*4   PC        
                                    3459   3518   3649a 
0                    I*2   PCTIME    
                                    3427s  3458m  3459a  3460   3461   3464m  3496   3498   3563  
0                    R*4   PLDATA    
                                    3444  
0                xs  R*4   PLEDGE    
                                    3471c 
0                xs  R*4   PLOT      
                                    3442   3443   3445   3681c 
0                xs  R*4   PLOTID    
                                    3472c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0122
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BIGCOM              I*2   PLOTRQ    (3,14,12)
                                    3420s  3425s  3523m  3524m  3525m  3533m  3534m  3535m  3586   3587   3594   3595   3596  
                                    3630   3631   3634   3641   3642   3643  
0                xs  R*4   PLOTS     
                                    3470c 
0                    R*4   RANGE     
                                    3618m  3619   3620   3621  
0                sf  R*4   READ      (7,END=1130)
                                    3448s  3485s  3502s  3550s 
0BIGCOM              R*4   SAVE      (1024,25)
                                    3420s  3426s  3556m  3566   3566   3572   3573   3575   3575   3576   3576   3651m  3652m 
                                    3659a  3659a  3661a  3661a  3663a  3663a  3665a  3665a  3666a  3666a  3668a  3668a  3669a 
                                    3669a  3671a  3671a  3673a  3673a 
0                xs  R*4   SKALE     
                                    3622c 
0                    R*4   SMAX      
                                    3573m  3576   3576m  3579  
0                    R*4   SMIN      
                                    3572m  3575   3575m  3578  
0                xs  R*4   STACK     
                                    3608c 
0                    R*4   STATUS    
                                    3442   3444  
0                xs  R*4   SYMBOL    
                                    3609c  3610c  3611c  3612c  3627c  3646c  3647c  3649c 
0                    R*4   T         
                                    3459  
0                xf  R*4   TC        
                                    3455   3513   3647a 
0                    I*2   TCTIME    
                                    3427s  3454m  3455a  3460   3461   3463m  3495   3498   3562  
0                    R*8   TIM       
                                    3424s  3610a 
0              o     R*8   TITLE     (10)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0123
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3424s  3487o  3627a 
0                    I*2   UAX       (4)
                                    3430s  3581m  3582m  3583m  3584m  3598   3600m  3615  
0                    R*8   UC        (15)
                                    3423s  3623a 
0BIGCOM              I*2   UPT       (50,5)
                                    3420s  3422s  3460   3522   3553   3600  
0                    R*4   XBASE     
                                    3645m  3646   3647a 
0                    R*4   YBASE     
                                    3636m  3637a  3646   3647a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0124
 I      Module:  MAIN  
0  Label    Line   Line Numbers where Referenced
01        3456    3454   
02        3458    3455   
03        3462    3458   3459   
04        3463    3457   3460   3461   
05        3465    3461   3461   
06        3467    3466   
0200      3473    3539   3679   
0205      3481    3479   3480   
0210      3482    3476   3478   
0215      3486     
0220      3488    3487   
0300      3501    3495   3496   3537   
0305      3503     
0310      3505    3504   
0315      3514    3512   
0400      3517    3513   
0405      3519    3517   
0410      3522    3518   
0415      3531    3509   3528   
0420      3533    3510   3515   3520   3522   
0500      3539    3507   
0505      3544    3560   
0510      3557    3549   3551   3555   
0515      3558    3545   3548   
0600      3561    3544   3678   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0125
 I      Module:  MAIN  
0  Label    Line   Line Numbers where Referenced
0601      3565    3568   
0602      3569    3562   3563   3565   3566   
0605      3577    3574   
0610      3579    3571   
0700      3581     
0805      3605    3598   
0810      3607    3585   3593   3603   
0905      3625    3614   3616   
01010     3659    3658   
01020     3661    3658   
01030     3663    3658   
01040     3665    3658   
01050     3668    3658   
01060     3671    3658   
01070     3673    3658   
01100     3674    3660   3662   3664   3667   3670   3672   
01110     3676    3629   3640   3656   
01120     3680     
01130     3682     
09051     3622    3619   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0126
 R*8    Module:  EXITR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     BACK      
                                    3707s  3717s  3775   3776  
0DESIGN              R*8   DTC       (100)
                                    3692s  3719s  3772m  3778a 
0                    L     DUMMY     
                                    3759s  3766m  3768m  3770m 
0BLOGIC              L     EITR      (100)
                                    3707s  3717s  3765m  3775m  3782m  3793m  3797m  3803  
0PARAMS              R*8   FD        (100)
                                    3692s  3733s  3774   3790  
0                    R*8   FERR      
                                    3774m  3777m  3778a 
0PARAMS              R*8   FI        (100)
                                    3692s  3733s  3774   3791   3793   3797  
0                    R*8   FIC       
                                    3790m  3791   3793   3797  
0SCALAR              I     IMAX      
                                    3711s  3766a  3768a  3770a 
0                    I     IND       
                                    3686s  3763   3765   3766   3768   3770   3775   3782   3782   3789   3793   3793   3797  
                                    3797   3799   3799   3803   3803  
0                    I     INDC      
                                    3686s  3762   3762   3793   3794   3794   3795   3795  
0                    I     INDI      
                                    3686s  3764   3764   3767   3772   3772   3772   3772   3772   3772   3774   3774   3778a 
                                    3778   3779   3779   3779   3779   3781   3782   3783   3783   3783   3783   3784   3784  
                                    3785   3786   3787   3790   3791   3792   3793   3797   3797   3798   3798   3801   3801  
                                    3802   3802  
0          d         I     IPASS     (30)
                                    3760s  3761d  3763   3789   3799m  3799   3803m 
0                    R*8   LEH       
                                    3757s  3781m  3782a  3791m  3793a  3797a 
0DESIGN              I     METHC     (100)
                                    3719s  3767   3792  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0127
 R*8    Module:  EXITR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   PD        (100)
                                    3692s  3733s  3783   3783  
0PARAMS              R*8   PEX       (100)
                                    3692s  3733s  3772   3781   3782a  3783   3783m  3784   3784m  3797a  3798   3798m  3801m 
                                    3801   3802m  3802  
0                    R*8   PEXC      
                                    3779m  3781   3782a 
0PARAMS              R*8   POPEN     (100)
                                    3692s  3733s  3762   3793a  3794   3794m  3795   3795m 
0PARAMS              R*8   R         (100)
                                    3692s  3733s  3772   3779  
0BLOGIC              L     RAMPS     
                                    3707s  3717s  3762  
0SCALAR              R*8   S         
                                    3692s  3711s  3774  
0                xf  L     SERCH     
                                    3759s  3782   3793   3797  
0SCALAR              R*8   SQF       
                                    3692s  3711s  3772   3779  
0                xf  L     SSERCH    
                                    3759s  3766   3768   3770  
0PARAMS              R*8   TI        (100)
                                    3692s  3733s  3772   3779  
0BLOGIC              R*8   TIME      
                                    3692s  3717s  3762   3766   3768   3770   3772   3777   3780   3788  
0SCALAR              R*8   TOL       
                                    3692s  3711s  3781   3791  
0                xf  R*8   TRINT     
                                    3778  
0                    R*8   VMCAL     
                                    3778m  3779  
0DESIGN              R*8   VOL       (100)
                                    3692s  3719s  3764   3764m  3772   3779  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0128
 R*8    Module:  EXITR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   ZI        (100)
                                    3692s  3733s  3772   3779  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0129
 R*8    Module:  EXITR 
0  Label    Line   Line Numbers where Referenced
050       3770    3767   
0100      3772    3763   
0200      3785    3769   3771   3776   3780   
0250      3797    3792   
0300      3799    3788   3789   3796   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0130
 R*8    Module:  EXPDR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BH        
                                    3816s  3835s  3902  
0                xs  R*8   BLOCIN    
                                    3891c 
0DESIGN              R*8   BRGL      (100)
                                    3816s  3843s  3900  
0SCALAR              R*8   BT        
                                    3816s  3835s  3885  
0BLOGIC              L     CALCZ     (100)
                                    3831s  3841s  3895  
0DESIGN              R*8   CPG       (100)
                                    3816s  3843s  3885m  3887   3889   3893  
0DESIGN              R*8   CT        (100)
                                    3816s  3843s  3895  
0BLOGIC              L     DESGN     (100)
                                    3831s  3841s  3883   3890m 
0PARAMS              R*8   DH        (100)
                                    3816s  3857s  3893   3899  
0DESIGN              R*8   DHD       (100)
                                    3816s  3843s  3886m  3887   3889  
0DESIGN              R*8   DK        (100)
                                    3816s  3843s  3885   3885   3887   3887  
0PARAMS              R*8   EF        (100)
                                    3816s  3857s  3893   3899  
0DESIGN              R*8   EFD       (100)
                                    3816s  3843s  3886   3889  
0                xs  R*8   EXPDRS    
                                    3892c 
0PARAMS              R*8   FD        (100)
                                    3816s  3857s  3897m  3898   3899  
0PARAMS              R*8   FI        (100)
                                    3816s  3857s  3897  
0DESIGN              R*8   FID       (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0131
 R*8    Module:  EXPDR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3816s  3843s  3886  
0                    R*8   GASHP     
                                    3899m  3900  
0PARAMS              R*8   GHP       (100)
                                    3816s  3857s  3900m  3902  
0DESIGN              R*8   GHPD      (100)
                                    3816s  3843s  3886  
0                    I     IND       
                                    3808s  3883   3884a  3885   3885   3885   3885   3886   3886   3886   3886   3887   3887  
                                    3887   3887   3887   3887   3887   3889   3889   3889   3889   3889   3889   3890   3891a 
                                    3892a  3893   3893   3893   3893   3893   3893   3894   3894   3894   3895   3895   3895  
                                    3895   3895   3895   3896   3896   3896   3896   3896   3897   3897   3898   3898   3898  
                                    3899   3899   3899   3900   3900   3900   3900   3900   3900   3900   3902   3902   3902  
0DESIGN              R*8   PC        (100)
                                    3816s  3843s  3895  
0PARAMS              R*8   PD        (100)
                                    3816s  3857s  3894m  3895   3896  
0PARAMS              R*8   PI        (100)
                                    3816s  3857s  3894  
0PARAMS              R*8   PR        (100)
                                    3816s  3857s  3894  
0DESIGN              R*8   PRD       (100)
                                    3816s  3843s  3887  
0SCALAR              R*8   PY        
                                    3816s  3835s  3902  
0PARAMS              R*8   R         (100)
                                    3816s  3857s  3896  
0DESIGN              R*8   RD        (100)
                                    3816s  3843s  3885  
0PARAMS              R*8   RPM       (100)
                                    3816s  3857s  3900   3900   3902  
0DESIGN              R*8   RPMD      (100)
                                    3816s  3843s  3900   3900  
0SCALAR              R*8   S         
                                    3816s  3835s  3886   3899  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0132
 R*8    Module:  EXPDR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   SETIN     
                                    3884c 
0DESIGN              R*8   SFT       (100)
                                    3816s  3843s  3889m  3893  
0SCALAR              R*8   SQF       
                                    3816s  3835s  3896  
0PARAMS              R*8   TD        (100)
                                    3816s  3857s  3893m  3895   3896  
0DESIGN              R*8   TDD       (100)
                                    3816s  3843s  3889  
0PARAMS              R*8   TI        (100)
                                    3816s  3857s  3893  
0DESIGN              R*8   TID       (100)
                                    3816s  3843s  3887   3889  
0PARAMS              R*8   VD        (100)
                                    3816s  3857s  3896m  3898  
0DESIGN              R*8   WIND      (100)
                                    3816s  3843s  3900  
0                xf  R*8   ZCALC     
                                    3895  
0PARAMS              R*8   ZD        (100)
                                    3816s  3857s  3895m  3896  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0133
 R*8    Module:  EXPDR 
0  Label    Line   Line Numbers where Referenced
0100      3891    3883   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0134
 R*8    Module:  EXPDRS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,IDAT     
                                    3979d 
0DESIGN              R*8   A         (100)
                                    3937s  3992m  3993  
0SCALAR              R*8   BT        
                                    3910s  3929s  3995  
0                    R*8   CCS       
                                    3989m  3992   4001   4002  
0                    R*8   CCSD      (100)
                                    3977s  3986m  3992   4001   4002  
0DESIGN              R*8   CPG       (100)
                                    3910s  3937s  3995m  3997  
0                    R*8   DAT       (1020,5)
                                    3977s  3983a  3992a  4002a 
0PARAMS              R*8   DH        (100)
                                    3910s  3951s  3997m  3999   3999m  4000a 
0DESIGN              R*8   DHD       (100)
                                    3910s  3937s  3987a 
0                xf  R*8   DSQRT     
                                    3984   3986   3987   3989   3993   4000  
0PARAMS              R*8   EF        (100)
                                    3910s  3951s  4002m  4004   4004m 
0DESIGN              R*8   EFD       (100)
                                    3910s  3937s  4002  
0                xs  R*8   EXPMAP    
                                    3983c 
0                xf  R*8   FAMC      
                                    3992   4002  
0DESIGN              R*8   FID       (100)
                                    3910s  3937s  3984  
0                    R*8   FPD       (100)
                                    3977s  3984m  3992  
0                    I     IDAT      (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0135
 R*8    Module:  EXPDRS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    3978s  3980   3982m  3992   4002  
0                    I     IND       
                                    3907s  3978s  3980   3982   3983   3984   3984   3984   3984   3984   3984   3986   3986  
                                    3986   3987   3987   3987   3989   3989   3990   3990   3990   3990   3991   3991   3992  
                                    3992a  3992   3992   3992   3992   3993   3993   3993   3993   3993   3993   3995   3995  
                                    3995   3995   3996   3996   3997   3997   3997   3997   3997   3997   3997   3999   3999  
                                    4000   4000   4001   4001   4002   4002   4002a  4002   4002   4004   4004  
0SCALAR              I     JCON      (10)
                                    3929s  3993  
0                    I     LOC       
                                    3983a  4002  
0DESIGN              I     MAP       (100)
                                    3937s  3983a 
0          d         I     NDAT      
                                    3978s  3979d  3981m  3981   3982   3983  
0SCALAR              I     NSYS      
                                    3929s  3993  
0PARAMS              R*8   PI        (100)
                                    3910s  3951s  3990   3993  
0DESIGN              R*8   PID       (100)
                                    3910s  3937s  3984  
0PARAMS              R*8   PR        (100)
                                    3910s  3951s  3990m  3991   3991m  3992a  3996   3996m  3997  
0PARAMS              R*8   PST       (100)
                                    3910s  3951s  3990   3990  
0PARAMS              R*8   R         (100)
                                    3910s  3951s  3993   3995  
0DESIGN              R*8   RD        (100)
                                    3910s  3937s  3984  
0PARAMS              R*8   RPM       (100)
                                    3910s  3951s  3989   4000  
0DESIGN              R*8   RPMD      (100)
                                    3910s  3937s  3986   3987  
0DESIGN              R*8   SFP       (100)
                                    3910s  3937s  3997  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0136
 R*8    Module:  EXPDRS
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   TCS       
                                    4000m  4002  
0                    R*8   TCSOL     
                                    4001m  4002  
0                    R*8   TCSOLD    (100)
                                    3977s  3987m  4001  
0                xf  R*8   TCSOLT    
                                    4001  
0PARAMS              R*8   TI        (100)
                                    3910s  3951s  3989a  3993   3997  
0DESIGN              R*8   TID       (100)
                                    3910s  3937s  3984   3986a 
0PARAMS              R*8   XK        (100)
                                    3910s  3951s  3995   3995   3997   3997  
0PARAMS              R*8   ZI        (100)
                                    3910s  3951s  3993  
0DESIGN              R*8   ZID       (100)
                                    3910s  3937s  3984  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0137
 R*8    Module:  EXPDRS
0  Label    Line   Line Numbers where Referenced
010       3988    3980   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0138
 R*8    Module:  EXPMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   APNO      
                                    4017  
0            i       R*8   CCSDES    
                                    4012s  4020i  4024   4034  
0            i       R*8   DAT       (1020)
                                    4010s  4012s  4020i  4021   4024m  4024   4025   4027m  4027   4032   4034m  4034   4035  
                                    4036a  4038m  4038   4039m  4039  
0            i       R*8   EFDES     
                                    4012s  4020i  4039  
0            i       R*8   FPDES     
                                    4012s  4020i  4027  
0                    I     I         
                                    4013s  4022m  4024   4024   4025   4027   4027   4029m  4029   4030   4031m  4034   4034  
                                    4035   4036   4038   4038   4039   4039   4041m  4041  
0                    I     IX        
                                    4013s  4026m  4027   4027   4037m  4038   4038   4039   4039  
0                    I     IY        
                                    4013s  4023m  4033m 
0                    I     LOC       
                                    4010s  4013s  4030m  4031   4032  
0                    I     MAPNO     
                                    4010s  4013s  4017   4020  
0                    I     NX        
                                    4013s  4025m  4026   4027   4027   4029   4035m  4037   4039   4039   4041  
0                    I     NY        
                                    4013s  4021m  4023   4032m  4033  
0                sf  R*8   READ      (10,REC=MAPNO)
                                    4017s 
0                    R*8   REC       
                                    4017  
0            i       R*8   TCSDES    
                                    4012s  4020i  4036  
0                    R*8   TCSOL     
                                    4012s  4036m  4038  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0139
 R*8    Module:  EXPMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   TCSOLT    
                                    4014s  4036  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0140
 R*8    Module:  EXPMAP
0  Label    Line   Line Numbers where Referenced
010       4028    4026   
020       4029    4023   
030       4040    4037   
040       4041    4033   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0141
 R*8    Module:  EXPORT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    4128c 
0DESIGN              R*8   CV        (100)
                                    4052s  4079s  4137  
0BLOGIC              L     DESGN     (100)
                                    4067s  4077s  4119   4127m 
0                xf  R*8   DSQRT     
                                    4126  
0PARAMS              R*8   FD        (100)
                                    4052s  4093s  4143m  4148  
0DESIGN              R*8   FDD       (100)
                                    4052s  4079s  4126  
0                    R*8   FEXC      
                                    4137m  4137   4143  
0PARAMS              R*8   FI        (100)
                                    4052s  4093s  4142a  4143  
0DESIGN              R*8   FID       (100)
                                    4052s  4079s  4126  
0                    I     IND       
                                    4046s  4119   4121   4122   4123   4124a  4126   4126   4126   4126   4126   4126   4127  
                                    4128a  4129   4129   4130   4130   4131   4131   4137   4140   4140   4140   4142a  4142  
                                    4143   4143   4147   4147   4147   4147   4147   4148   4148   4148   4149a 
0PARAMS              R*8   PD        (100)
                                    4052s  4093s  4130m  4147  
0PARAMS              R*8   PEX       (100)
                                    4052s  4093s  4129  
0PARAMS              R*8   PI        (100)
                                    4052s  4093s  4129m  4130  
0DESIGN              R*8   PID       (100)
                                    4052s  4079s  4126  
0PARAMS              R*8   PST       (100)
                                    4052s  4093s  4126  
0PARAMS              R*8   R         (100)
                                    4052s  4093s  4147  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0142
 R*8    Module:  EXPORT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   SETIN     
                                    4124c 
0SCALAR              R*8   SQF       
                                    4052s  4071s  4147  
0                xs  R*8   TAUCAL    
                                    4149c 
0PARAMS              R*8   TD        (100)
                                    4052s  4093s  4131m  4140   4147  
0PARAMS              R*8   TI        (100)
                                    4052s  4093s  4131   4140  
0BLOGIC              R*8   TIME      
                                    4052s  4077s  4131  
0PARAMS              R*8   VD        (100)
                                    4052s  4093s  4147m  4148  
0                xs  R*8   VHTXFR    
                                    4142c 
0PARAMS              R*8   VI        (100)
                                    4052s  4093s  4140  
0DESIGN              R*8   VID       (100)
                                    4052s  4079s  4126  
0                    R*8   VX        
                                    4140m  4142a 
0PARAMS              R*8   ZD        (100)
                                    4052s  4093s  4147  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0143
 R*8    Module:  EXPORT
0  Label    Line   Line Numbers where Referenced
0100      4128    4119   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0144
 R*8    Module:  EXTCON
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DMAX1     
                                    4247   4248  
0                xf  R*8   DMIN1     
                                    4245   4246  
0                    I     IND       
                                    4154s  4229   4230   4231   4231   4231   4231   4231   4231   4231   4231   4231   4231  
                                    4234   4234   4234   4235   4235   4236   4237a  4238   4239   4240   4240   4241   4242  
                                    4243   4244   4249   4249a  4250   4250  
0                    I     INDS      
                                    4154s  4230   4240  
0SCALAR              I     INTB      (10)
                                    4179s  4229   4236  
0SCALAR              I     NSYS      
                                    4179s  4229   4236  
0                    R*8   OUT1      
                                    4243m  4245m  4245a  4247m  4247a  4249a 
0                    R*8   OUT2      
                                    4244m  4246m  4246a  4248m  4248a  4250a 
0DYN                 R*8   PBIAS     (100)
                                    4160s  4214s  4244  
0DYN                 R*8   PDEDV     (100)
                                    4160s  4214s  4231   4231   4234   4242  
0DYN                 R*8   PDIDV     (100)
                                    4160s  4214s  4231   4231   4241  
0PARAMS              R*8   PEX       (100)
                                    4160s  4201s  4230   4240a 
0                xf  R*8   PIDC      
                                    4240  
0                xf  R*8   PIDWR     
                                    4237  
0PARAMS              R*8   POPEN     (100)
                                    4160s  4201s  4231   4231   4234   4249m  4250m 
0                    R*8   POUT      
                                    4234m  4240m  4240a  4241   4242  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0145
 R*8    Module:  EXTCON
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   POUT1     
                                    4241m  4243  
0                    R*8   POUT2     
                                    4242m  4244  
0BLOGIC              L     RAMPS     
                                    4175s  4185s  4227  
0PARAMS              R*8   RPM       (100)
                                    4160s  4201s  4229   4236  
0DYN                 R*8   SBIAS     (100)
                                    4160s  4214s  4243  
0DYN                 R*8   SDEDV     (100)
                                    4160s  4214s  4231   4234   4239  
0DYN                 R*8   SDIDV     (100)
                                    4160s  4214s  4231   4231   4231   4238  
0                    R*8   SENV      
                                    4236m  4237a 
0                    R*8   SET       
                                    4235m  4237a 
0PARAMS              R*8   SETP      (100)
                                    4160s  4201s  4229m  4230m  4235   4240a 
0DESIGN              R*8   SMR       (100)
                                    4160s  4187s  4235   4236  
0                    R*8   SOUT      
                                    4231m  4234   4237m  4237a  4238   4239  
0                    R*8   SOUT1     
                                    4238m  4243  
0                    R*8   SOUT2     
                                    4239m  4244  
0BLOGIC              R*8   TIME      
                                    4160s  4185s  4227   4228  
0                xf  R*8   VALVE     
                                    4249   4250  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0146
 R*8    Module:  EXTCON
0  Label    Line   Line Numbers where Referenced
0100      4235    4228   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0147
 R*8    Module:  FAMC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DAT       (1)
                                    4255s  4292s  4299   4302   4306   4308   4312   4314   4328   4334   4336   4337   4337  
                                    4337   4337   4337   4337   4340   4342   4343   4356   4362   4364   4365   4365   4365  
                                    4365   4365   4365   4368   4369   4369   4369  
0                 f  R*8   FAMC      (IND,DAT,XIN$,YIN$) 
                                    4255   4369m  4371m 
0                    I     HI        
                                    4291s  4325m  4326   4327   4331m  4353m  4354   4355   4359m 
0                    I     I1        
                                    4290s  4301m  4307m  4308   4309   4313m  4314   4316   4325   4342   4369   4369  
0                    I     I2        
                                    4290s  4303m  4306   4307   4309m  4312   4313   4343   4344   4353   4369  
0                    I     IY        
                                    4290s  4300m  4305   4310m  4310  
0                    I     K1        
                                    4290s  4316m  4324   4327m  4328   4329   4331   4333m  4334   4334m  4334   4336   4337  
                                    4337   4337   4337   4337   4337   4340  
0                    I     K2        
                                    4290s  4344m  4352   4355m  4356   4357   4359   4361m  4362   4362m  4362   4364   4365  
                                    4365   4365   4365   4365   4365   4368  
0                    I     LO        
                                    4291s  4324m  4326   4327   4329m  4333   4352m  4354   4355   4357m  4361  
0                    I     N1        
                                    4290s  4302m  4303   4308m  4309   4314m  4317   4325   4335   4337   4337   4337   4340  
0                    I     N2        
                                    4290s  4343m  4345   4353   4363   4365   4365   4365   4368  
0                    I     NY        
                                    4290s  4299m  4304   4305   4341  
0                    R*8   XIN       
                                    4292s  4293m  4328   4334   4336   4337   4356   4362   4364   4365  
0                    R*8   XIN$      
                                    4255s  4293  
0                    R*8   YIN       
                                    4292s  4294m  4306   4312   4342   4369  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0148
 R*8    Module:  FAMC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   YIN$      
                                    4255s  4294  
0                    R*8   Z1        
                                    4292s  4337m  4340m  4369   4369   4371  
0                    R*8   Z2        
                                    4292s  4365m  4368m  4369  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0149
 R*8    Module:  FAMC  
0  Label    Line   Line Numbers where Referenced
010       4305    4311   
020       4312    4305   4306   
030       4315    4312   
040       4316    4304   
050       4326    4330   4332   
055       4331    4328   
060       4333    4326   
070       4335    4317   
080       4340    4335   4336   
090       4341    4339   
0100      4354    4358   4360   
0105      4359    4356   
0110      4361    4354   
0120      4363    4345   
0130      4368    4363   4364   
0140      4369    4367   
0150      4371    4341   4342   
0160      4372    4370   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0150
 R*8    Module:  FAMC2 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DAT       (1)
                                    4376s  4402s  4409   4412   4416   4418   4422   4424   4438   4444   4446   4447   4447  
                                    4447   4450   4450   4450   4451   4451   4451   4453   4454   4456   4457   4470   4476  
                                    4478   4479   4479   4479   4482   4482   4482   4483   4483   4483   4485   4486   4487  
                                    4487   4487  
0                    R*8   F1        
                                    4402s  4447m  4448   4448m  4449   4449m  4450   4451  
0                    R*8   F2        
                                    4402s  4479m  4480   4480m  4481   4481m  4482   4483  
0                    R*8   FOUT      
                                    4402s  4487m  4488   4488m  4489   4489m  4490   4491  
0                    I     HI        
                                    4401s  4435m  4436   4437   4441m  4467m  4468   4469   4473m 
0                    I     I1        
                                    4400s  4411m  4417m  4418   4419   4423m  4424   4426   4435   4456   4487   4487  
0                    I     I2        
                                    4400s  4413m  4416   4417   4419m  4422   4423   4457   4458   4467   4487  
0                    I     IY        
                                    4400s  4410m  4415   4420m  4420  
0                    I     K1        
                                    4400s  4426m  4434   4437m  4438   4439   4441   4443m  4444   4444m  4444   4446   4447  
                                    4447   4447   4450   4450   4450   4451   4451   4451   4453   4454  
0                    I     K2        
                                    4400s  4458m  4466   4469m  4470   4471   4473   4475m  4476   4476m  4476   4478   4479  
                                    4479   4479   4482   4482   4482   4483   4483   4483   4485   4486  
0                    I     LO        
                                    4401s  4434m  4436   4437   4439m  4443   4466m  4468   4469   4471m  4475  
0                    I     N1        
                                    4400s  4412m  4413   4418m  4419   4424m  4427   4435   4445   4450   4450   4450   4451  
                                    4451   4451   4451   4451   4451   4453   4454   4454  
0                    I     N2        
                                    4400s  4457m  4459   4467   4477   4482   4482   4482   4483   4483   4483   4483   4483  
                                    4483   4485   4486   4486  
0                    I     NY        
                                    4400s  4409m  4414   4415   4455  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0151
 R*8    Module:  FAMC2 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   W1        
                                    4402s  4451m  4454m  4491   4491   4494  
0                    R*8   W2        
                                    4402s  4483m  4486m  4491  
0                    R*8   WOUT      
                                    4376s  4402s  4491m  4494m 
0                    R*8   XIN       
                                    4402s  4403m  4438   4444   4446   4447   4470   4476   4478   4479  
0                    R*8   XIN$      
                                    4376s  4403  
0                    R*8   YIN       
                                    4402s  4404m  4416   4422   4456   4487  
0                    R*8   YIN$      
                                    4376s  4404  
0                    R*8   Z1        
                                    4402s  4450m  4453m  4490   4490   4493  
0                    R*8   Z2        
                                    4402s  4482m  4485m  4490  
0                    R*8   ZOUT      
                                    4376s  4402s  4490m  4493m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0152
 R*8    Module:  FAMC2 
0  Label    Line   Line Numbers where Referenced
010       4415    4421   
020       4422    4415   4416   
030       4425    4422   
040       4426    4414   
050       4436    4440   4442   
055       4441    4438   
060       4443    4436   
070       4445    4427   
080       4453    4445   4446   
090       4455    4452   
0100      4468    4472   4474   
0105      4473    4470   
0110      4475    4468   
0120      4477    4459   
0130      4485    4477   4478   
0140      4487    4484   
0150      4493    4455   4456   
0160      4495    4492   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0153
 R*8    Module:  FCONTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CIC       
                                    4587m  4588a 
0DYN                 R*8   CLIM      (100)
                                    4505s  4559s  4581  
0DYN                 R*8   CPDD      (100)
                                    4505s  4559s  4577   4583  
0DYN                 R*8   CTDD      (100)
                                    4505s  4559s  4577   4583  
0DYN                 R*8   DIFF      (100)
                                    4505s  4559s  4582m  4583m  4583   4584m  4584   4586   4588a 
0DYN                 R*8   DIFFD     (100)
                                    4505s  4559s  4577   4584  
0                xf  R*8   DMIN1     
                                    4584a 
0                xf  R*8   DSQRT     
                                    4584  
0SCALAR              I     INCO      (10)
                                    4524s  4587  
0                    I     INDC      
                                    4499s  4576   4577   4577   4577   4577   4577   4579   4581   4582   4582   4583   4583  
                                    4583   4583   4584   4584   4584   4586   4586   4588a  4588   4588  
0                    I     INDM      
                                    4499s  4577   4582   4582   4582   4582   4583   4583  
0                    I     INDS      
                                    4499s  4587a  4587   4587   4589   4589a  4589   4589  
0          d         I     N         (100)
                                    4573s  4575d  4576   4579m 
0SCALAR              I     NSYS      
                                    4524s  4587  
0          d         R*8   OC        (100)
                                    4572s  4574d  4577m  4582  
0                    R*8   OUTPUT    
                                    4588m  4589a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0154
 R*8    Module:  FCONTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   PD        (100)
                                    4505s  4546s  4582   4583  
0                xf  R*8   PIDC      
                                    4588  
0PARAMS              R*8   QD        (100)
                                    4505s  4546s  4582  
0DYN                 R*8   QDES      (100)
                                    4505s  4559s  4577  
0                xf  R*8   RANGE     
                                    4587  
0DYN                 R*8   RANGH     (100)
                                    4505s  4559s  4587a  4589a 
0DYN                 R*8   RANGL     (100)
                                    4505s  4559s  4587a  4589a 
0                xf  R*8   RINV      
                                    4589  
0PARAMS              R*8   RPM       (100)
                                    4505s  4546s  4587a 
0PARAMS              R*8   SETP      (100)
                                    4505s  4546s  4586m  4588a  4589m 
0PARAMS              R*8   TD        (100)
                                    4505s  4546s  4582   4583  
0BLOGIC              R*8   TIME      
                                    4505s  4530s  4585  
0PARAMS              R*8   WG        (100)
                                    4505s  4546s  4582  
0DESIGN              R*8   WGD       (100)
                                    4505s  4532s  4577  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0155
 R*8    Module:  FCONTL
0  Label    Line   Line Numbers where Referenced
0100      4580    4576   
0200      4588    4585   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0156
 R*8    Module:  FMUL  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   FIT       (20,100)
                                    4600s  4641s  4672  
0                 f  R*8   FMUL      (IND,XIN) 
                                    4594   4675m 
0                    I     I         
                                    4668s  4670m  4671   4672   4672  
0                    I     IND       
                                    4594s  4671   4672   4672  
0SCALAR              I     NX        (20,100)
                                    4619s  4671   4672  
0                    R*8   SUMQ      
                                    4669m  4672m  4672   4675  
0                    R*8   XIN       (100)
                                    4594s  4667s  4672  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0157
 R*8    Module:  FMUL  
0  Label    Line   Line Numbers where Referenced
010       4674    4670   
020       4673    4671   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0158
 R*8    Module:  FMUL2 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   CPG       (100)
                                    4686s  4713s  4757  
0PARAMS              R*8   FIT       (20,100)
                                    4686s  4727s  4757  
0                 f  R*8   FMUL2     (IND) 
                                    4680   4760m 
0                    I     I         
                                    4753s  4755m  4756   4757   4757   4757  
0                    I     IND       
                                    4680s  4756   4757   4757   4757  
0SCALAR              I     NX        (20,100)
                                    4705s  4756   4757   4757  
0                    R*8   SUMQ      
                                    4754m  4757m  4757   4760  
0PARAMS              R*8   TD        (100)
                                    4686s  4727s  4757  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0159
 R*8    Module:  FMUL2 
0  Label    Line   Line Numbers where Referenced
010       4759    4755   
020       4758    4756   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0160
 R*8    Module:  FPARM 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   FOZ       
                                    4795m  4798m  4799  
0                 f  R*8   FPARM     (LOC1,LOC2,LOC3,PRV,GAMMZ) 
                                    4765   4799m 
0          d         R*8   FPCURH    (45)
                                    4774s  4785d  4794a 
0          d         R*8   FPCURL    (45)
                                    4772s  4775d  4797a 
0          d         R*8   FPCURM    (45)
                                    4773s  4780d  4792a 
0                    R*8   FPGM11    
                                    4797m  4798  
0                    R*8   FPGM14    
                                    4792m  4795   4795   4798   4798  
0                    R*8   FPGM17    
                                    4794m  4795  
0                    R*8   GAMMZ     
                                    4765s  4793   4795   4798  
0                    I     LOC1      
                                    4765s  4797a 
0                    I     LOC2      
                                    4765s  4792a 
0                    I     LOC3      
                                    4765s  4794a 
0                    R*8   PRV       
                                    4765s  4792a  4794a  4797a 
0                xf  R*8   UNIVC     
                                    4792   4794   4797  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0161
 R*8    Module:  FPARM 
0  Label    Line   Line Numbers where Referenced
0100      4797    4793   
0200      4799    4796   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0162
 R*8    Module:  FPR   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DSQRT     
                                    4810  
0                 f  R*8   FPR       (PR) 
                                    4804   4810m  4811m 
0                    R*8   PR        
                                    4804s  4809   4810   4810   4811  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0163
 R*8    Module:  FPR   
0  Label    Line   Line Numbers where Referenced
0100      4811    4809   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0164
 R*8    Module:  FPRM2 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DMIN1     
                                    4843  
0          d         R*8   FPCURH    (43)
                                    4825s  4836d  4845a 
0          d         R*8   FPCURL    (43)
                                    4823s  4826d  4846a 
0          d         R*8   FPCURM    (43)
                                    4824s  4831d  4844a 
0                    R*8   FPR       
                                    4816s  4843m  4843a  4844a  4845a  4846a 
0                 f  R*8   FPRM2     (LOC1,LOC2,LOC3,FPR,GAMMZ) 
                                    4816   4849m 
0                    R*8   GAMMZ     
                                    4816s  4845   4846   4847   4847   4848   4848  
0                    I     LOC1      
                                    4816s  4846a 
0                    I     LOC2      
                                    4816s  4844a 
0                    I     LOC3      
                                    4816s  4845a 
0                    R*8   PRGM11    
                                    4846m  4848  
0                    R*8   PRGM14    
                                    4844m  4847   4847   4848   4848  
0                    R*8   PRGM17    
                                    4845m  4847  
0                    R*8   PRV       
                                    4847m  4848m  4849  
0                xf  R*8   UNIVC     
                                    4844   4845   4846  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0165
 R*8    Module:  FREC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   FISIG     
                                    4929m  4930m  4931  
0PARAMS              R*8   FIT       (20,100)
                                    4860s  4901s  4931  
0                 f  R*8   FREC      (IND) 
                                    4854   4933m 
0                    I     I         
                                    4928m  4930   4931  
0                    I     IND       
                                    4854s  4930   4931  
0SCALAR              I     NX        (20,100)
                                    4879s  4930  
0                    R*8   SUMQ      
                                    4927m  4931m  4931   4933  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0166
 R*8    Module:  FREC  
0  Label    Line   Line Numbers where Referenced
010       4932    4928   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0167
 R*8    Module:  FSUM$S
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   FDT       (20,100)
                                    4944s  4985s  5020  
0PARAMS              R*8   FIT       (20,100)
                                    4944s  4985s  5015  
0                    I     I         
                                    5011s  5014m  5015  
0                    I     IN        
                                    4938s  5013   5016   5021  
0                    I     IND       
                                    4938s  5015   5016   5020   5021  
0                    I     J         
                                    5011s  5019m  5020  
0                    R*8   SUMQ      
                                    5012m  5015m  5015   5016   5020m  5020   5021  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0168
 R*8    Module:  FSUM$S
0  Label    Line   Line Numbers where Referenced
010       5015    5014   
020       5020    5019   
0100      5018    5013   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0169
 R*8    Module:  FVCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   CPDD      (100)
                                    5034s  5088s  5104   5109  
0DYN                 R*8   CTDD      (100)
                                    5034s  5088s  5104   5109  
0DYN                 R*8   DIFF      (100)
                                    5034s  5088s  5108m  5109m  5109   5110m  5110   5112   5113a 
0DYN                 R*8   DIFFD     (100)
                                    5034s  5088s  5104   5110  
0                xf  R*8   DMIN1     
                                    5110a 
0                xf  R*8   DSQRT     
                                    5110  
0                 f  R*8   FVCONT    (INDC,INDM,VIC) 
                                    5026   5114m 
0                    I     INDC      
                                    5026s  5103   5104   5104   5104   5104   5104   5106   5108   5108   5109   5109   5109  
                                    5109   5110   5110   5110   5112   5112   5113a  5113   5113   5114a 
0                    I     INDM      
                                    5026s  5104   5108   5108   5108   5108   5109   5109  
0          d         I     N         (100)
                                    5032s  5102d  5103   5106m 
0          d         R*8   OC        (100)
                                    5031s  5101d  5104m  5108  
0                    R*8   OUT       
                                    5113m  5114a 
0PARAMS              R*8   PD        (100)
                                    5034s  5075s  5108   5109  
0                xf  R*8   PIDC      
                                    5113  
0PARAMS              R*8   QD        (100)
                                    5034s  5075s  5108  
0DYN                 R*8   QDES      (100)
                                    5034s  5088s  5104  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0170
 R*8    Module:  FVCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   SETP      (100)
                                    5034s  5075s  5112m  5113a 
0PARAMS              R*8   TD        (100)
                                    5034s  5075s  5108   5109  
0BLOGIC              R*8   TIME      
                                    5034s  5059s  5111  
0                xf  R*8   VALVE     
                                    5114  
0                    R*8   VIC       
                                    5026s  5113a 
0PARAMS              R*8   WG        (100)
                                    5034s  5075s  5108  
0DESIGN              R*8   WGD       (100)
                                    5034s  5061s  5104  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0171
 R*8    Module:  FVCONT
0  Label    Line   Line Numbers where Referenced
0100      5107    5103   
0200      5113    5111   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0172
 R*8    Module:  GAMMA 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DLOG      
                                    5165   5165  
0                 f  R*8   GAMMA     (PIN,HIN) 
                                    5119   5165m 
0blank#              R*4   H         
                                    5144s  5145s  5149   5157m 
0                    R*8   HIN       
                                    5119s  5149   5157  
0blank#              R*4   P         
                                    5144s  5145s  5146m  5151   5153m  5162m 
0                    R*8   P1        
                                    5152m  5153   5161m  5162   5165  
0                    R*8   P2        
                                    5151m  5152   5159m  5165  
0                xs  R*8   PH        
                                    5158c 
0                    R*8   PIN       
                                    5119s  5146   5159   5161  
0                xs  R*8   PS        
                                    5154c  5163c 
0                xs  R*8   PSL       
                                    5147c 
0                xs  R*8   PT        
                                    5148c 
0blank#              R*4   V         
                                    5144s  5145s  5150   5155   5160   5164  
0                    R*8   V1        
                                    5155m  5164m  5165  
0                    R*8   V2        
                                    5150m  5160m  5165  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0173
 R*8    Module:  GAMMA 
0  Label    Line   Line Numbers where Referenced
05        5157    5149   
010       5165    5156   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0174
 R*8    Module:  GHPITR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     IND       
                                    5170s  5240  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0175
 R*8    Module:  HETXFR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BT        
                                    5251s  5270s  5323  
0DESIGN              R*8   CPG       (100)
                                    5251s  5278s  5323m  5329   5330   5338  
0                    R*8   CPGOUT    
                                    5329m  5330   5330m  5338   5341   5342   5345  
0DESIGN              R*8   DHD       (100)
                                    5251s  5278s  5337   5337  
0                    L     DUMMY     
                                    5318s  5320m  5321m 
0DESIGN              R*8   FC        (100)
                                    5251s  5278s  5333  
0                    L     FCFL      
                                    5318s  5322m  5348m  5349m  5352  
0                    R*8   FCIN      
                                    5333m  5335a 
0PARAMS              R*8   FD        (100)
                                    5251s  5292s  5331   5332  
0PARAMS              R*8   FI        (100)
                                    5251s  5292s  5328  
0                    R*8   FIN       
                                    5328m  5335a  5337   5338  
0                    R*8   FOUT      
                                    5331m  5332m  5335a  5338  
0                    R*8   HT        
                                    5341m  5342  
0SCALAR              I     IMAX      
                                    5270s  5320a  5321a 
0                    I     IND       
                                    5245s  5319   5323   5323   5323   5323   5324   5324   5325   5325   5326   5327   5328  
                                    5329   5330   5331   5332   5333   5334   5334   5335a  5337   5337   5337   5338   5338  
                                    5341a  5342   5343   5343   5344   5344   5345   5345   5346   5349   5350   5350   5351  
                                    5351   5353   5353   5354   5354  
0                    R*8   LEH       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0176
 R*8    Module:  HETXFR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5316s  5346m  5347m  5348a  5349a 
0                    R*8   OMASS     
                                    5324m  5325m  5341   5342   5345  
0DESIGN              R*8   PFLO      (100)
                                    5251s  5278s  5337  
0                xf  R*8   QCAL      
                                    5335  
0                    R*8   QERR      
                                    5338m  5339m  5339   5340m  5340   5341a  5347   5348  
0                    R*8   QKNO      
                                    5336m  5337m  5338  
0                    R*8   QL        
                                    5335m  5338  
0PARAMS              R*8   R         (100)
                                    5251s  5292s  5323  
0SCALAR              R*8   S         
                                    5251s  5270s  5328   5331   5332   5333   5339   5339  
0                xf  L     SERCH     
                                    5318s  5348   5349  
0                xf  L     SSERCH    
                                    5318s  5320   5321  
0DESIGN              R*8   TCI       (100)
                                    5251s  5278s  5334   5343   5344   5350   5350  
0PARAMS              R*8   TD        (100)
                                    5251s  5292s  5327   5342m  5343   5344m  5345   5346   5349a  5353   5354m 
0DESIGN              R*8   TDD       (100)
                                    5251s  5278s  5326  
0                    R*8   THT       
                                    5326m  5327m  5334   5334m  5335a  5338   5341   5346   5348a  5349a  5350   5350m  5351  
                                    5351m 
0PARAMS              R*8   TI        (100)
                                    5251s  5292s  5334   5338   5351   5351  
0BLOGIC              R*8   TIME      
                                    5251s  5276s  5320   5321   5324   5326   5327   5332   5340   5347   5348   5349   5354  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0177
 R*8    Module:  HETXFR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   TIMR      (2,2700)
                                    5251s  5305s  5353m  5354  
0DYN                 R*8   TINT      (2,100)
                                    5251s  5305s  5325   5325   5345m 
0SCALAR              R*8   TOL       
                                    5251s  5270s  5346   5347  
0                xf  R*8   TRINT     
                                    5341  
0DESIGN              R*8   U         (100)
                                    5251s  5278s  5319  
0PARAMS              R*8   VI        (100)
                                    5251s  5292s  5324  
0DESIGN              R*8   VOL       (100)
                                    5251s  5278s  5324  
0PARAMS              R*8   XK        (100)
                                    5251s  5292s  5323   5323  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0178
 R*8    Module:  HETXFR
0  Label    Line   Line Numbers where Referenced
0100      5335    5352   
0110      5346    5343   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0179
 I      Module:  INCAL 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    L     DUMMY     
                                    5432s  5438m  5439m 
0BLOGIC              L     EITR      (100)
                                    5380s  5390s  5445m  5446m  5447  
0                    R*8   FERR      
                                    5442m  5443   5445a 
0PARAMS              R*8   FOLD      (100)
                                    5365s  5406s  5442  
0PARAMS              R*8   FOLI      (100)
                                    5365s  5406s  5442  
0SCALAR              I     IMAX      
                                    5384s  5438a  5439a 
0                    I     IND       
                                    5359s  5436   5438   5439   5440   5445   5445   5446   5446   5447   5447  
0                    I     INDI      
                                    5359s  5435   5442   5442   5444   5446  
0                    I     INDO      
                                    5359s  5437   5444   5445   5446  
0          d         I     IPASS     (30)
                                    5433s  5434d  5436   5440m  5447m 
0                    R*8   LEH       
                                    5430s  5443m  5444m  5445a  5446a 
0PARAMS              R*8   PD        (100)
                                    5365s  5406s  5444   5446a 
0SCALAR              R*8   PP        (10)
                                    5365s  5384s  5437   5444   5445a  5446a 
0                    R*8   PTURB     
                                    5437m  5438a  5439a 
0                xf  L     SERCH     
                                    5432s  5445   5446  
0                xf  L     SSERCH    
                                    5432s  5438   5439  
0BLOGIC              R*8   TIME      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0180
 I      Module:  INCAL 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5365s  5390s  5438   5439   5444   5445   5446  
0SCALAR              R*8   TOL       
                                    5365s  5384s  5443   5444  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0181
 I      Module:  INCAL 
0  Label    Line   Line Numbers where Referenced
0100      5442    5436   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0182
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    ?               
                                    5526  
0                    ?               
                                    5526   5526   5526   5526   5526   5526   5526   5526   5526   5526   5526   5526   5526  
                                    5526   5526   5526   5526   5526   5526   5526   5526   5526   5526   5526  
0                    ?      CKP      
                                    5526  
0                    ?      CKPP     
                                    5526  
0                    ?      CKPRN    
                                    5526  
0                    ?      CLIM     
                                    5526  
0                    ?      CPID     
                                    5526  
0                    ?      CTDD     
                                    5526  
0                    ?      CTID     
                                    5526  
0                    ?      DELP     
                                    5526  
0                    ?      DERT     
                                    5526  
0                    ?      DIFF     
                                    5526  
0                    ?      DIFFD    
                                    5526  
0                    ?      ERR      
                                    5526  
0                    ?      FCFD     
                                    5526  
0                    ?      FCFI     
                                    5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0183
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    ?      INCO     
                                    5526  
0                    ?      NPART    
                                    5526  
0                    ?      PAREA    
                                    5526  
0                    ?      PBIAS    
                                    5526  
0                    ?      PDEDV    
                                    5526  
0                    ?      PDIDV    
                                    5526  
0                    ?      PIDI     
                                    5526  
0                    ?      PIDO     
                                    5526  
0                    ?      PROP     
                                    5526  
0                    ?      QDES     
                                    5526  
0                    ?      RANGH    
                                    5526  
0                    ?      RANGL    
                                    5526  
0                    ?      RATIO    
                                    5526  
0                    ?      REST     
                                    5526  
0                    ?      SBIAS    
                                    5526  
0                    ?      SDEDV    
                                    5526  
0                    ?      SDIDV    
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0184
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5526  
0                    ?      SENS     
                                    5526  
0                    ?      SETP     
                                    5526  
0                    ?      TIMR     
                                    5526  
0                    ?      TINT     
                                    5526  
0                    ?      UKP      
                                    5526  
0                    ?      XP       
                                    5526  
0                    ?      XT       
                                    5526  
0                    ?     ,         
                                    5526  
0                    ?     .0027     
                                    5526  
0                    ?     .004      
                                    5526  
0                    ?     0         
                                    5526  
0                    ?     0013      
                                    5526  
0                    ?     008       
                                    5526  
0                    ?     010       
                                    5526  
0                    ?     014       
                                    5526  
0                    ?     016       
                                    5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0185
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    ?     020       
                                    5526  
0                    ?     028       
                                    5526  
0DESIGN              N     A         (100)
                                    5485s  5526  
0                    N     AMEL      
                                    5526  
0SCALAR              N     B         
                                    5458s  5477s  5526  
0BLOGIC              N     BACK      
                                    5473s  5483s  5526  
0SCALAR              N     BG        
                                    5458s  5477s  5526  
0SCALAR              N     BH        
                                    5458s  5477s  5526  
0DYN                 N     BIAS      (100)
                                    5458s  5512s  5526   5526  
0DESIGN              N     BRGL      (100)
                                    5458s  5485s  5526   5526  
0SCALAR              N     BT        
                                    5458s  5477s  5526  
0BLOGIC              N     CALCZ     (100)
                                    5473s  5483s  5526  
0BLOGIC              N     CHECK     
                                    5473s  5483s  5526  
0DYN                 N     CKP       (100)
                                    5458s  5512s  5526  
0DYN                 N     CKPP      (100)
                                    5458s  5512s  5526  
0DYN                 N     CKPRNT    (100)
                                    5458s  5512s  5526  
0DYN                 N     CLIM      (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0186
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5458s  5512s  5526  
0BLOGIC              N     CONTRL    (20)
                                    5473s  5483s  5526  
0DESIGN              N     CPC       (100)
                                    5458s  5485s  5526  
0DYN                 N     CPDD      (100)
                                    5458s  5512s  5526   5526  
0DESIGN              N     CPG       (100)
                                    5458s  5485s  5526  
0DYN                 N     CPID      (100)
                                    5458s  5512s  5526  
0DYN                 N     CPPRNT    (100)
                                    5458s  5512s  5526   5526  
0DESIGN              N     CT        (100)
                                    5458s  5485s  5526  
0DYN                 N     CTDD      (100)
                                    5458s  5512s  5526  
0DYN                 N     CTID      (100)
                                    5458s  5512s  5526  
0TITLES              N     CURDAT    
                                    5476s  5481s  5526  
0TITLES              N     CURTIM    
                                    5476s  5481s  5526  
0DESIGN              N     CV        (100)
                                    5458s  5485s  5526  
0PARAMS              N     DELP      (100)
                                    5458s  5499s  5526  
0DYN                 N     DERT      (100)
                                    5458s  5512s  5526  
0BLOGIC              N     DESGN     (100)
                                    5473s  5483s  5526  
0DESIGN              N     DFPR      (100)
                                    5458s  5485s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0187
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              N     DH        (100)
                                    5458s  5499s  5526  
0DESIGN              N     DHD       (100)
                                    5458s  5485s  5526  
0DYN                 N     DIFF      (100)
                                    5458s  5512s  5526  
0DYN                 N     DIFFD     (100)
                                    5458s  5512s  5526  
0DESIGN              N     DK        (100)
                                    5458s  5485s  5526  
0DESIGN              N     DL        (100)
                                    5458s  5485s  5526  
0DESIGN              N     DLPD      (100)
                                    5458s  5485s  5526  
0DESIGN              N     DOTN      (10)
                                    5458s  5485s  5526  
0DESIGN              N     DPDC      (100)
                                    5458s  5485s  5526  
0SCALAR              N     DQIN      
                                    5458s  5477s  5526  
0DESIGN              N     DTC       (100)
                                    5458s  5485s  5526  
0PARAMS              N     EF        (100)
                                    5458s  5499s  5526  
0DESIGN              N     EFD       (100)
                                    5458s  5485s  5526  
0BLOGIC              N     EITR      (100)
                                    5473s  5483s  5526  
0DYN                 N     ERR       (100)
                                    5458s  5512s  5526  
0DYN                 N     ERSP      (100)
                                    5458s  5512s  5526   5526  
0BLOGIC              N     EXTRAC    (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0188
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5473s  5483s  5526  
0DESIGN              N     FC        (100)
                                    5458s  5485s  5526  
0                    N     FCFD      
                                    5526  
0                    N     FCFI      
                                    5526  
0PARAMS              N     FD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     FDD       (100)
                                    5458s  5485s  5526  
0PARAMS              N     FDT       (20,100)
                                    5458s  5499s  5526  
0PARAMS              N     FEX       (100)
                                    5458s  5499s  5526  
0PARAMS              N     FGES      (10)
                                    5458s  5499s  5526  
0PARAMS              N     FI        (100)
                                    5458s  5499s  5526  
0PARAMS              N     FI2       (20)
                                    5458s  5499s  5526  
0DESIGN              N     FID       (100)
                                    5458s  5485s  5526  
0PARAMS              N     FIT       (20,100)
                                    5458s  5499s  5526  
0PARAMS              N     FOLD      (100)
                                    5458s  5499s  5526  
0PARAMS              N     FOLI      (100)
                                    5458s  5499s  5526  
0BLOGIC              N     FRONT     
                                    5473s  5483s  5526  
0SCALAR              N     GC        
                                    5458s  5477s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0189
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              N     GHP       (100)
                                    5458s  5499s  5526  
0DESIGN              N     GHPD      (100)
                                    5458s  5485s  5526  
0PARAMS              N     HD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     HDD       (100)
                                    5458s  5485s  5526  
0BLOGIC              N     HPITR     (10)
                                    5473s  5483s  5526  
0TITLES              N     ICONFG    (100)
                                    5481s  5526  
0TITLES              N     ICONT     (100)
                                    5481s  5526  
0SCALAR              N     IMAX      
                                    5477s  5526  
0SCALAR              N     INCO      (10)
                                    5477s  5526  
0SCALAR              N     INTB      (10)
                                    5477s  5526  
0SCALAR              N     IOL       
                                    5477s  5526  
0TITLES              N     IPAGE     
                                    5481s  5526  
0SCALAR              N     JCON      (10)
                                    5477s  5526  
0TITLES              N     LCONT     (100)
                                    5481s  5526  
0TITLES              N     LNCNT     
                                    5481s  5526  
0DESIGN              N     MAP       (100)
                                    5485s  5526  
0DESIGN              N     METHC     (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0190
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5485s  5526  
0                    I     NAMEL     
                                    5546  
0SCALAR              N     NBYP      
                                    5477s  5526  
0SCALAR              N     NCO       (10)
                                    5477s  5526  
0TITLES              N     NCONT     
                                    5481s  5526  
0SCALAR              N     NIT       (10)
                                    5477s  5526  
0TITLES              N     NPART     
                                    5481s  5526  
0SCALAR              N     NSYS      
                                    5477s  5526  
0SCALAR              N     NTB       (10)
                                    5477s  5526  
0SCALAR              N     NX        (20,100)
                                    5477s  5526  
0DYN                 N     PAREAC    (100)
                                    5458s  5512s  5526  
0DYN                 N     PBIAS     (100)
                                    5458s  5512s  5526  
0DESIGN              N     PC        (100)
                                    5458s  5485s  5526  
0PARAMS              N     PD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     PDD       (100)
                                    5458s  5485s  5526  
0DYN                 N     PDEDV     (100)
                                    5458s  5512s  5526  
0DYN                 N     PDIDV     (100)
                                    5458s  5512s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0191
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              N     PEX       (100)
                                    5458s  5499s  5526  
0DESIGN              N     PFLO      (100)
                                    5458s  5485s  5526  
0PARAMS              N     PI        (100)
                                    5458s  5499s  5526  
0DESIGN              N     PID       (100)
                                    5458s  5485s  5526  
0DYN                 N     PIDI      (100)
                                    5458s  5512s  5526  
0DYN                 N     PIDO      (100)
                                    5458s  5512s  5526  
0PARAMS              N     POPEN     (100)
                                    5458s  5499s  5526   5526  
0SCALAR              N     PP        (10)
                                    5458s  5477s  5526  
0PARAMS              N     PR        (100)
                                    5458s  5499s  5526  
0DESIGN              N     PRD       (100)
                                    5458s  5485s  5526  
0DYN                 N     PROP      (100)
                                    5458s  5512s  5526  
0PARAMS              N     PST       (100)
                                    5458s  5499s  5526  
0SCALAR              N     PY        
                                    5458s  5477s  5526  
0PARAMS              N     QD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     QDD       (100)
                                    5458s  5485s  5526  
0DYN                 N     QDES      (100)
                                    5458s  5512s  5526  
0PARAMS              N     QI        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0192
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5458s  5499s  5526  
0DESIGN              N     QID       (100)
                                    5458s  5485s  5526  
0PARAMS              N     QOL       (100)
                                    5458s  5499s  5526  
0DESIGN              N     QSGD      (100)
                                    5458s  5485s  5526  
0PARAMS              N     QSSG      (100)
                                    5458s  5499s  5526  
0PARAMS              N     QSST      (100)
                                    5458s  5499s  5526  
0DESIGN              N     QSTD      (100)
                                    5458s  5485s  5526  
0PARAMS              N     R         (100)
                                    5458s  5499s  5526  
0BLOGIC              N     RAMPS     
                                    5473s  5483s  5526  
0DYN                 N     RANGH     (100)
                                    5458s  5512s  5526  
0DYN                 N     RANGL     (100)
                                    5458s  5512s  5526  
0DYN                 N     RATIO     (100)
                                    5458s  5512s  5526  
0DESIGN              N     RD        (100)
                                    5458s  5485s  5526  
0DYN                 N     REST      (100)
                                    5458s  5512s  5526  
0PARAMS              N     RPM       (100)
                                    5458s  5499s  5526  
0DESIGN              N     RPMD      (100)
                                    5458s  5485s  5526  
0SCALAR              N     S         
                                    5458s  5477s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0193
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 N     SBIAS     (100)
                                    5458s  5512s  5526  
0DYN                 N     SDEDV     (100)
                                    5458s  5512s  5526  
0DYN                 N     SDIDV     (100)
                                    5458s  5512s  5526  
0DYN                 N     SENS      (100)
                                    5458s  5512s  5526  
0PARAMS              N     SETP      (100)
                                    5458s  5499s  5526  
0DESIGN              N     SFP       (100)
                                    5458s  5485s  5526  
0DESIGN              N     SFT       (100)
                                    5458s  5485s  5526  
0SCALAR              N     SHINER    (10)
                                    5458s  5477s  5526  
0PARAMS              N     SMG       (100)
                                    5458s  5499s  5526  
0DESIGN              N     SMR       (100)
                                    5458s  5485s  5526  
0SCALAR              N     SPCON     
                                    5458s  5477s  5526  
0BLOGIC              N     SPEED     (10)
                                    5473s  5483s  5526  
0SCALAR              N     SQF       
                                    5458s  5477s  5526  
0PARAMS              N     SR        (100)
                                    5458s  5499s  5526  
0PARAMS              N     SVA       (100)
                                    5458s  5499s  5526  
0SCALAR              N     T         
                                    5458s  5477s  5526  
0DYN                 N     TAUD      (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0194
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5458s  5512s  5526   5526  
0PARAMS              N     TAUF      (100)
                                    5458s  5499s  5526   5526  
0DESIGN              N     TAUV      (100)
                                    5458s  5485s  5526  
0DESIGN              N     TCI       (100)
                                    5458s  5485s  5526  
0DESIGN              N     TCLOSE    (100)
                                    5458s  5485s  5526  
0PARAMS              N     TD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     TDD       (100)
                                    5458s  5485s  5526  
0PARAMS              N     TI        (100)
                                    5458s  5499s  5526  
0DESIGN              N     TID       (100)
                                    5458s  5485s  5526  
0BLOGIC              N     TIME      
                                    5458s  5483s  5526  
0DYN                 N     TIMR      (2,2700)
                                    5458s  5512s  5526  
0DYN                 N     TINT      (2,100)
                                    5458s  5512s  5526  
0SCALAR              N     TOL       
                                    5458s  5477s  5526  
0DESIGN              N     TOPEN     (100)
                                    5458s  5485s  5526  
0PARAMS              N     TOR       (100)
                                    5458s  5499s  5526  
0PARAMS              N     TR        (100)
                                    5458s  5499s  5526  
0BLOGIC              N     TRACER    (110)
                                    5473s  5483s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0195
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              N     TRD       (100)
                                    5458s  5485s  5526  
0DESIGN              N     TSR       (100)
                                    5458s  5485s  5526  
0DESIGN              N     U         (100)
                                    5458s  5485s  5526  
0DYN                 N     UKP       (100)
                                    5458s  5512s  5526  
0DYN                 N     UPPRNT    (100)
                                    5458s  5512s  5526   5526  
0PARAMS              N     VCUTI     (100,10)
                                    5458s  5499s  5526  
0PARAMS              N     VCUTO     (100,10)
                                    5458s  5499s  5526  
0PARAMS              N     VD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     VDD       (100)
                                    5458s  5485s  5526  
0DESIGN              N     VFID      (20)
                                    5458s  5485s  5526   5526  
0PARAMS              N     VI        (100)
                                    5458s  5499s  5526  
0DESIGN              N     VID       (100)
                                    5458s  5485s  5526  
0DESIGN              N     VK        (20)
                                    5458s  5485s  5526   5526  
0DESIGN              N     VMW       (20)
                                    5458s  5485s  5526   5526  
0DESIGN              N     VOL       (100)
                                    5458s  5485s  5526  
0DESIGN              N     VPDD      (20)
                                    5458s  5485s  5526   5526  
0PARAMS              N     VPFLO     (100,10)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0196
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5458s  5499s  5526  
0DESIGN              N     VPID      (20)
                                    5458s  5485s  5526   5526  
0PARAMS              N     VR        (100)
                                    5458s  5499s  5526  
0DESIGN              N     VRD       (100)
                                    5458s  5485s  5526  
0DESIGN              N     VTID      (20)
                                    5458s  5485s  5526   5526  
0PARAMS              N     WG        (100)
                                    5458s  5499s  5526  
0BLOGIC              N     WGCHG     (110)
                                    5473s  5483s  5526  
0DESIGN              N     WGD       (100)
                                    5458s  5485s  5526  
0DESIGN              N     WIND      (100)
                                    5458s  5485s  5526   5526  
0PARAMS              N     XK        (100)
                                    5458s  5499s  5526  
0PARAMS              N     XNDOT     
                                    5458s  5499s  5526  
0DYN                 N     XP        (2,100)
                                    5458s  5512s  5526  
0DESIGN              N     XSTG      (100)
                                    5458s  5485s  5526  
0DYN                 N     XT        (2,2700)
                                    5458s  5512s  5526  
0PARAMS              N     ZD        (100)
                                    5458s  5499s  5526  
0DESIGN              N     ZDD       (100)
                                    5458s  5485s  5526  
0PARAMS              N     ZI        (100)
                                    5458s  5499s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0197
 I      Module:  INPUT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              N     ZID       (100)
                                    5458s  5485s  5526  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0198
 I      Module:  INTVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    5630c 
0BLOGIC              L     CALCZ     (100)
                                    5573s  5583s  5645  
0DESIGN              R*8   CT        (100)
                                    5558s  5585s  5645  
0BLOGIC              L     DESGN     (100)
                                    5573s  5583s  5627   5629m 
0                xf  R*8   DMAX1     
                                    5633  
0                    L     DUMMY     
                                    5556s  5639m 
0                    L     FCFL      
                                    5556s  5632m  5656m  5658  
0PARAMS              R*8   FD        (100)
                                    5558s  5599s  5641m  5650   5659  
0                    R*8   FERR      
                                    5650m  5651m  5652a 
0PARAMS              R*8   FGES      (10)
                                    5558s  5599s  5633   5640m  5641  
0PARAMS              R*8   FI        (100)
                                    5558s  5599s  5646m  5650  
0PARAMS              R*8   FOLD      (100)
                                    5558s  5599s  5634  
0PARAMS              R*8   FOLI      (100)
                                    5558s  5599s  5633m  5634m  5640   5643a  5644a  5646   5649  
0FSUM$C              R*8   FSUM      (100,2)
                                    5558s  5621s  5633   5640   5646  
0SCALAR              I     IMAX      
                                    5577s  5639a 
0                    I     IND       
                                    5551s  5627   5628a  5629   5630a  5631   5631   5633   5633   5634   5634   5635   5635  
                                    5636   5636   5637   5637   5637   5637   5638   5640   5640   5641   5642   5642   5642  
                                    5642   5642   5643a  5643   5643   5644a  5644   5644   5645   5645   5645   5645   5645  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0199
 I      Module:  INTVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5645   5646   5646   5646   5647   5647   5647   5647   5647   5647   5649   5649   5649  
                                    5650   5650   5652a  5652   5654   5654   5654   5654   5655   5656   5657   5657   5659  
                                    5659   5659  
0                    R*8   LEH       
                                    5623s  5655m  5656a 
0                xs  I     MOLWT     
                                    5643c 
0SCALAR              I     NSYS      
                                    5577s  5633   5640   5641  
0DESIGN              R*8   PC        (100)
                                    5558s  5585s  5645  
0PARAMS              R*8   PD        (100)
                                    5558s  5599s  5636m  5637   5637m  5638   5642   5645   5647   5655   5656a  5657   5657m 
0                    R*8   PEXC      
                                    5654m  5655   5656a 
0PARAMS              R*8   PI        (100)
                                    5558s  5599s  5636  
0PARAMS              R*8   PST       (100)
                                    5558s  5599s  5637   5637  
0                    R*8   PTURB     
                                    5638m  5639a 
0PARAMS              R*8   R         (100)
                                    5558s  5599s  5642   5647   5654  
0SCALAR              R*8   S         
                                    5558s  5577s  5650  
0                xf  L     SERCH     
                                    5556s  5656  
0                xs  R*8   SETIN     
                                    5628c 
0SCALAR              R*8   SQF       
                                    5558s  5577s  5642   5647   5654  
0                xf  L     SSERCH    
                                    5556s  5639  
0PARAMS              R*8   TD        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0200
 I      Module:  INTVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5558s  5599s  5635m  5642   5645   5647   5654  
0PARAMS              R*8   TI        (100)
                                    5558s  5599s  5635  
0BLOGIC              R*8   TIME      
                                    5558s  5583s  5633   5634   5635   5636   5637   5640   5647   5651   5653  
0SCALAR              R*8   TOL       
                                    5558s  5577s  5655  
0                xf  R*8   TRINT     
                                    5652  
0PARAMS              R*8   VD        (100)
                                    5558s  5599s  5642m  5643a  5644a  5659  
0                xs  R*8   VHTXFR    
                                    5644c 
0PARAMS              R*8   VI        (100)
                                    5558s  5599s  5649  
0                    R*8   VMCAL     
                                    5652m  5654  
0          d         R*8   VMIC      (100)
                                    5625s  5626d  5647m  5652a 
0DESIGN              R*8   VOL       (100)
                                    5558s  5585s  5631   5631m  5647   5654  
0                xf  R*8   ZCALC     
                                    5645  
0PARAMS              R*8   ZD        (100)
                                    5558s  5599s  5642   5645m  5647   5654  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0201
 I      Module:  INTVOL
0  Label    Line   Line Numbers where Referenced
0100      5630    5627   
0200      5646    5658   
0300      5659    5653   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0202
 I      Module:  INVOLD
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    5746c 
0                xf  R*8   DABS      
                                    5749a 
0BLOGIC              L     DESGN     (100)
                                    5688s  5698s  5741   5745m 
0                xf  R*8   DMAX1     
                                    5749  
0DESIGN              R*8   DTC       (100)
                                    5673s  5700s  5758m  5765a 
0                    L     DUMMY     
                                    5740s  5752m 
0                xs  R*8   DVALV     
                                    5744c  5756c 
0                    L     FCFL      
                                    5740s  5747m  5769m  5770  
0PARAMS              R*8   FD        (100)
                                    5673s  5714s  5761   5763m  5764   5775  
0                    R*8   FERR      
                                    5761m  5764m  5765a  5776  
0PARAMS              R*8   FGES      (10)
                                    5673s  5714s  5757m  5763  
0PARAMS              R*8   FI        (100)
                                    5673s  5714s  5744a  5756a  5757   5760   5761   5764  
0FSUM$C              R*8   FSUM      (100,2)
                                    5673s  5736s  5757   5763  
0SCALAR              I     IMAX      
                                    5692s  5752a 
0                    I     IND       
                                    5664s  5741   5742a  5743   5743   5744a  5744   5744   5744   5745   5746a  5748   5749  
                                    5750   5750   5750   5751   5751   5751   5753   5753   5753   5754   5754   5755   5755  
                                    5756a  5756   5756   5756   5757   5757   5758   5758   5758   5758   5758   5758   5760  
                                    5760   5760   5761   5761   5763   5763   5764   5764   5765a  5765   5767   5767   5767  
                                    5767   5768   5769   5771   5772   5772   5772   5773   5773   5773   5774   5774   5774  
                                    5774   5774   5775   5775   5775   5776   5776   5776   5776   5776  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0203
 I      Module:  INVOLD
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     INDC      
                                    5664s  5744a  5756a 
0SCALAR              I     JCON      (10)
                                    5692s  5761   5762  
0                    R*8   LEH       
                                    5738s  5768m  5769a 
0SCALAR              I     NSYS      
                                    5692s  5757   5761   5762   5763  
0PARAMS              R*8   PD        (100)
                                    5673s  5714s  5743m  5748   5753   5758   5768   5769a  5774  
0DESIGN              R*8   PDD       (100)
                                    5673s  5700s  5743  
0                    R*8   PEXC      
                                    5767m  5768   5769a 
0PARAMS              R*8   PI        (100)
                                    5673s  5714s  5744a  5753   5756a 
0PARAMS              R*8   PR        (100)
                                    5673s  5714s  5753m  5754   5754m  5755   5755m 
0                    R*8   PTURB     
                                    5748m  5749m  5752a 
0PARAMS              R*8   R         (100)
                                    5673s  5714s  5758   5767   5774   5776  
0SCALAR              R*8   S         
                                    5673s  5692s  5761   5764  
0                xf  L     SERCH     
                                    5740s  5769  
0                xs  R*8   SETIN     
                                    5742c 
0SCALAR              R*8   SQF       
                                    5673s  5692s  5758   5767   5774   5776  
0                xf  L     SSERCH    
                                    5740s  5752  
0SCALAR              R*8   T         
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0204
 I      Module:  INVOLD
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5673s  5692s  5749  
0PARAMS              R*8   TAUF      (100)
                                    5673s  5714s  5749  
0PARAMS              R*8   TD        (100)
                                    5673s  5714s  5750   5750m  5751m  5758   5767   5772   5773m  5774   5776  
0PARAMS              R*8   TI        (100)
                                    5673s  5714s  5744a  5750   5751   5756a 
0BLOGIC              R*8   TIME      
                                    5673s  5698s  5749   5757   5758   5766   5773  
0DYN                 R*8   TIMR      (2,2700)
                                    5673s  5727s  5772m  5773  
0SCALAR              R*8   TOL       
                                    5673s  5692s  5768  
0                xf  R*8   TRINT     
                                    5765  
0DESIGN              R*8   U         (100)
                                    5673s  5700s  5751   5771   5772   5773  
0PARAMS              R*8   VD        (100)
                                    5673s  5714s  5774m  5775  
0PARAMS              R*8   VI        (100)
                                    5673s  5714s  5760  
0                    R*8   VMCAL     
                                    5765m  5767  
0DESIGN              R*8   VOL       (100)
                                    5673s  5700s  5758   5767   5776  
0                xs  R*8   XHTVAR    
                                    5771c 
0PARAMS              R*8   ZD        (100)
                                    5673s  5714s  5758   5767   5774   5776  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0205
 I      Module:  INVOLD
0  Label    Line   Line Numbers where Referenced
0100      5746    5741   
0200      5753    5770   
0300      5771    5762   5766   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0206
 I      Module:  INVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   ACF       
                                    5880m  5881a 
0                xs  R*8   BLOCIN    
                                    5860c 
0BLOGIC              L     CALCZ     (100)
                                    5803s  5813s  5882   5894  
0DESIGN              R*8   CT        (100)
                                    5788s  5815s  5881a  5882   5894  
0DESIGN              R*8   CV        (100)
                                    5788s  5815s  5875   5884   5897  
0PARAMS              R*8   DELP      (100)
                                    5788s  5829s  5893m  5895   5895m  5897  
0BLOGIC              L     DESGN     (100)
                                    5803s  5813s  5857   5859m 
0                xf  R*8   DMAX1     
                                    5872  
0DESIGN              R*8   DPDC      (100)
                                    5788s  5815s  5884   5897  
0                xf  R*8   DSQRT     
                                    5897  
0                    L     DUMMY     
                                    5786s  5869m  5870m 
0                    L     FCFL      
                                    5786s  5863m  5911m  5913   5916m  5917  
0PARAMS              R*8   FD        (100)
                                    5788s  5829s  5889m  5903   5920  
0                    R*8   FERR      
                                    5903m  5904m  5905a 
0PARAMS              R*8   FEX       (100)
                                    5788s  5829s  5874  
0PARAMS              R*8   FGES      (10)
                                    5788s  5829s  5872   5878m  5887m  5888   5888m  5889  
0PARAMS              R*8   FI        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0207
 I      Module:  INVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5788s  5829s  5899m  5903  
0PARAMS              R*8   FOLI      (100)
                                    5788s  5829s  5872m  5874m  5875m  5878   5884   5884   5887   5891a  5892a  5897m  5899  
                                    5902  
0FSUM$C              R*8   FSUM      (100,2)
                                    5788s  5851s  5872   5878   5887   5899  
0SCALAR              I     IMAX      
                                    5807s  5869a  5870a 
0                    I     IND       
                                    5781s  5857   5858a  5859   5860a  5862   5862   5864   5864   5865   5865   5866   5866  
                                    5866   5866   5867   5872   5872   5874   5874   5875   5875   5878   5878   5881   5881  
                                    5881   5881   5882   5882   5882   5882   5882   5882   5883   5883   5883   5883   5883  
                                    5884   5884   5884   5884   5884   5884   5884   5886   5886   5887   5887   5889   5890  
                                    5890   5890   5890   5890   5891a  5891   5891   5892a  5892   5892   5893   5893   5893  
                                    5894   5894   5894   5894   5894   5894   5895   5895   5897   5897   5897   5897   5897  
                                    5899   5899   5899   5900   5900   5900   5900   5900   5900   5902   5902   5902   5903  
                                    5903   5905a  5905   5907   5907   5907   5907   5908   5911   5912   5912   5916   5916  
                                    5919   5919   5919   5919   5919   5920   5920   5920  
0SCALAR              I     JCON      (10)
                                    5807s  5861   5861  
0                    R*8   LEH       
                                    5853s  5908m  5911a  5916a 
0                xs  I     MOLWT     
                                    5891c 
0SCALAR              I     NSYS      
                                    5807s  5861   5861   5872   5878   5887   5888   5888   5889  
0DESIGN              R*8   PC        (100)
                                    5788s  5815s  5881   5882   5894  
0PARAMS              R*8   PD        (100)
                                    5788s  5829s  5865m  5866   5866m  5867   5884m  5886   5886m  5890   5893   5894   5900  
                                    5908   5911a  5912   5912m  5916   5919  
0                    R*8   PEXC      
                                    5907m  5908   5911a  5916  
0PARAMS              R*8   PI        (100)
                                    5788s  5829s  5865   5881   5882   5883   5884   5893   5916a 
0PARAMS              R*8   PST       (100)
                                    5788s  5829s  5866   5866  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0208
 I      Module:  INVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   PTURB     
                                    5867m  5869a  5870a 
0PARAMS              R*8   R         (100)
                                    5788s  5829s  5883   5890   5900   5907   5919  
0SCALAR              R*8   S         
                                    5788s  5807s  5903  
0                    L     SDL       
                                    5786s  5861m  5869   5870   5872   5874   5876   5884   5897   5909  
0                xf  L     SERCH     
                                    5786s  5911   5916  
0                xs  R*8   SETIN     
                                    5858c 
0SCALAR              R*8   SQF       
                                    5788s  5807s  5883   5890   5900   5907   5919  
0                xf  L     SSERCH    
                                    5786s  5869   5870  
0PARAMS              R*8   TD        (100)
                                    5788s  5829s  5864m  5890   5894   5900   5907   5919  
0PARAMS              R*8   TI        (100)
                                    5788s  5829s  5864   5881m  5882   5883  
0BLOGIC              R*8   TIME      
                                    5788s  5813s  5864   5865   5866   5872   5878   5884   5887   5897   5900   5904   5906  
0SCALAR              R*8   TOL       
                                    5788s  5807s  5908  
0                xf  R*8   TRINT     
                                    5905  
0                xf  R*8   TSAT      
                                    5881  
0PARAMS              R*8   VD        (100)
                                    5788s  5829s  5890m  5891a  5892a  5919m  5920  
0                xs  R*8   VHTXFR    
                                    5892c 
0PARAMS              R*8   VI        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0209
 I      Module:  INVOLM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5788s  5829s  5883m  5884   5897   5902  
0                    R*8   VMCAL     
                                    5905m  5907  
0          d         R*8   VMIC      (100)
                                    5855s  5856d  5900m  5905a 
0DESIGN              R*8   VOL       (100)
                                    5788s  5815s  5862   5862m  5900   5907  
0                xf  R*8   ZCALC     
                                    5882   5894  
0PARAMS              R*8   ZD        (100)
                                    5788s  5829s  5890   5894m  5900   5907   5919  
0PARAMS              R*8   ZI        (100)
                                    5788s  5829s  5882m  5883  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0210
 I      Module:  INVOLM
0  Label    Line   Line Numbers where Referenced
0100      5860    5857   
0180      5880    5917   
0190      5884    5876   
0200      5893    5913   
0210      5916    5909   
0300      5918    5906   5914   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0211
 I      Module:  INVOLP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    6003c 
0DESIGN              R*8   CV        (100)
                                    5931s  5958s  6012  
0                xf  R*8   DABS      
                                    6007a 
0PARAMS              R*8   DELP      (100)
                                    5931s  5972s  6010m  6011   6011m  6012  
0BLOGIC              L     DESGN     (100)
                                    5946s  5956s  5999   6002m 
0                xf  R*8   DMAX1     
                                    6007  
0DESIGN              R*8   DPDC      (100)
                                    5931s  5958s  6012  
0                xf  R*8   DSQRT     
                                    6012  
0DESIGN              R*8   DTC       (100)
                                    5931s  5958s  6014m  6020a 
0                    L     DUMMY     
                                    5998s  6009m 
0                    L     FCFL      
                                    5998s  6005m  6024m  6025  
0PARAMS              R*8   FD        (100)
                                    5931s  5972s  6018m  6019   6028  
0                    R*8   FERR      
                                    6019m  6020a  6029  
0PARAMS              R*8   FGES      (10)
                                    5931s  5972s  6013m  6018  
0PARAMS              R*8   FI        (100)
                                    5931s  5972s  6012m  6013   6016   6019  
0FSUM$C              R*8   FSUM      (100,2)
                                    5931s  5994s  6013   6018  
0SCALAR              I     IMAX      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0212
 I      Module:  INVOLP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    5950s  6009a 
0                    I     IND       
                                    5925s  5999   6000a  6001   6001   6002   6003a  6004   6004   6006   6007   6008   6008  
                                    6010   6010   6010   6011   6011   6012   6012   6012   6012   6012   6013   6013   6014  
                                    6014   6014   6014   6014   6014   6016   6016   6016   6018   6018   6019   6019   6020a 
                                    6020   6022   6022   6022   6022   6023   6024   6027   6027   6027   6027   6027   6028  
                                    6028   6028   6029   6029   6029   6029   6029  
0SCALAR              I     JCON      (10)
                                    5950s  6017  
0                    R*8   LEH       
                                    5996s  6023m  6024a 
0SCALAR              I     NSYS      
                                    5950s  6013   6017   6018  
0PARAMS              R*8   PD        (100)
                                    5931s  5972s  6001m  6006   6010   6014   6023   6024a  6027  
0DESIGN              R*8   PDD       (100)
                                    5931s  5958s  6001  
0                    R*8   PEXC      
                                    6022m  6023   6024a 
0PARAMS              R*8   PI        (100)
                                    5931s  5972s  6010  
0                    R*8   PTURB     
                                    6006m  6007m  6009a 
0PARAMS              R*8   R         (100)
                                    5931s  5972s  6014   6022   6027   6029  
0SCALAR              R*8   S         
                                    5931s  5950s  6019  
0                xf  L     SERCH     
                                    5998s  6024  
0                xs  R*8   SETIN     
                                    6000c 
0SCALAR              R*8   SQF       
                                    5931s  5950s  6014   6022   6027   6029  
0                xf  L     SSERCH    
                                    5998s  6009  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0213
 I      Module:  INVOLP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   T         
                                    5931s  5950s  6007  
0PARAMS              R*8   TAUF      (100)
                                    5931s  5972s  6007  
0PARAMS              R*8   TD        (100)
                                    5931s  5972s  6008m  6014   6022   6027   6029  
0PARAMS              R*8   TI        (100)
                                    5931s  5972s  6008  
0BLOGIC              R*8   TIME      
                                    5931s  5956s  6007   6013   6014   6021  
0SCALAR              R*8   TOL       
                                    5931s  5950s  6023  
0                xf  R*8   TRINT     
                                    6020  
0PARAMS              R*8   VD        (100)
                                    5931s  5972s  6027m  6028  
0PARAMS              R*8   VI        (100)
                                    5931s  5972s  6012   6016  
0                    R*8   VMCAL     
                                    6020m  6022  
0DESIGN              R*8   VOL       (100)
                                    5931s  5958s  6004   6004m  6014   6022   6029  
0PARAMS              R*8   ZD        (100)
                                    5931s  5972s  6014   6022   6027   6029  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0214
 I      Module:  INVOLP
0  Label    Line   Line Numbers where Referenced
0100      6003    5999   
0200      6010    6025   
0300      6026    6017   6021   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0215
 I      Module:  INVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   A         (100)
                                    6041s  6068s  6122   6145  
0                    R*8   ACF       
                                    6141m  6142a 
0                xs  R*8   BLOCIN    
                                    6115c 
0BLOGIC              L     CALCZ     (100)
                                    6056s  6066s  6143   6154  
0DESIGN              R*8   CT        (100)
                                    6041s  6068s  6142a  6143   6154  
0BLOGIC              L     DESGN     (100)
                                    6056s  6066s  6110   6114m 
0                xf  R*8   DMAX1     
                                    6133  
0                    L     DUMMY     
                                    6039s  6130m  6131m 
0                xs  R*8   DVALV     
                                    6113c  6159c 
0                    L     FCFL      
                                    6039s  6118m  6173m  6175   6178m  6179  
0PARAMS              R*8   FD        (100)
                                    6041s  6082s  6150m  6165   6180  
0                    R*8   FERR      
                                    6165m  6166m  6167a 
0PARAMS              R*8   FEX       (100)
                                    6041s  6082s  6135  
0PARAMS              R*8   FGES      (10)
                                    6041s  6082s  6133   6139m  6148m  6149   6149m  6150  
0PARAMS              R*8   FI        (100)
                                    6041s  6082s  6161m  6165  
0PARAMS              R*8   FOLI      (100)
                                    6041s  6082s  6112a  6113a  6133m  6135m  6136m  6139   6146   6146a  6148   6152a  6153a 
                                    6159a  6161   6164  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0216
 I      Module:  INVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0FSUM$C              R*8   FSUM      (100,2)
                                    6041s  6104s  6133   6139   6148   6161  
0SCALAR              I     IMAX      
                                    6060s  6130a  6131a 
0                    I     IND       
                                    6034s  6110   6111a  6112a  6112   6112   6112   6113a  6113   6113   6113   6114   6115a 
                                    6117   6117   6119   6119   6120   6120   6121   6121   6121   6121   6122   6122   6122  
                                    6128   6133   6133   6135   6135   6136   6139   6139   6142   6142   6142   6142   6143  
                                    6143   6143   6143   6143   6143   6144   6144   6144   6144   6144   6145   6146   6146a 
                                    6146   6146   6146   6148   6148   6149   6149   6150   6151   6151   6151   6151   6151  
                                    6152a  6152   6152   6153a  6153   6153   6154   6154   6154   6154   6154   6154   6155  
                                    6155   6155   6156   6156   6157   6157   6159a  6159   6159   6159   6161   6161   6161  
                                    6162   6162   6162   6162   6162   6162   6164   6164   6164   6165   6165   6167a  6167  
                                    6169   6169   6169   6169   6170   6173   6174   6174   6178   6178   6180   6180   6180  
0                    I     INDC      
                                    6034s  6112a  6113a  6136   6146a  6159a 
0SCALAR              I     JCON      (10)
                                    6060s  6116   6116  
0                    R*8   LEH       
                                    6106s  6170m  6173a  6178a 
0                xs  I     MOLWT     
                                    6152c 
0SCALAR              I     NSYS      
                                    6060s  6116   6116   6133   6139   6148   6150  
0DYN                 R*8   PAREAC    (100)
                                    6041s  6095s  6136  
0DESIGN              R*8   PC        (100)
                                    6041s  6068s  6142   6143   6154  
0PARAMS              R*8   PD        (100)
                                    6041s  6082s  6120m  6121   6121m  6122m  6128   6151   6154   6155   6162   6170   6173a 
                                    6174   6174m  6178  
0                    R*8   PEXC      
                                    6169m  6170   6173a  6178  
0PARAMS              R*8   PI        (100)
                                    6041s  6082s  6112a  6113a  6120   6142   6143   6144   6146a  6155   6159a  6178a 
0PARAMS              R*8   PR        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0217
 I      Module:  INVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    6041s  6082s  6155m  6156   6156m  6157   6157m 
0PARAMS              R*8   PST       (100)
                                    6041s  6082s  6121   6121   6122  
0                    R*8   PTURB     
                                    6128m  6130a  6131a 
0                xs  R*8   PVALV     
                                    6112c  6146c 
0PARAMS              R*8   R         (100)
                                    6041s  6082s  6144   6151   6162   6169  
0SCALAR              R*8   S         
                                    6041s  6060s  6165  
0                    L     SDL       
                                    6039s  6116m  6130   6131   6133   6135   6137   6146   6159   6171  
0                xf  L     SERCH     
                                    6039s  6173   6178  
0                xs  R*8   SETIN     
                                    6111c 
0SCALAR              R*8   SQF       
                                    6041s  6060s  6144   6151   6162   6169  
0                xf  L     SSERCH    
                                    6039s  6130   6131  
0PARAMS              R*8   TD        (100)
                                    6041s  6082s  6119m  6151   6154   6162   6169  
0PARAMS              R*8   TI        (100)
                                    6041s  6082s  6112a  6113a  6119   6142m  6143   6144   6146a  6159a 
0BLOGIC              R*8   TIME      
                                    6041s  6066s  6119   6120   6121   6122   6133   6139   6146   6148   6159   6162   6166  
                                    6168  
0SCALAR              R*8   TOL       
                                    6041s  6060s  6170  
0                xf  R*8   TRINT     
                                    6167  
0                xf  R*8   TSAT      
                                    6142  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0218
 I      Module:  INVOLV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   VD        (100)
                                    6041s  6082s  6151m  6152a  6153a  6180  
0                xs  R*8   VHTXFR    
                                    6153c 
0PARAMS              R*8   VI        (100)
                                    6041s  6082s  6144m  6164  
0                    R*8   VMCAL     
                                    6167m  6169  
0          d         R*8   VMIC      (100)
                                    6108s  6109d  6162m  6167a 
0DESIGN              R*8   VOL       (100)
                                    6041s  6068s  6117   6117m  6162   6169  
0                xf  R*8   ZCALC     
                                    6143   6154  
0PARAMS              R*8   ZD        (100)
                                    6041s  6082s  6151   6154m  6162   6169  
0PARAMS              R*8   ZI        (100)
                                    6041s  6082s  6143m  6144  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0219
 I      Module:  INVOLV
0  Label    Line   Line Numbers where Referenced
0100      6115    6110   
0180      6141    6179   
0190      6145    6137   
0200      6155    6175   
0210      6178    6171   
0300      6180    6168   6176   
0400      6148    6145   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0220
 I      Module:  KNOCK 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    6263c 
0BLOGIC              L     DESGN     (100)
                                    6208s  6218s  6260   6262m 
0PARAMS              R*8   FD        (100)
                                    6193s  6234s  6268   6273m  6273   6275  
0PARAMS              R*8   FI        (100)
                                    6193s  6234s  6264m  6265  
0PARAMS              R*8   FOLD      (100)
                                    6193s  6234s  6264   6268m 
0FSUM$C              R*8   FSUM      (100,2)
                                    6193s  6256s  6273  
0SCALAR              I     INCO      (10)
                                    6212s  6273  
0                    I     IND       
                                    6184s  6260   6261a  6262   6263a  6264   6264   6265   6265   6267   6267   6268   6268  
                                    6271   6271   6271   6271   6273   6273   6273   6273   6274   6274   6274   6274   6274  
                                    6275   6275   6275  
0SCALAR              I     NSYS      
                                    6212s  6273  
0PARAMS              R*8   PD        (100)
                                    6193s  6234s  6267m  6274  
0PARAMS              R*8   PI        (100)
                                    6193s  6234s  6267  
0PARAMS              R*8   R         (100)
                                    6193s  6234s  6271m  6274  
0                xs  R*8   SETIN     
                                    6261c 
0SCALAR              R*8   SQF       
                                    6193s  6212s  6274  
0PARAMS              R*8   TD        (100)
                                    6193s  6234s  6274  
0PARAMS              R*8   VD        (100)
                                    6193s  6234s  6274m  6275  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0221
 I      Module:  KNOCK 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   WG        (100)
                                    6193s  6234s  6271   6271  
0DESIGN              R*8   WGD       (100)
                                    6193s  6220s  6271  
0PARAMS              R*8   ZD        (100)
                                    6193s  6234s  6274  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0222
 I      Module:  KNOCK 
0  Label    Line   Line Numbers where Referenced
0100      6263    6260   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0223
 I      Module:  LOTORQ
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BH        
                                    6288s  6307s  6361  
0DESIGN              R*8   BRGL      (100)
                                    6288s  6315s  6363  
0PARAMS              R*8   GHP       (100)
                                    6288s  6329s  6358m  6361m  6363m  6363  
0DESIGN              R*8   GHPD      (100)
                                    6288s  6315s  6358   6358   6360  
0                    I     IND       
                                    6280s  6358   6358   6358   6360   6361   6361   6361   6363   6363   6363   6363   6363  
                                    6363   6363   6363  
0SCALAR              R*8   PY        
                                    6288s  6307s  6361  
0PARAMS              R*8   RPM       (100)
                                    6288s  6329s  6361   6363   6363  
0DESIGN              R*8   RPMD      (100)
                                    6288s  6315s  6363   6363  
0                xs  R*8   RPMVAR    
                                    6359c 
0PARAMS              R*8   TOR       (100)
                                    6288s  6329s  6361  
0DESIGN              R*8   WIND      (100)
                                    6288s  6315s  6363  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0224
 I      Module:  LOTORQ
0  Label    Line   Line Numbers where Referenced
05        6363    6360   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0225
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   AUTOS     
                                    6459c 
0                    R*8   DATA      
                                    6445   6446  
0                    R*8   END       
                                    6456  
0                xs  R*8   EXIT      
                                    6461c 
0                    R*8   FILE      
                                    6445   6446   6447  
0                    R*8   FIV       
                                    6457a  6459a 
0                    I     INDV      
                                    6457a  6459a 
0IOUT                I     IOUT      
                                    6441s  6443m  6444m  6446  
0                    I     NP        
                                    6457a  6459a 
0                    I     NPLOT     
                                    6457a  6459a 
0                    I     NVAR      
                                    6457a  6459a 
0                sf  R*8   OPEN      (5,FILE='DATA',STATUS='OLD',FORM='FORMATTED')
                                    6445s  6446s  6447s 
0                    R*8   PLDATA    
                                    6447  
0                xs  R*8   PRINTA    
                                    6457c 
0                sf  R*8   READ      (5,*,END=9)
                                    6456s 
0                xs  R*8   RUN       
                                    6455c 
0                    R*8   STATUS    
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0226
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    6445   6447  
0                xs  R*8   TELLIO    
                                    6458c 
0                    R*8   VIN       
                                    6457a  6459a 
0                    R*8   VINC      
                                    6457a  6459a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0227
 I      Module:  MAIN  
0  Label    Line   Line Numbers where Referenced
01        6456    6460   
09        6461    6462   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0228
 I      Module:  MCONTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CIC       
                                    6553m  6554a 
0DYN                 R*8   CLIM      (100)
                                    6472s  6526s  6547  
0DYN                 R*8   CPDD      (100)
                                    6472s  6526s  6544   6549  
0DYN                 R*8   CTDD      (100)
                                    6472s  6526s  6544   6549  
0DYN                 R*8   DIFF      (100)
                                    6472s  6526s  6548m  6549m  6549   6550m  6550   6552   6554a 
0DYN                 R*8   DIFFD     (100)
                                    6472s  6526s  6544   6550  
0                xf  R*8   DMIN1     
                                    6550a 
0                xf  R*8   DSQRT     
                                    6550  
0SCALAR              I     INCO      (10)
                                    6491s  6553  
0                    I     INDC      
                                    6466s  6543   6544   6544   6544   6544   6544   6545   6547   6548   6548   6549   6549  
                                    6549   6549   6550   6550   6550   6552   6552   6554a  6554   6554  
0                    I     INDM      
                                    6466s  6548   6548   6548   6549   6549  
0                    I     INDS      
                                    6466s  6553a  6553   6553   6555   6555a  6555   6555  
0          d         I     N         (100)
                                    6540s  6542d  6543   6545m 
0SCALAR              I     NSYS      
                                    6491s  6553  
0          d         R*8   OC        (100)
                                    6539s  6541d  6544m  6548  
0                    R*8   OUTPUT    
                                    6554m  6555a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0229
 I      Module:  MCONTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   PD        (100)
                                    6472s  6513s  6548   6549  
0                xf  R*8   PIDC      
                                    6554  
0PARAMS              R*8   QD        (100)
                                    6472s  6513s  6548  
0DYN                 R*8   QDES      (100)
                                    6472s  6526s  6544  
0                xf  R*8   RANGE     
                                    6553  
0DYN                 R*8   RANGH     (100)
                                    6472s  6526s  6553a  6555a 
0DYN                 R*8   RANGL     (100)
                                    6472s  6526s  6553a  6555a 
0                xf  R*8   RINV      
                                    6555  
0PARAMS              R*8   RPM       (100)
                                    6472s  6513s  6553a 
0PARAMS              R*8   SETP      (100)
                                    6472s  6513s  6552m  6554a  6555m 
0PARAMS              R*8   TD        (100)
                                    6472s  6513s  6548   6549  
0BLOGIC              R*8   TIME      
                                    6472s  6497s  6551  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0230
 I      Module:  MCONTL
0  Label    Line   Line Numbers where Referenced
0100      6546    6543   
0200      6554    6551   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0231
 I      Module:  MIX   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   FMUL      
                                    6641   6642   6643  
0PARAMS              R*8   FOLI      (100)
                                    6566s  6607s  6639   6640  
0                xf  R*8   FREC      
                                    6639  
0                    R*8   FREIR     
                                    6639m  6641   6642   6643  
0                    R*8   FREIT     
                                    6640m  6641   6642   6643  
0FSUM$C              R*8   FSUM      (100,2)
                                    6566s  6629s  6640  
0                    I     IND       
                                    6560s  6633   6634   6635   6639a  6639   6640   6640   6641a  6642a  6643a 
0PARAMS              R*8   TD        (100)
                                    6566s  6607s  6643a 
0PARAMS              R*8   TI        (100)
                                    6566s  6607s  6635  
0                    R*8   TIC       
                                    6560s  6635m  6643m  6643  
0PARAMS              R*8   WG        (100)
                                    6566s  6607s  6633   6641a 
0                    R*8   WGC       
                                    6560s  6633m  6641m  6641  
0PARAMS              R*8   XK        (100)
                                    6566s  6607s  6634   6642a 
0                    R*8   XKC       
                                    6560s  6634m  6642m  6642  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0232
 I      Module:  MOLWT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DHR       
                                    6735m  6736a  6739m  6740a 
0                    R*8   DR        
                                    6736m  6737   6740m  6741   6750m 
0                    R*8   DUMMY     
                                    6749m 
0PARAMS              R*8   FD        (100)
                                    6657s  6698s  6738   6739   6743   6744  
0                xf  R*8   FMUL      
                                    6730  
0                    R*8   FR        
                                    6729m  6735   6739   6744   6744  
0FSUM$C              R*8   FSUM      (100,2)
                                    6657s  6720s  6734   6738  
0                    R*8   FX        
                                    6648s  6729   6734   6738  
0                    I     IND       
                                    6648s  6726   6726   6727   6727   6727   6727   6728   6729   6730a  6732   6734a  6734  
                                    6736   6737   6738a  6738   6738   6739   6739   6740   6741   6743   6744   6744   6745  
                                    6746   6746   6746   6747   6747   6747   6748   6748   6749a  6750   6750   6751   6751  
                                    6751   6751  
0                    R*8   OMASS     
                                    6734m  6737   6738m  6741   6747m  6749a  6750  
0PARAMS              R*8   R         (100)
                                    6657s  6698s  6727m  6729   6730a  6741m  6744m  6746   6747   6748   6751   6751  
0DESIGN              R*8   RD        (100)
                                    6657s  6684s  6751  
0          d         R*8   ROUT      (100)
                                    6724s  6725d  6737m  6739   6746   6746m  6747   6748m  6750  
0SCALAR              R*8   S         
                                    6657s  6676s  6734   6735   6738   6739  
0                    R*8   SFR       
                                    6730m  6735   6739   6744   6744  
0BLOGIC              R*8   TIME      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0233
 I      Module:  MOLWT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    6657s  6682s  6731  
0                xf  R*8   TRIN      
                                    6734   6736   6738   6740   6749   6750  
0DESIGN              R*8   VOL       (100)
                                    6657s  6684s  6732   6745   6747  
0                    R*8   VX        
                                    6648s  6747  
0PARAMS              R*8   WG        (100)
                                    6657s  6698s  6726   6727   6727   6751m 
0BLOGIC              L     WGCHG     (110)
                                    6672s  6682s  6728  
0DESIGN              R*8   WGD       (100)
                                    6657s  6684s  6727  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0234
 I      Module:  MOLWT 
0  Label    Line   Line Numbers where Referenced
0100      6743    6731   6732   
0110      6745    6743   
0200      6751    6742   6745   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0235
 I      Module:  MOTOR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,IDAT     
                                    6829d 
0SCALAR              R*8   BH        
                                    6759s  6778s  6839   6840  
0DESIGN              R*8   BRGL      (100)
                                    6759s  6786s  6840  
0MOTOR$              R*8   DAT       (1020,20)
                                    6826s  6827s  6834a  6838a 
0BLOGIC              L     DESGN     (100)
                                    6774s  6784s  6830   6835m 
0DESIGN              R*8   GHPD      (100)
                                    6759s  6786s  6839  
0                    I     IDAT      (100)
                                    6828s  6831   6833m  6838  
0                    I     IND       
                                    6756s  6828s  6830   6831   6833   6835   6837   6837   6838a  6838   6839   6839   6839  
                                    6840   6840   6840   6840   6840   6840   6840   6840   6840  
0          d         I     NDAT      
                                    6828s  6829d  6832m  6832   6833   6834  
0SCALAR              R*8   PY        
                                    6759s  6778s  6839   6840  
0                xs  R*8   REDAT     
                                    6834c 
0PARAMS              R*8   RPM       (100)
                                    6759s  6800s  6837   6840   6840   6840  
0DESIGN              R*8   RPMD      (100)
                                    6759s  6786s  6837   6839   6840   6840  
0PARAMS              R*8   TOR       (100)
                                    6759s  6800s  6839m  6840  
0                    R*8   TORR      
                                    6838m  6839  
0                xf  R*8   UNIVC     
                                    6838  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0236
 I      Module:  MOTOR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   WIND      (100)
                                    6759s  6786s  6840  
0                    R*8   X$        
                                    6837m  6838a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0237
 I      Module:  MOTOR 
0  Label    Line   Line Numbers where Referenced
010       6835    6831   
0100      6836    6830   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0238
 R*8    Module:  MVCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   CPDD      (100)
                                    6853s  6907s  6925   6929  
0DYN                 R*8   CTDD      (100)
                                    6853s  6907s  6925   6929  
0DYN                 R*8   DIFF      (100)
                                    6853s  6907s  6928m  6929m  6929   6930m  6930   6932   6933a 
0DYN                 R*8   DIFFD     (100)
                                    6853s  6907s  6925   6930  
0                xf  R*8   DMIN1     
                                    6930a 
0                xf  R*8   DSQRT     
                                    6930  
0                    I     INDC      
                                    6847s  6924   6925   6925   6925   6925   6925   6926   6928   6928   6929   6929   6929  
                                    6929   6930   6930   6930   6932   6932   6933a  6933   6933   6934a 
0                    I     INDM      
                                    6847s  6928   6928   6928   6929   6929  
0                 f  R*8   MVCONT    (INDC,INDM,VIC) 
                                    6847   6934m 
0          d         I     N         (100)
                                    6921s  6923d  6924   6926m 
0          d         R*8   OC        (100)
                                    6920s  6922d  6925m  6928  
0                    R*8   OUT       
                                    6933m  6934a 
0PARAMS              R*8   PD        (100)
                                    6853s  6894s  6928   6929  
0                xf  R*8   PIDC      
                                    6933  
0PARAMS              R*8   QD        (100)
                                    6853s  6894s  6928  
0DYN                 R*8   QDES      (100)
                                    6853s  6907s  6925  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0239
 R*8    Module:  MVCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   SETP      (100)
                                    6853s  6894s  6932m  6933a 
0PARAMS              R*8   TD        (100)
                                    6853s  6894s  6928   6929  
0BLOGIC              R*8   TIME      
                                    6853s  6878s  6931  
0                xf  R*8   VALVE     
                                    6934  
0                    R*8   VIC       
                                    6847s  6933a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0240
 R*8    Module:  MVCONT
0  Label    Line   Line Numbers where Referenced
0100      6927    6924   
0200      6933    6931   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0241
 R*8    Module:  PCONTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CIC       
                                    7015m  7016a 
0DYN                 R*8   CLIM      (100)
                                    6945s  6999s  7012  
0SCALAR              I     INCO      (10)
                                    6964s  7015  
0                    I     INDC      
                                    6939s  7012   7014   7016a  7016  
0                    I     INDM      
                                    6939s  7014   7016  
0                    I     INDS      
                                    6939s  7015a  7015   7015   7017   7017a  7017   7017  
0SCALAR              I     NSYS      
                                    6964s  7015  
0                    R*8   OUTPUT    
                                    7016m  7017a 
0PARAMS              R*8   PD        (100)
                                    6945s  6986s  7014   7016a 
0                xf  R*8   PIDC      
                                    7016  
0                xf  R*8   RANGE     
                                    7015  
0DYN                 R*8   RANGH     (100)
                                    6945s  6999s  7015a  7017a 
0DYN                 R*8   RANGL     (100)
                                    6945s  6999s  7015a  7017a 
0                xf  R*8   RINV      
                                    7017  
0PARAMS              R*8   RPM       (100)
                                    6945s  6986s  7015a 
0PARAMS              R*8   SETP      (100)
                                    6945s  6986s  7014m  7016a  7017m 
0BLOGIC              R*8   TIME      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0242
 R*8    Module:  PCONTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    6945s  6970s  7013  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0243
 R*8    Module:  PCONTL
0  Label    Line   Line Numbers where Referenced
0100      7016    7013   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0244
 R*8    Module:  PDCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CIC       
                                    7098m  7099a 
0DYN                 R*8   CLIM      (100)
                                    7028s  7082s  7095  
0SCALAR              I     INCO      (10)
                                    7047s  7098  
0                    I     INDC      
                                    7022s  7095   7097   7099a  7099  
0                    I     INDM      
                                    7022s  7097   7099  
0                    I     INDS      
                                    7022s  7098a  7098   7098   7100   7100a  7100   7100  
0SCALAR              I     NSYS      
                                    7047s  7098  
0                    R*8   OUTPUT    
                                    7099m  7100a 
0PARAMS              R*8   PD        (100)
                                    7028s  7069s  7097   7099a 
0                xf  R*8   PIDC      
                                    7099  
0                xf  R*8   RANGE     
                                    7098  
0DYN                 R*8   RANGH     (100)
                                    7028s  7082s  7098a  7100a 
0DYN                 R*8   RANGL     (100)
                                    7028s  7082s  7098a  7100a 
0                xf  R*8   RINV      
                                    7100  
0PARAMS              R*8   RPM       (100)
                                    7028s  7069s  7098a 
0PARAMS              R*8   SETP      (100)
                                    7028s  7069s  7097m  7099a  7100m 
0BLOGIC              R*8   TIME      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0245
 R*8    Module:  PDCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    7028s  7053s  7096  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0246
 R*8    Module:  PDCONT
0  Label    Line   Line Numbers where Referenced
0100      7099    7096   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0247
 R*8    Module:  PIDC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,CSC      
                                    7179d 
0DYN                 R*8   CLIM      (100)
                                    7111s  7165s  7194   7198   7198   7202   7203   7207  
0                    R*8   CSC       (100)
                                    7178s  7187m  7196   7199   7211  
0DYN                 R*8   DERT      (100)
                                    7111s  7165s  7190   7190a  7190   7191  
0DYN                 R*8   ERR       (100)
                                    7111s  7165s  7182m  7183  
0                    R*8   ERRP      
                                    7183m  7190a  7191  
0                    I     IND       
                                    7105s  7180   7180a  7180   7180   7181a  7181   7181   7182   7182   7183   7184   7185  
                                    7187   7190   7190   7190   7191   7192   7193   7194   7196   7196   7196   7197   7197  
                                    7198   7198   7198   7198   7199   7199   7199   7200   7200   7201   7202   7202   7203  
                                    7203   7205   7207   7207   7208   7208   7208   7209   7209   7210   7210   7211   7211  
                                    7211   7212   7213   7214   7214   7215   7216  
0                    I     LOC1      
                                    7184m  7190a 
0                    I     LOC2      
                                    7185m  7188   7189   7193   7195   7195   7195   7195   7196   7199   7200   7211   7216  
0                 f  R*8   PIDC      (IND,SENV,SET,VIC) 
                                    7105   7212m 
0DYN                 R*8   PIDO      (100)
                                    7111s  7165s  7200m  7201   7202   7203m  7205m  7207m  7208   7212  
0DYN                 R*8   PROP      (100)
                                    7111s  7165s  7193   7208  
0                xf  R*8   RANGE     
                                    7180   7181  
0DYN                 R*8   RANGH     (100)
                                    7111s  7165s  7180a  7181a 
0DYN                 R*8   RANGL     (100)
                                    7111s  7165s  7180a  7181a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0248
 R*8    Module:  PIDC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   REST      (100)
                                    7111s  7165s  7196   7199   7211  
0                xf  R*8   RLDLG     
                                    7190  
0DYN                 R*8   SENS      (100)
                                    7111s  7165s  7180m  7182  
0                    R*8   SENV      
                                    7105s  7180a 
0                    R*8   SET       
                                    7105s  7181a 
0                    R*8   SP        
                                    7181m  7182   7213  
0SCALAR              R*8   T         
                                    7111s  7130s  7195  
0BLOGIC              R*8   TIME      
                                    7111s  7136s  7186   7192  
0DYN                 R*8   TIMR      (2,2700)
                                    7111s  7165s  7188m  7195m  7195   7196   7199m  7211m 
0                    R*8   VIC       
                                    7105s  7187   7192  
0                    R*8   XERI      
                                    7190m  7191m  7193   7208   7215  
0DYN                 R*8   XT        (2,2700)
                                    7111s  7165s  7189m  7193m  7195   7195   7200   7216  
0          d         R*8   YOUT      (100)
                                    7178s  7179d  7192m  7196m  7197   7197m  7198   7198m  7199   7200   7208m  7209   7209m 
                                    7210   7210m  7211   7214  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0249
 R*8    Module:  PIDC  
0  Label    Line   Line Numbers where Referenced
0100      7190    7186   
0200      7205    7201   
0300      7207    7194   
0500      7212    7202   7204   7206   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0250
 R*8    Module:  PIDWR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,CSC      
                                    7295d 
0DYN                 R*8   CLIM      (100)
                                    7227s  7281s  7310   7314   7314   7318   7319   7323  
0                    R*8   CSC       (100)
                                    7294s  7303m  7312   7315   7327  
0DYN                 R*8   DERT      (100)
                                    7227s  7281s  7306   7306a  7306   7307  
0DYN                 R*8   ERR       (100)
                                    7227s  7281s  7298m  7299  
0                    R*8   ERRP      
                                    7299m  7306a  7307  
0                    I     IND       
                                    7221s  7296   7298   7298   7299   7300   7301   7303   7306   7306   7306   7307   7308  
                                    7309   7310   7312   7312   7312   7313   7313   7314   7314   7314   7314   7315   7315  
                                    7315   7316   7316   7317   7318   7318   7319   7319   7321   7323   7323   7324   7324  
                                    7324   7325   7325   7326   7326   7327   7327   7327   7328   7329   7330   7330   7331  
                                    7332  
0                    I     LOC1      
                                    7300m  7306a 
0                    I     LOC2      
                                    7301m  7304   7305   7309   7311   7311   7311   7311   7312   7315   7316   7327   7332  
0DYN                 R*8   PIDO      (100)
                                    7227s  7281s  7316m  7317   7318   7319m  7321m  7323m  7324   7328  
0                 f  R*8   PIDWR     (IND,SENV,SET,VIC) 
                                    7221   7328m 
0DYN                 R*8   PROP      (100)
                                    7227s  7281s  7309   7324  
0DYN                 R*8   REST      (100)
                                    7227s  7281s  7312   7315   7327  
0                xf  R*8   RLDLG     
                                    7306  
0DYN                 R*8   SENS      (100)
                                    7227s  7281s  7296m  7298  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0251
 R*8    Module:  PIDWR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   SENV      
                                    7221s  7296  
0                    R*8   SET       
                                    7221s  7297  
0                    R*8   SP        
                                    7297m  7298   7329  
0SCALAR              R*8   T         
                                    7227s  7246s  7311  
0BLOGIC              R*8   TIME      
                                    7227s  7252s  7302   7308  
0DYN                 R*8   TIMR      (2,2700)
                                    7227s  7281s  7304m  7311m  7311   7312   7315m  7327m 
0                    R*8   VIC       
                                    7221s  7303   7308  
0                    R*8   XERI      
                                    7306m  7307m  7309   7324   7331  
0DYN                 R*8   XT        (2,2700)
                                    7227s  7281s  7305m  7309m  7311   7311   7316   7332  
0          d         R*8   YOUT      (100)
                                    7294s  7295d  7308m  7312m  7313   7313m  7314   7314m  7315   7316   7324m  7325   7325m 
                                    7326   7326m  7327   7330  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0252
 R*8    Module:  PIDWR 
0  Label    Line   Line Numbers where Referenced
0100      7306    7302   
0200      7321    7317   
0300      7323    7310   
0500      7328    7318   7320   7322   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0253
 R*8    Module:  PRING 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DADO      (100,10)
                                    7413s  7427m  7445  
0BLOGIC              L     DESGN     (100)
                                    7358s  7368s  7416   7431  
0DESIGN              R*8   DFPR      (100)
                                    7343s  7370s  7417m  7455  
0                xf  R*8   DMAX1     
                                    7445  
0                xf  R*8   DMIN1     
                                    7447  
0                    R*8   DSF       (100,10)
                                    7413s  7424m  7429a  7448a 
0                    L     DUMMY     
                                    7410s  7434m 
0BLOGIC              L     EXTRAC    (100)
                                    7358s  7368s  7432   7455   7456  
0DESIGN              R*8   FID       (100)
                                    7343s  7370s  7417   7424  
0          d         L     FIRST     (100)
                                    7410s  7415d  7435   7436m 
0                    R*8   FLOV      (100)
                                    7413s  7429a  7448a  7449   7450  
0                    R*8   FLV       
                                    7441m  7449m  7449   7451   7451m  7452   7455   7457  
0                    R*8   FMP       
                                    7442m  7450m  7450   7452  
0                    I     I         
                                    7423m  7424   7424   7425   7425   7425   7427   7427   7427   7427   7427   7429a 
0                    I     II        
                                    7418m  7419   7420  
0SCALAR              I     IMAX      
                                    7362s  7434a 
0                    I     IND       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0254
 R*8    Module:  PRING 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    7337s  7416   7417   7417   7417   7419   7420   7422   7422   7422   7422   7424   7424  
                                    7424   7425   7425   7425   7425   7425   7427   7427   7427   7427   7427   7429a  7430  
                                    7430   7431   7432   7435   7435   7435   7436   7438   7439   7440   7440   7440   7440  
                                    7443   7445   7445   7445   7447   7447   7448a  7453   7454   7454   7454   7454   7455  
                                    7455   7456   7457  
0                    I     INDC      
                                    7337s  7445  
0                    I     JJ        
                                    7444m  7445   7445   7445   7447   7447   7448a  7449   7450   7450  
0                    I     KK        
                                    7443m  7444  
0                    R*8   LEH       
                                    7408s  7438m  7439a 
0                    I     NN        (100)
                                    7411s  7419m  7422   7425   7430m  7430   7443  
0                    R*8   PAREA     (100,10)
                                    7413s  7429a  7445m  7447m  7447   7448a 
0PARAMS              R*8   PD        (100)
                                    7343s  7384s  7440   7440   7453m  7454   7454   7454m  7454  
0                    L     PMI       
                                    7410s  7433m  7439m  7456  
0                    R*8   PMIN      (100)
                                    7412s  7429a  7435m  7438   7439a  7440   7440m  7448a 
0                    R*8   PMINC     
                                    7438   7439a  7455m 
0PARAMS              R*8   POPEN     (100)
                                    7343s  7384s  7445  
0PARAMS              R*8   PST       (100)
                                    7343s  7384s  7417   7435  
0                    R*8   RINGP     (100)
                                    7413s  7429a  7448a  7450  
0                    R*8   RPAVG     
                                    7452m  7453  
0                xf  L     SERCH     
                                    7410s  7439  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0255
 R*8    Module:  PRING 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  L     SSERCH    
                                    7410s  7434  
0                xs  R*8   SVALVE    
                                    7429c  7448c 
0SCALAR              R*8   TOL       
                                    7343s  7362s  7438  
0PARAMS              R*8   VCUTI     (100,10)
                                    7343s  7384s  7422m  7422   7422   7425m  7425   7425   7427   7427   7445  
0PARAMS              R*8   VCUTO     (100,10)
                                    7343s  7384s  7427  
0PARAMS              R*8   VPFLO     (100,10)
                                    7343s  7384s  7420   7424   7425   7427  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0256
 R*8    Module:  PRING 
0  Label    Line   Line Numbers where Referenced
0100      7429    7423   
0200      7421    7418   
0300      7431    7416   
0400      7422    7420   
0500      7440    7432   7437   
0600      7450    7444   
0700      7438    7456   
01000     7458    7431   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0257
 R*8    Module:  PRINTA
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0              o     R*8   FIV       
                                    7462s  7558o 
0              o     I     INDV      
                                    7462s  7566o 
0IOUT                I     IOUT      
                                    7535s  7543   7546   7549   7552   7554   7556   7558   7560   7562   7564   7566   7568  
                                    7570   7572   7574   7576   7578  
0          d   o     I*4   IPARM     (46)
                                    7536s  7537d  7549o  7549o 
0              o     I     NP        
                                    7462s  7570o 
0              o     I     NPLOT     
                                    7462s  7574o 
0              o     I     NVAR      
                                    7462s  7549   7549   7549o 
0              o     R*8   VIN       
                                    7462s  7562o 
0              o     R*8   VINC      
                                    7462s  7554o 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0258
 R*8    Module:  PRINTA
0  Label    Line   Line Numbers where Referenced
01000     7544    7543   
02000     7547    7546   
03000     7550    7549   
03001     7553    7552   
04000     7555    7554   
04001     7557    7556   
05000     7559    7558   
05001     7561    7560   
06000     7563    7562   
06001     7565    7564   
07000     7567    7566   
07001     7569    7568   
08000     7571    7570   
08001     7573    7572   
09000     7575    7574   
09001     7577    7576   
09002     7579    7578   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0259
 R*8    Module:  PRINTL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    L     CL        (300)
                                    7584s  7658s  7665   7666  
0              o     L     CLK       (300)
                                    7584s  7658s  7665   7666   7669o  7672o 
0                    I     I         
                                    7664m  7665   7665   7666   7666   7667   7668   7668   7669   7669   7669   7671   7672  
                                    7672   7672  
0          d         I     ID        (300)
                                    7660s  7663d  7668  
0IOUT                I     IOUT      
                                    7657s  7669   7672   7677   7679   7681  
0          d   o     I*4   IPARM     (600)
                                    7659s  7661d  7669o  7669o  7672o  7672o 
0              o     I     J         
                                    7668m  7669o 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0260
 R*8    Module:  PRINTL
0  Label    Line   Line Numbers where Referenced
010       7676    7664   
012       7675    7665   7666   
013       7671    7667   
014       7674    7671   
01000     7670    7669   
01100     7673    7672   
01900     7678    7677   
02000     7680    7679   
02100     7682    7681   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0261
 R*8    Module:  PRINTN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         I     ID        (500)
                                    7763s  7770d  7774   7781  
0IOUT                I     IOUT      
                                    7760s  7775   7782   7788  
0          d   o     I*4   IPRM      (1000)
                                    7762s  7764d  7775o  7775o  7782o  7782o  7788o  7788o 
0                    I     J         
                                    7772m  7773   7773   7774   7774   7775   7775   7775  
0              o     I     JJ        
                                    7774m  7775o 
0                    I     K         
                                    7779m  7780   7780   7781   7781   7782   7782   7782  
0              o     I     KK        
                                    7781m  7782o 
0                    I     M         
                                    7786m  7787   7787   7788   7788   7788  
0                    I     NI        (500)
                                    7687s  7761s  7773   7787  
0              o     I     NK        (500)
                                    7687s  7761s  7773   7775o  7780   7780   7782o  7787   7788o 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0262
 R*8    Module:  PRINTN
0  Label    Line   Line Numbers where Referenced
0100      7778    7772   
0102      7777    7773   
0200      7785    7779   
0202      7784    7780   
0400      7791    7786   
0402      7790    7787   
01000     7776    7775   
01001     7783    7782   
01003     7789    7788   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0263
 R*8    Module:  PRINTV
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0              o     R*8   CK        (120,100)
                                    7796s  7870s  7896   7898o  7901o  7904   7906o 
0                    R*8   CN        (120,100)
                                    7796s  7870s  7896   7904  
0                    I     I         
                                    7894m  7895   7895   7896   7896   7897   7897   7897   7898   7898   7898   7901   7901  
                                    7901   7904   7904   7905   7905   7906   7906   7906  
0              o     I     IEX       
                                    7905m  7906o 
0              o     I     IND       
                                    7893m  7896   7896   7898o  7898   7904   7904   7906o  7906  
0IOUT                I     IOUT      
                                    7869s  7888   7891   7898   7901   7906  
0          d   o     I*4   IPARM     (120)
                                    7871s  7873d  7898o  7901o  7906o 
0          d   o     I*4   NPARM     (120)
                                    7872s  7876d  7898o  7901o  7906o 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0264
 R*8    Module:  PRINTV
0  Label    Line   Line Numbers where Referenced
0100      7909    7894   
0101      7904    7895   
0102      7908    7896   7900   7903   7904   
0103      7901    7897   
0200      7910    7893   
0900      7889    7888   
01000     7899    7898   
01001     7907    7906   
01002     7902    7901   
01900     7892    7891   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0265
 R*8    Module:  PROVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    7994c 
0BLOGIC              L     CALCZ     (100)
                                    7936s  7946s  8013  
0DESIGN              R*8   CT        (100)
                                    7921s  7948s  8013  
0DESIGN              R*8   CV        (100)
                                    7921s  7948s  8001  
0PARAMS              R*8   DELP      (100)
                                    7921s  7962s  8001m  8002m  8003  
0BLOGIC              L     DESGN     (100)
                                    7936s  7946s  7991   7993m 
0DESIGN              R*8   DK        (100)
                                    7921s  7948s  8008  
0DESIGN              R*8   DLPD      (100)
                                    7921s  7948s  8002  
0                xf  R*8   DMAX1     
                                    8004  
0DESIGN              R*8   DPDC      (100)
                                    7921s  7948s  8001  
0PARAMS              R*8   FD        (100)
                                    7921s  7962s  7998m  8015  
0PARAMS              R*8   FEX       (100)
                                    7921s  7962s  7996   7998  
0DESIGN              R*8   FID       (100)
                                    7921s  7948s  8002  
0                    R*8   FLAVG     
                                    8000m  8001  
0PARAMS              R*8   FOLD      (100)
                                    7921s  7962s  7998  
0PARAMS              R*8   FOLI      (100)
                                    7921s  7962s  7996  
0FSUM$C              R*8   FSUM      (100,2)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0266
 R*8    Module:  PROVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    7921s  7984s  7996   7998  
0                    I     IND       
                                    7915s  7988   7989   7990   7991   7992a  7993   7994a  7995a  7996   7996   7996   7996  
                                    7996   7996   7998   7998   7998   7998   7998   7998   8000a  8001   8001   8001   8001  
                                    8002   8002   8002   8003   8003   8003   8004   8004   8004   8004   8005   8005   8006  
                                    8007   8008   8009   8009   8010   8010   8011   8011   8012   8012   8012   8012   8013  
                                    8013   8013   8013   8013   8013   8014   8014   8014   8014   8014   8015   8015   8015  
                                    8016a 
0                    I     LOC       
                                    7988m  8009a 
0                    I     LOC1      
                                    7989m  8010a 
0                    I     LOC2      
                                    7990m  8011a 
0                xs  I     MIX       
                                    7995c 
0DESIGN              R*8   PC        (100)
                                    7921s  7948s  8013  
0PARAMS              R*8   PD        (100)
                                    7921s  7962s  8003m  8004m  8004a  8013   8014  
0DESIGN              R*8   PFLO      (100)
                                    7921s  7948s  7996   7998  
0PARAMS              R*8   PI        (100)
                                    7921s  7962s  8003  
0PARAMS              R*8   PST       (100)
                                    7921s  7962s  8004   8004a 
0PARAMS              R*8   R         (100)
                                    7921s  7962s  8012m  8014  
0                xs  R*8   SETIN     
                                    7992c 
0                xf  R*8   SFLAVG    
                                    8000  
0SCALAR              R*8   SQF       
                                    7921s  7940s  8014  
0                xs  R*8   TAUCAL    
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0267
 R*8    Module:  PROVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    8016c 
0PARAMS              R*8   TAUF      (100)
                                    7921s  7962s  8009a  8010a  8011a 
0PARAMS              R*8   TD        (100)
                                    7921s  7962s  8009m  8013   8014  
0DESIGN              R*8   TDD       (100)
                                    7921s  7948s  8005  
0                    R*8   TIC       
                                    7995a  8005m  8009a 
0                xf  R*8   TIMCC     
                                    8009   8010   8011  
0DESIGN              R*8   U         (100)
                                    7921s  7948s  8005  
0PARAMS              R*8   VD        (100)
                                    7921s  7962s  8014m  8015  
0PARAMS              R*8   VI        (100)
                                    7921s  7962s  8001  
0DESIGN              R*8   VOL       (100)
                                    7921s  7948s  7996   7998  
0PARAMS              R*8   WG        (100)
                                    7921s  7962s  8010m  8012   8012  
0                    R*8   WGC       
                                    7995a  8007m  8010a 
0BLOGIC              L     WGCHG     (110)
                                    7936s  7946s  8006  
0DESIGN              R*8   WGD       (100)
                                    7921s  7948s  8007   8012  
0                    R*8   XKC       
                                    7995a  8008m  8011a 
0                xf  R*8   ZCALC     
                                    8013  
0PARAMS              R*8   ZD        (100)
                                    7921s  7962s  8013m  8014  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0268
 R*8    Module:  PROVOL
0  Label    Line   Line Numbers where Referenced
0100      7994    7991   
0200      8009    8006   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0269
 R*8    Module:  PVALV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AREA      
                                    8112m  8113m  8113a  8114  
0                    R*8   AREAV     (100)
                                    8094s  8106m  8112  
0BLOGIC              L     CALCZ     (100)
                                    8042s  8052s  8108  
0BLOGIC              L     DESGN     (100)
                                    8042s  8052s  8098   8107  
0DESIGN              R*8   DK        (100)
                                    8027s  8054s  8099   8099   8099   8099   8101   8101   8101   8101   8101   8104   8104  
                                    8104  
0                xf  R*8   DMAX1     
                                    8113   8116  
0                xf  R*8   DSQRT     
                                    8099   8101   8106   8109   8114  
0DESIGN              R*8   FID       (100)
                                    8027s  8054s  8106  
0                    R*8   FP        
                                    8101m  8105m  8106  
0                    R*8   FPMAX     (100)
                                    8094s  8099m  8105   8109m  8114  
0                    R*8   FPR       
                                    8114m  8115a 
0                xf  R*8   FPRM2     
                                    8115  
0                    R*8   FX        
                                    8021s  8114  
0SCALAR              R*8   GC        
                                    8027s  8046s  8099   8101   8109  
0                    I     IND       
                                    8021s  8095   8096   8097   8098   8099   8099   8099   8099   8099   8099   8099   8101  
                                    8101   8101   8101   8101   8101   8101   8101   8101   8104   8104   8104   8104   8105  
                                    8105   8105   8106   8106   8106   8106   8107   8108   8108   8108   8109   8109   8109  
                                    8109   8109   8109   8109   8111   8111   8111   8111   8112   8114   8115   8116   8117  
                                    8118  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0270
 R*8    Module:  PVALV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     INDC      
                                    8021s  8112  
0                    I     LOC1      
                                    8095m  8115a 
0                    I     LOC2      
                                    8096m  8115a 
0                    I     LOC3      
                                    8097m  8115a 
0DYN                 R*8   PAREAC    (100)
                                    8027s  8081s  8112  
0DESIGN              R*8   PID       (100)
                                    8027s  8054s  8106  
0DESIGN              R*8   PRD       (100)
                                    8027s  8054s  8101   8101   8105  
0                    R*8   PRFAC     (100)
                                    8094s  8104m  8105   8111m  8116a 
0                    R*8   PRV       
                                    8115m  8116m  8116a  8117   8118  
0                    R*8   PX        
                                    8021s  8114   8117  
0PARAMS              R*8   R         (100)
                                    8027s  8068s  8108   8109  
0DESIGN              R*8   RD        (100)
                                    8027s  8054s  8099   8101   8108  
0SCALAR              R*8   S         
                                    8027s  8046s  8106   8114  
0SCALAR              R*8   SQF       
                                    8027s  8046s  8106   8114  
0DESIGN              R*8   TID       (100)
                                    8027s  8054s  8106a 
0                    R*8   TX        
                                    8021s  8114a 
0PARAMS              R*8   XK        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0271
 R*8    Module:  PVALV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    8027s  8068s  8109   8109   8109   8109   8111   8111   8111   8115a 
0PARAMS              R*8   ZI        (100)
                                    8027s  8068s  8109  
0DESIGN              R*8   ZID       (100)
                                    8027s  8054s  8099   8101  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0272
 R*8    Module:  PVALV 
0  Label    Line   Line Numbers where Referenced
0100      8108    8098   
0200      8112    8108   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0273
 R*8    Module:  PVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AREA      
                                    8224m  8225m  8225a  8226  
0                    R*8   AREAV     (100)
                                    8196s  8210m  8224  
0                xs  R*8   BLOCIN    
                                    8212c 
0BLOGIC              L     CALCZ     (100)
                                    8144s  8154s  8220   8231  
0DESIGN              R*8   CT        (100)
                                    8129s  8156s  8231  
0BLOGIC              L     DESGN     (100)
                                    8144s  8154s  8200   8211m 
0DESIGN              R*8   DK        (100)
                                    8129s  8156s  8203   8203   8203   8203   8205   8205   8205   8205   8205   8208   8208  
                                    8208  
0                xf  R*8   DMAX1     
                                    8225   8228  
0                xf  R*8   DSQRT     
                                    8203   8205   8210   8221   8226  
0PARAMS              R*8   FD        (100)
                                    8129s  8170s  8217   8219m  8233  
0PARAMS              R*8   FGES      (10)
                                    8129s  8170s  8214m  8216  
0PARAMS              R*8   FI        (100)
                                    8129s  8170s  8213   8214   8216m  8217m  8218   8219   8226  
0DESIGN              R*8   FID       (100)
                                    8129s  8156s  8210  
0                    R*8   FP        
                                    8205m  8209m  8210  
0                    R*8   FPMAX     (100)
                                    8196s  8203m  8209   8221m  8226  
0                    R*8   FPR       
                                    8226m  8227a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0274
 R*8    Module:  PVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   FPRM2     
                                    8227  
0FSUM$C              R*8   FSUM      (100,2)
                                    8129s  8192s  8214   8214  
0SCALAR              R*8   GC        
                                    8129s  8148s  8203   8205   8221  
0SCALAR              I     INCO      (10)
                                    8148s  8214   8216   8217   8218  
0                    I     IND       
                                    8123s  8197   8198   8199   8200   8201   8202a  8203   8203   8203   8203   8203   8203  
                                    8203   8205   8205   8205   8205   8205   8205   8205   8205   8205   8208   8208   8208  
                                    8208   8209   8209   8209   8210   8210   8210   8210   8211   8212a  8214   8216   8216  
                                    8217   8217   8217   8218   8218   8218   8218   8219   8219   8220   8220   8220   8221  
                                    8221   8221   8221   8221   8221   8221   8223   8223   8223   8223   8224   8226   8226  
                                    8226   8226   8227   8228   8229   8229   8230   8230   8231   8231   8231   8231   8231  
                                    8231   8232   8232   8232   8232   8232   8233   8233   8233   8234a 
0                    I     INDC      
                                    8123s  8224  
0                    I     LOC1      
                                    8197m  8227a 
0                    I     LOC2      
                                    8198m  8227a 
0                    I     LOC3      
                                    8199m  8227a 
0SCALAR              I     NCO       (10)
                                    8148s  8213   8214   8214   8214  
0SCALAR              I     NSYS      
                                    8148s  8213   8214   8214   8214   8214   8214   8216   8216   8217   8218  
0DYN                 R*8   PAREAC    (100)
                                    8129s  8183s  8224  
0DESIGN              R*8   PC        (100)
                                    8129s  8156s  8231  
0PARAMS              R*8   PD        (100)
                                    8129s  8170s  8229m  8231   8232  
0PARAMS              R*8   PI        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0275
 R*8    Module:  PVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    8129s  8170s  8226   8229  
0DESIGN              R*8   PID       (100)
                                    8129s  8156s  8210  
0DESIGN              R*8   PRD       (100)
                                    8129s  8156s  8205   8205   8209  
0                    R*8   PRFAC     (100)
                                    8196s  8208m  8209   8223m  8228a 
0                    R*8   PRV       
                                    8227m  8228m  8228a  8229  
0PARAMS              R*8   R         (100)
                                    8129s  8170s  8220   8221   8232  
0DESIGN              R*8   RD        (100)
                                    8129s  8156s  8203   8205   8220  
0SCALAR              R*8   S         
                                    8129s  8148s  8210   8226  
0                xs  R*8   SETIN     
                                    8202c 
0SCALAR              R*8   SQF       
                                    8129s  8148s  8210   8226   8232  
0                xs  R*8   TAUCAL    
                                    8234c 
0PARAMS              R*8   TD        (100)
                                    8129s  8170s  8230m  8231   8232  
0PARAMS              R*8   TI        (100)
                                    8129s  8170s  8226a  8230  
0DESIGN              R*8   TID       (100)
                                    8129s  8156s  8210a 
0BLOGIC              R*8   TIME      
                                    8129s  8154s  8214  
0PARAMS              R*8   VD        (100)
                                    8129s  8170s  8232m  8233  
0PARAMS              R*8   VI        (100)
                                    8129s  8170s  8218  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0276
 R*8    Module:  PVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   XK        (100)
                                    8129s  8170s  8221   8221   8221   8221   8223   8223   8223   8227a 
0                xf  R*8   ZCALC     
                                    8231  
0PARAMS              R*8   ZD        (100)
                                    8129s  8170s  8231m  8232  
0PARAMS              R*8   ZI        (100)
                                    8129s  8170s  8221  
0DESIGN              R*8   ZID       (100)
                                    8129s  8156s  8203   8205  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0277
 R*8    Module:  PVALVE
0  Label    Line   Line Numbers where Referenced
0100      8212    8200   
0110      8216    8213   
0200      8224    8220   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0278
 R*8    Module:  PVCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     INDC      
                                    8239s  8317   8318a  8318   8319a 
0                    I     INDM      
                                    8239s  8317   8318  
0                    R*8   OUT       
                                    8318m  8319a 
0PARAMS              R*8   PD        (100)
                                    8249s  8290s  8317   8318a 
0                xf  R*8   PIDC      
                                    8318  
0                 f  R*8   PVCONT    (INDC,INDM,VIC) 
                                    8239   8319m 
0PARAMS              R*8   SETP      (100)
                                    8249s  8290s  8317m  8318a 
0BLOGIC              R*8   TIME      
                                    8249s  8274s  8316  
0                xf  R*8   VALVE     
                                    8319  
0                    R*8   VIC       
                                    8239s  8318a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0279
 R*8    Module:  PVCONT
0  Label    Line   Line Numbers where Referenced
0100      8318    8316   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0280
 R*8    Module:  QCAL  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   A         (100)
                                    8357s  8412  
0DESIGN              R*8   CPC       (100)
                                    8330s  8357s  8403   8413  
0DESIGN              R*8   CPG       (100)
                                    8330s  8357s  8403   8403  
0                    R*8   DELT      
                                    8408m  8410   8410  
0                    R*8   DELT2     
                                    8409m  8410   8410  
0                xf  R*8   DLOG      
                                    8410  
0                xf  R*8   DMAX1     
                                    8408   8409   8410   8410a 
0                    R*8   DT        
                                    8403m  8404   8404m  8405  
0                    L     DUMMY     
                                    8398s  8401m 
0                    L     FCFL      
                                    8398s  8402m  8415m  8417  
0                    R*8   FCIN      
                                    8324s  8403   8413  
0                    R*8   FIN       
                                    8324s  8403  
0                    R*8   FOUT      
                                    8324s  8403  
0SCALAR              I     IMAX      
                                    8349s  8401a 
0                    I     IND       
                                    8324s  8403   8403   8403   8403   8405   8406   8406   8408   8409   8412   8412   8413  
                                    8413   8416   8416   8418  
0                    R*8   LEH       
                                    8395s  8414m  8415a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0281
 R*8    Module:  QCAL  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   LMTD      
                                    8397s  8410m  8412  
0                    R*8   Q         
                                    8412m  8413   8419  
0                 f  R*8   QCAL      (IND,FCIN,FIN,THT,FOUT) 
                                    8324   8419m 
0                xf  L     SERCH     
                                    8398s  8415  
0                xf  L     SSERCH    
                                    8398s  8401  
0DESIGN              R*8   TCI       (100)
                                    8330s  8357s  8405   8409   8413   8416   8416  
0                    R*8   THT       
                                    8324s  8403   8409  
0PARAMS              R*8   TI        (100)
                                    8330s  8371s  8403   8408  
0SCALAR              R*8   TOL       
                                    8330s  8349s  8414  
0          d         R*8   TWCL      (100)
                                    8399s  8400d  8406   8406   8418m 
0                    R*8   TWO       
                                    8405m  8406m  8408   8414   8415a  8416   8416m  8418  
0                    R*8   TWOC      
                                    8413m  8414   8415a 
0DESIGN              R*8   U         (100)
                                    8330s  8357s  8412  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0282
 R*8    Module:  QCAL  
0  Label    Line   Line Numbers where Referenced
0100      8407    8417   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0283
 R*8    Module:  QOLOQ 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     HI        
                                    8433s  8453m  8456m  8457   8458   8462m 
0          d         I     I         
                                    8433s  8436d  8446   8448   8450   8452   8456   8458m  8459   8460   8462  
0                    I     LO        
                                    8433s  8452m  8455m  8457   8458   8460m  8464   8464   8464   8464   8464   8464  
0                 f  R*8   QOLOQ     (RPMOR) 
                                    8424   8464m 
0          d         R*8   QOQ       (10)
                                    8435s  8438d  8464   8464   8464  
0          d         R*8   ROR       (10)
                                    8434s  8437d  8448   8450   8459   8464   8464   8464  
0                    R*8   RPMOR     
                                    8424s  8432s  8448   8450   8459   8464  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0284
 R*8    Module:  QOLOQ 
0  Label    Line   Line Numbers where Referenced
010       8452    8446   
020       8455    8448   
030       8457    8454   8461   8463   
040       8462    8459   
050       8464    8450   8457   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0285
 R*8    Module:  RAMP  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*8   RAMP      (XIN,RR,XLIM) 
                                    8470   8543m  8544m  8545   8545m  8546   8546m 
0                    R*8   RR        
                                    8470s  8544   8545   8546  
0SCALAR              R*8   T         
                                    8476s  8495s  8544  
0BLOGIC              R*8   TIME      
                                    8476s  8501s  8543   8544  
0                    R*8   XIN       
                                    8470s  8543   8544  
0                    R*8   XLIM      
                                    8470s  8545   8545   8546   8546  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0286
 R*8    Module:  RAMPSW
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  I     IABS      
                                    8626  
0                    I     IND       
                                    8551s  8626a  8629   8630  
0                    I     INDX      
                                    8626m  8628   8629   8630   8631  
0                xf  R*8   RAMP      
                                    8631  
0                 f  R*8   RAMPSW    (IND,XIN,RR,XLIM,YIN,YLIM) 
                                    8551   8627m  8631m 
0                    R*8   RR        
                                    8551s  8631a 
0          d         L     SWLOG     (100)
                                    8624s  8625d  8628   8629m  8630m  8631  
0                    R*8   XIN       
                                    8551s  8627   8631a 
0                    R*8   XLIM      
                                    8551s  8631a 
0                    R*8   YIN       
                                    8551s  8629   8630  
0                    R*8   YLIM      
                                    8551s  8629   8630  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0287
 R*8    Module:  RAMPSW
0  Label    Line   Line Numbers where Referenced
0100      8631    8628   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0288
 R*8    Module:  RANGE 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   PRMTR     
                                    8636s  8648  
0                 f  R*8   RANGE     (IND,RANGH,RANGL,PRMTR) 
                                    8636   8648m  8649   8649m  8650   8650m 
0                    R*8   RANGH     
                                    8636s  8648  
0                    R*8   RANGL     
                                    8636s  8648   8648  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0289
 R*8    Module:  RECLIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   BVALVE    
                                    8755  
0BLOGIC              L     CONTRL    (20)
                                    8683s  8693s  8758m  8760   8765  
0                xf  R*8   DMAX1     
                                    8747  
0                    L     DUMMY     
                                    8735s  8748m 
0                    R*8   FCAL      
                                    8755m  8757   8758a 
0PARAMS              R*8   FI2       (20)
                                    8668s  8709s  8747   8757   8758a  8759   8759m  8761   8763   8766  
0                xs  R*8   FSUM$S    
                                    8762c  8764c 
0                    R*8   FTURB     
                                    8747m  8748a 
0                xf  I     IABS      
                                    8740  
0SCALAR              I     IMAX      
                                    8687s  8748a 
0SCALAR              I     INCO      (10)
                                    8687s  8742  
0                    I     IND       
                                    8655s  8741   8743   8744   8745   8746   8746   8747   8748   8749   8751   8752   8753  
                                    8754   8755a  8755   8755   8755   8757   8758   8758   8758   8759   8759   8760   8760  
                                    8761   8761   8763   8763   8765   8766   8766   8767   8767   8767   8767  
0                    I     INDC      
                                    8655s  8755   8755   8755a 
0                    I     INDD      
                                    8655s  8741   8744   8751   8752   8755a  8763   8764a  8766   8766   8766  
0                    I     INDU      
                                    8740m  8741   8742m  8743   8753   8754   8761   8762a 
0                    I     INDX      
                                    8655s  8740   8740a  8741   8742   8743   8753   8754   8761   8762  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0290
 R*8    Module:  RECLIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         I     IPASS     (30)
                                    8736s  8738d  8745   8749m  8760m 
0                    R*8   LEH       
                                    8733s  8757m  8758a 
0SCALAR              I     NSYS      
                                    8687s  8742  
0TITLES              I     NVALV     
                                    8691s  8746   8746m 
0DYN                 R*8   PAREAC    (100)
                                    8668s  8722s  8755a 
0PARAMS              R*8   PD        (100)
                                    8668s  8709s  8754   8766  
0PARAMS              R*8   PI        (100)
                                    8668s  8709s  8751   8753   8766  
0          d         R*8   SDPDC     (30)
                                    8737s  8739d 
0                xf  L     SERCH     
                                    8735s  8758  
0                xf  L     SSERCH    
                                    8735s  8748  
0DESIGN              R*8   TAUV      (100)
                                    8668s  8695s  8755a 
0PARAMS              R*8   TD        (100)
                                    8668s  8709s  8752  
0SCALAR              R*8   TOL       
                                    8668s  8687s  8757  
0PARAMS              R*8   VD        (100)
                                    8668s  8709s  8766  
0PARAMS              R*8   VPD       (20)
                                    8668s  8709s  8753m  8754m  8755a  8767  
0PARAMS              R*8   VPI       (20)
                                    8668s  8709s  8751m  8755a  8767  
0PARAMS              R*8   VQI       (20)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0291
 R*8    Module:  RECLIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    8668s  8709s  8766m  8767  
0PARAMS              R*8   VTI       (20)
                                    8668s  8709s  8752m  8755a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0292
 R*8    Module:  RECLIN
0  Label    Line   Line Numbers where Referenced
0100      8751    8745   
0200      8760    8750   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0293
 R*8    Module:  REDAT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0            i       R*8   DAT       (1020)
                                    8772s  8774s  8775i 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0294
 R*8    Module:  RINV  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   PRMTR     
                                    8780s  8792  
0                    R*8   RANGH     
                                    8780s  8792   8794   8794  
0                    R*8   RANGL     
                                    8780s  8792   8792   8793   8793  
0                 f  R*8   RINV      (IND,RANGH,RANGL,PRMTR) 
                                    8780   8792m  8793   8793m  8794   8794m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0295
 R*8    Module:  RLDLG 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DEXP      
                                    8893   8894   8894  
0                    I     IND       
                                    8799s  8889   8890   8890   8891   8891   8894   8894   8894   8894   8896  
0                 f  R*8   RLDLG     (IND,X,TAULD,TAULG) 
                                    8799   8896m 
0SCALAR              R*8   T         
                                    8822s  8841s  8892   8893  
0                    R*8   TAULD     
                                    8799s  8889   8896  
0                    R*8   TAULG     
                                    8799s  8889   8892   8893   8896  
0BLOGIC              R*8   TIME      
                                    8822s  8847s  8890   8891  
0DYN                 R*8   TIMR      (2,2700)
                                    8822s  8876s  8891m  8894m  8894   8896  
0                    R*8   X         
                                    8799s  8889   8896  
0DYN                 R*8   XT        (2,2700)
                                    8822s  8876s  8889m  8890m  8890   8891   8894   8894  
0                    R*8   Z1        
                                    8892m  8893a  8894a  8894a 
0                    R*8   Z2        
                                    8893m  8894   8894  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0296
 R*4    Module:  RPMVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0297
 R*4    Module:  RUN   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0298
 R*8    Module:  SAVE  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   CKP       (100)
                                    8920s  8974s  9002   9003m 
0DESIGN              R*8   DL        (100)
                                    8920s  8947s  8993  
0DYN                 R*8   ERR       (100)
                                    8920s  8974s  9003  
0                    I     I         
                                    8987s  8988m  8989   8989   8990   8990  
0                    I     J         
                                    8987s  8991m  8993   8993   8994   8994   8995   8995   8996   8996   8997   8997   8998  
                                    8998   8999   8999   9000   9000   9001   9001   9002   9002   9003   9003  
0DYN                 R*8   PIDO      (100)
                                    8920s  8974s  9001  
0DYN                 R*8   SNDO      (3,100)
                                    8920s  8974s  8999m  8999   9000m  9000  
0DYN                 R*8   STIM      (2,100)
                                    8920s  8974s  8996m  8996  
0DYN                 R*8   TIMR      (2,2700)
                                    8920s  8974s  8990m  8990  
0DYN                 R*8   TINT      (2,100)
                                    8920s  8974s  8995m  8995  
0DYN                 R*8   XI        (3,100)
                                    8920s  8974s  8997m  8997   8998m  8998  
0DYN                 R*8   XP        (2,100)
                                    8920s  8974s  8994m  8994  
0DYN                 R*8   XT        (2,2700)
                                    8920s  8974s  8989m  8989  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0299
 R*8    Module:  SAVE  
0  Label    Line   Line Numbers where Referenced
0100      8990    8988   
0200      9003    8991   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0300
 R*8    Module:  SCFAC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   BETAD     
                                    9084m  9085  
0DESIGN              R*8   DK        (100)
                                    9014s  9041s  9081   9081  
0                xf  R*8   DLOG      
                                    9087   9087  
0DESIGN              R*8   EFD       (100)
                                    9014s  9041s  9081  
0                    R*8   EX        
                                    9087m  9088  
0DESIGN              R*8   HDD       (100)
                                    9014s  9041s  9082  
0                    R*8   HDZR      
                                    9082m  9084  
0                    I     IND       
                                    9008s  9081   9081   9081   9082   9082   9084   9085   9085   9087   9087   9088  
0                    R*8   PEXPD     
                                    9081m  9085   9085   9088  
0DESIGN              R*8   PRD       (100)
                                    9014s  9041s  9085   9087a 
0DESIGN              R*8   RD        (100)
                                    9014s  9041s  9082  
0                    R*8   TAVG      
                                    9008s  9084  
0DESIGN              R*8   TRD       (100)
                                    9014s  9041s  9087a 
0DESIGN              R*8   XSTG      (100)
                                    9014s  9041s  9084  
0                    R*8   ZAVG      
                                    9008s  9082  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0301
 R*8    Module:  SDLVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                    9177c 
0BLOGIC              L     CALCZ     (100)
                                    9118s  9128s  9193  
0DESIGN              R*8   CT        (100)
                                    9103s  9130s  9193  
0BLOGIC              L     DESGN     (100)
                                    9118s  9128s  9172   9175m 
0PARAMS              R*8   FD        (100)
                                    9103s  9144s  9179   9190m  9197   9198  
0PARAMS              R*8   FEX       (100)
                                    9103s  9144s  9182   9187  
0PARAMS        o     R*8   FI        (100)
                                    9103s  9144s  9182m  9185o  9185o  9189m  9190  
0PARAMS              R*8   FOLI      (100)
                                    9103s  9144s  9179m  9189   9192a 
0FSUM$C              R*8   FSUM      (100,2)
                                    9103s  9166s  9189   9198  
0                xs  R*8   FSUM$S    
                                    9188c 
0                    I     IND       
                                    9093s  9172   9173a  9174   9175   9176   9177a  9178   9179   9179   9180   9180   9181  
                                    9181   9182   9183   9185   9187   9187   9188a  9189   9189   9189   9190   9190   9191  
                                    9191   9191   9191   9191   9192a  9192   9192   9193   9193   9193   9193   9193   9193  
                                    9194   9194   9194   9194   9194   9195   9195   9195   9195   9195   9195   9197   9197  
                                    9197   9198   9198   9198  
0                    I     INDC      
                                    9093s  9184a 
0                    I     INDL      
                                    9093s  9174   9187  
0                    I     INDS      
                                    9093s  9174   9182   9183   9184a  9185   9185  
0IOUT                I     IOUT      
                                    9170s  9185  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0302
 R*8    Module:  SDLVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              I     NSYS      
                                    9122s  9185  
0DESIGN              R*8   PC        (100)
                                    9103s  9130s  9193  
0PARAMS              R*8   PD        (100)
                                    9103s  9144s  9180m  9183m  9183   9191   9193   9194   9195  
0PARAMS        o     R*8   PI        (100)
                                    9103s  9144s  9180   9185o 
0PARAMS              R*8   R         (100)
                                    9103s  9144s  9191   9194   9195  
0                xs  R*8   SETIN     
                                    9173c 
0SCALAR              R*8   SQF       
                                    9103s  9122s  9191   9194   9195  
0                xs  R*8   STREAM    
                                    9184c 
0PARAMS              R*8   TD        (100)
                                    9103s  9144s  9181m  9191   9193   9194   9195  
0PARAMS              R*8   TI        (100)
                                    9103s  9144s  9181  
0BLOGIC              R*8   TIME      
                                    9103s  9128s  9181   9190   9195  
0BLOGIC              L     TRACER    (110)
                                    9118s  9128s  9185  
0PARAMS              R*8   VD        (100)
                                    9103s  9144s  9191m  9192a  9194m  9197  
0                xs  R*8   VHTXFR    
                                    9192c 
0DESIGN              R*8   VOL       (100)
                                    9103s  9130s  9195  
0PARAMS              R*8   XK        (100)
                                    9103s  9144s  9176   9178m 
0                    R*8   XKSV      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0303
 R*8    Module:  SDLVOL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9176m  9178  
0                xf  R*8   ZCALC     
                                    9193  
0PARAMS              R*8   ZD        (100)
                                    9103s  9144s  9191   9193m  9194   9195  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0304
 R*8    Module:  SDLVOL
0  Label    Line   Line Numbers where Referenced
0100      9176    9172   
02000     9186    9185   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0305
 R*8    Module:  SETIN 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     CALCZ     (100)
                                    9224s  9234s  9276m  9277   9278   9279m 
0DESIGN              R*8   CT        (100)
                                    9209s  9236s  9277   9278  
0DESIGN              R*8   DK        (100)
                                    9209s  9236s  9280  
0DESIGN              R*8   FDD       (100)
                                    9209s  9236s  9288  
0DESIGN              R*8   FID       (100)
                                    9209s  9236s  9286  
0                    R*8   FLOSQ     
                                    9294m  9295   9295  
0                    I     IND       
                                    9203s  9276   9276   9276   9277   9277   9277   9277   9277   9277   9278   9278   9278  
                                    9278   9278   9278   9279   9279   9280   9280   9281   9281   9282   9282   9283   9283  
                                    9284   9284   9284   9285   9285   9285   9285   9286   9286   9286   9287   9287   9287  
                                    9287   9287   9288   9288   9288   9289   9289   9289   9290   9290   9290   9291   9291  
                                    9291   9292   9293   9293   9294a  9295   9295   9295   9295   9296   9296   9297   9297  
0SCALAR              I     INTB      (10)
                                    9228s  9284  
0SCALAR              I     NSYS      
                                    9228s  9284  
0DESIGN              R*8   PC        (100)
                                    9209s  9236s  9276   9277   9278  
0DESIGN              R*8   PDD       (100)
                                    9209s  9236s  9278   9287   9290   9295  
0DESIGN              R*8   PID       (100)
                                    9209s  9236s  9277   9285   9290   9293   9295  
0DESIGN              R*8   PRD       (100)
                                    9209s  9236s  9290m  9293  
0DESIGN              R*8   RD        (100)
                                    9209s  9236s  9281m  9283   9284   9287  
0                    R*8   RX        
                                    9283m  9284m  9285  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0306
 R*8    Module:  SETIN 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   SFLAVG    
                                    9294  
0SCALAR              R*8   SQF       
                                    9209s  9228s  9285   9287  
0DESIGN              R*8   TDD       (100)
                                    9209s  9236s  9278   9287   9289  
0DESIGN              R*8   TID       (100)
                                    9209s  9236s  9277   9285   9289  
0DESIGN              R*8   VDD       (100)
                                    9209s  9236s  9287m  9288   9291  
0DESIGN              R*8   VID       (100)
                                    9209s  9236s  9279   9285m  9286   9291   9295  
0DESIGN              R*8   WGD       (100)
                                    9209s  9236s  9281   9282  
0                xf  R*8   ZCALC     
                                    9277   9278  
0DESIGN              R*8   ZDD       (100)
                                    9209s  9236s  9278m  9287   9297  
0DESIGN              R*8   ZID       (100)
                                    9209s  9236s  9276   9277m  9285   9296  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0307
 R*8    Module:  SETIN 
0  Label    Line   Line Numbers where Referenced
0100      9296    9293   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0308
 R*8    Module:  SETINT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     I         
                                    9376m  9377   9377  
0TITLES              I     ICONFG    (100)
                                    9331s  9389  
0TITLES              I     ICONT     (100)
                                    9331s  9391  
0                    I     II        
                                    9384m  9385   9385  
0SCALAR              I     IMAX      
                                    9327s  9395  
0SCALAR              I     INCO      (10)
                                    9327s  9381  
0SCALAR              I     INTB      (10)
                                    9327s  9385  
0SCALAR              I     IOL       
                                    9327s  9394  
0SCALAR              I     JCON      (10)
                                    9327s  9379  
0                    I     JJ        
                                    9386m  9387   9387  
0                    I     KK        
                                    9388m  9389   9389  
0                    I     L         
                                    9378m  9379   9379  
0TITLES              I     LCONT     (100)
                                    9331s  9393  
0                    I     LL        
                                    9390m  9391   9391  
0                    I     M         
                                    9380m  9381   9381  
0                    I     MM        
                                    9392m  9393   9393  
0                    I     N         
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0309
 R*8    Module:  SETINT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9382m  9383   9383  
0SCALAR              I     NCO       (10)
                                    9327s  9383  
0SCALAR              I     NIT       (10)
                                    9327s  9377  
0SCALAR              I     NTB       (10)
                                    9327s  9387  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0310
 R*8    Module:  SETINT
0  Label    Line   Line Numbers where Referenced
010       9377    9376   
040       9379    9378   
050       9381    9380   
060       9383    9382   
070       9385    9384   
080       9387    9386   
090       9389    9388   
0100      9391    9390   
0200      9393    9392   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0311
 R*8    Module:  SETLOG
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     BACK      
                                    9421s  9431s  9479  
0                    I     I         
                                    9474m  9475   9475   9476   9476  
0BLOGIC              L     RAMPS     
                                    9421s  9431s  9478  
0BLOGIC              L     TRACER    (110)
                                    9421s  9431s  9475  
0BLOGIC              L     WGCHG     (110)
                                    9421s  9431s  9476  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0312
 R*8    Module:  SETLOG
0  Label    Line   Line Numbers where Referenced
010       9477    9474   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0313
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    ?     p         
                                    9487m 
0                    ?     x         
                                    9486m 
0                    ?     y         
                                    9488m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0314
 I      Module:  MAIN  
0  Label    Line   Line Numbers where Referenced
01        9494     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0315
 R*8    Module:  SETVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   A         (100)
                                    9505s  9532s  9597  
0DYN                 R*8   BIAS      (100)
                                    9505s  9559s  9618  
0DESIGN              R*8   BRGL      (100)
                                    9505s  9532s  9662  
0DYN                 R*8   CLIM      (100)
                                    9505s  9559s  9610  
0DESIGN              R*8   CPC       (100)
                                    9505s  9532s  9602  
0DYN                 R*8   CPDD      (100)
                                    9505s  9559s  9621  
0DYN                 R*8   CPID      (100)
                                    9505s  9559s  9620  
0DESIGN              R*8   CT        (100)
                                    9505s  9532s  9627  
0DYN                 R*8   CTDD      (100)
                                    9505s  9559s  9622  
0DYN                 R*8   CTID      (100)
                                    9505s  9559s  9619  
0DESIGN              R*8   CV        (100)
                                    9505s  9532s  9606  
0DYN                 R*8   DERT      (100)
                                    9505s  9559s  9609  
0DYN                 R*8   DIFFD     (100)
                                    9505s  9559s  9616  
0DESIGN              R*8   DK        (100)
                                    9505s  9532s  9600  
0DESIGN              R*8   DOTN      (10)
                                    9505s  9532s  9628  
0SCALAR              R*8   DQIN      
                                    9505s  9524s  9654  
0DESIGN              R*8   EFD       (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0316
 R*8    Module:  SETVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9505s  9532s  9591  
0DYN                 R*8   ERSP      (100)
                                    9505s  9559s  9633  
0DESIGN              R*8   FC        (100)
                                    9505s  9532s  9605  
0DESIGN              R*8   FDD       (100)
                                    9505s  9532s  9595  
0PARAMS              R*8   FEX       (100)
                                    9505s  9546s  9629  
0PARAMS              R*8   FGES      (10)
                                    9505s  9546s  9625  
0PARAMS              R*8   FI2       (20)
                                    9505s  9546s  9659  
0DESIGN              R*8   FID       (100)
                                    9505s  9532s  9594  
0DESIGN              R*8   GHPD      (100)
                                    9505s  9532s  9589  
0DESIGN              R*8   HDD       (100)
                                    9505s  9532s  9590  
0                    I     I         
                                    9635m  9636   9636  
0                    I     IND       
                                    9573m  9575   9575   9576   9576   9577   9577   9578   9578   9579   9579   9580   9580  
                                    9581   9581   9582   9582   9583   9583   9584   9584   9585   9585   9586   9586   9587  
                                    9587   9588   9588   9589   9589   9590   9590   9591   9591   9592   9592   9593   9593  
                                    9594   9594   9595   9595   9596   9596   9597   9597   9598   9598   9599   9599   9600  
                                    9600   9601   9601   9602   9602   9603   9603   9604   9604   9605   9605   9606   9606  
                                    9607   9607   9608   9608   9609   9609   9610   9610   9611   9611   9612   9612   9612  
                                    9613   9613   9614   9614   9615   9615   9616   9616   9617   9617   9618   9618   9619  
                                    9619   9620   9620   9621   9621   9622   9622   9623   9623   9624   9624   9625   9625  
                                    9625   9626   9626   9627   9627   9628   9628   9628   9629   9629   9630   9630   9631  
                                    9631   9632   9632   9633   9633   9634   9634   9636   9636   9638   9638   9640   9640  
                                    9641   9641   9642   9642   9643   9643   9644   9644   9645   9646   9646   9647   9647  
                                    9648   9648   9649   9649   9650   9650   9651   9651   9653   9653   9655   9655   9655  
                                    9656   9656   9657   9657   9658   9658   9659   9659   9659   9661   9661   9662   9662  
                                    9663   9663  
0                    I     J         
                                    9637m  9638   9638  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0317
 R*8    Module:  SETVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     K         
                                    9639m  9640   9640  
0DYN                 R*8   PAREAC    (100)
                                    9505s  9559s  9631  
0DESIGN              R*8   PC        (100)
                                    9505s  9532s  9626  
0PARAMS              R*8   PD        (100)
                                    9505s  9546s  9578  
0DESIGN              R*8   PDD       (100)
                                    9505s  9532s  9584  
0DYN                 R*8   PDEDV     (100)
                                    9505s  9559s  9644  
0DYN                 R*8   PDIDV     (100)
                                    9505s  9559s  9643  
0PARAMS              R*8   PEX       (100)
                                    9505s  9546s  9630  
0DESIGN              R*8   PFLO      (100)
                                    9505s  9532s  9599  
0PARAMS              R*8   PI        (100)
                                    9505s  9546s  9575  
0DESIGN              R*8   PID       (100)
                                    9505s  9532s  9581  
0PARAMS              R*8   POPEN     (100)
                                    9505s  9546s  9624  
0SCALAR              R*8   PP        (10)
                                    9505s  9524s  9612  
0PARAMS              R*8   PR        (100)
                                    9505s  9546s  9656  
0DYN                 R*8   PROP      (100)
                                    9505s  9559s  9607  
0PARAMS              R*8   PST       (100)
                                    9505s  9546s  9658  
0DYN                 R*8   QDES      (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0318
 R*8    Module:  SETVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9505s  9559s  9623  
0DESIGN              R*8   QSGD      (100)
                                    9505s  9532s  9604  
0DESIGN              R*8   QSTD      (100)
                                    9505s  9532s  9603  
0DYN                 R*8   RANGH     (100)
                                    9505s  9559s  9614  
0DYN                 R*8   RANGL     (100)
                                    9505s  9559s  9613  
0DYN                 R*8   RATIO     (100)
                                    9505s  9559s  9617  
0DYN                 R*8   REST      (100)
                                    9505s  9559s  9608  
0PARAMS              R*8   RPM       (100)
                                    9505s  9546s  9657  
0DESIGN              R*8   RPMD      (100)
                                    9505s  9532s  9592  
0DYN                 R*8   SDEDV     (100)
                                    9505s  9559s  9642  
0DYN                 R*8   SDIDV     (100)
                                    9505s  9559s  9641  
0PARAMS              R*8   SETP      (100)
                                    9505s  9546s  9611  
0SCALAR              R*8   SHINER    (10)
                                    9505s  9524s  9655  
0DESIGN              R*8   SMR       (100)
                                    9505s  9532s  9615  
0PARAMS              R*8   SVA       (100)
                                    9505s  9546s  9653  
0DYN                 R*8   TAUD      (100)
                                    9505s  9559s  9634  
0DESIGN              R*8   TAUV      (100)
                                    9505s  9532s  9632  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0319
 R*8    Module:  SETVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   TCI       (100)
                                    9505s  9532s  9598  
0PARAMS              R*8   TD        (100)
                                    9505s  9546s  9579  
0DESIGN              R*8   TDD       (100)
                                    9505s  9532s  9585  
0PARAMS              R*8   TI        (100)
                                    9505s  9546s  9576  
0DESIGN              R*8   TID       (100)
                                    9505s  9532s  9582  
0BLOGIC              R*8   TIME      
                                    9505s  9530s  9574  
0SCALAR              R*8   TOL       
                                    9505s  9524s  9660  
0PARAMS              R*8   TOR       (100)
                                    9505s  9546s  9661  
0DESIGN              R*8   U         (100)
                                    9505s  9532s  9596  
0PARAMS              R*8   VCUTI     (100,10)
                                    9505s  9546s  9638  
0PARAMS              R*8   VCUTO     (100,10)
                                    9505s  9546s  9640  
0DESIGN              R*8   VFID      (20)
                                    9505s  9532s  9649  
0DESIGN              R*8   VK        (20)
                                    9505s  9532s  9650  
0DESIGN              R*8   VMW       (20)
                                    9505s  9532s  9651  
0DESIGN              R*8   VOL       (100)
                                    9505s  9532s  9593  
0DESIGN              R*8   VPDD      (20)
                                    9505s  9532s  9647  
0PARAMS              R*8   VPFLO     (100,10)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0320
 R*8    Module:  SETVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9505s  9546s  9636  
0DESIGN              R*8   VPID      (20)
                                    9505s  9532s  9646  
0DESIGN              R*8   VTID      (20)
                                    9505s  9532s  9648  
0PARAMS              R*8   WG        (100)
                                    9505s  9546s  9587  
0DESIGN              R*8   WGD       (100)
                                    9505s  9532s  9588  
0DESIGN              R*8   WIND      (100)
                                    9505s  9532s  9663  
0PARAMS              R*8   XK        (100)
                                    9505s  9546s  9601  
0PARAMS              R*8   ZD        (100)
                                    9505s  9546s  9580  
0DESIGN              R*8   ZDD       (100)
                                    9505s  9532s  9586  
0PARAMS              R*8   ZI        (100)
                                    9505s  9546s  9577  
0DESIGN              R*8   ZID       (100)
                                    9505s  9532s  9583  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0321
 R*8    Module:  SETVAR
0  Label    Line   Line Numbers where Referenced
010       9636    9635   
020       9638    9637   
030       9640    9639   
040       9652    9645   
0100      9664    9573   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0322
 R*8    Module:  SFLAVG
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     DESGN     (100)
                                    9690s  9700s  9758  
0PARAMS              R*8   FD        (100)
                                    9675s  9716s  9764   9765  
0DESIGN              R*8   FDD       (100)
                                    9675s  9702s  9760   9761  
0PARAMS              R*8   FI        (100)
                                    9675s  9716s  9763   9764  
0DESIGN              R*8   FID       (100)
                                    9675s  9702s  9759   9760  
0                    I     I         
                                    9748m  9749   9750  
0                    I     IND       
                                    9669s  9746   9747   9749   9750   9752   9754   9756   9758   9759   9759   9760   9760  
                                    9760   9761   9761   9763   9763   9764   9764   9764   9765   9765  
0          d         L     LEQ       (100)
                                    9742s  9744d  9752m  9760   9764  
0          d         L     LGT       (100)
                                    9742s  9744d  9756m  9761   9765  
0          d         L     LLT       (100)
                                    9742s  9744d  9754m  9759   9763  
0          d         I     NPASS     (100)
                                    9743s  9745d  9746   9747m 
0SCALAR              I     NX        (20,100)
                                    9694s  9749   9750  
0                 f  R*8   SFLAVG    (IND) 
                                    9669   9759m  9760m  9761m  9763m  9764m  9765m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0323
 R*8    Module:  SFLAVG
0  Label    Line   Line Numbers where Referenced
0100      9751    9748   
0101      9754    9749   
0102      9756    9750   
0200      9757    9746   9753   9755   
0300      9763    9758   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0324
 R*8    Module:  SGCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   BIAS      (100)
                                    9782s  9836s  9862  
0DYN                 R*8   CPID      (100)
                                    9782s  9836s  9854  
0DYN                 R*8   CTID      (100)
                                    9782s  9836s  9854   9860  
0DYN                 R*8   DIFF      (100)
                                    9782s  9836s  9858m  9859m  9859   9860m  9860   9861m  9861a  9862  
0DYN                 R*8   DIFFD     (100)
                                    9782s  9836s  9854   9859  
0                xf  R*8   DMIN1     
                                    9859   9861   9864  
0                    R*8   DP        
                                    9863m  9864m  9864   9865a 
0                    I     INDC      
                                    9770s  9853   9854   9854   9854   9854   9854   9856   9858   9858   9859   9859   9859  
                                    9860   9860   9860   9861   9861   9862   9862   9862   9862   9864   9865a  9865   9866  
                                    9867a  9869   9869   9869  
0                    I     INDM1     
                                    9770s  9854   9858   9858   9858   9858   9860  
0                    I     INDM2     
                                    9770s  9863  
0                    I     INDM3     
                                    9770s  9863  
0          d         I     NN        (100)
                                    9849s  9851d  9853   9856m 
0          d         R*8   OC        (100)
                                    9850s  9852d  9854m  9858  
0                    R*8   OUT       
                                    9865m  9867a  9869a 
0PARAMS              R*8   PD        (100)
                                    9782s  9823s  9863  
0PARAMS              R*8   PI        (100)
                                    9782s  9823s  9858   9863  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0325
 R*8    Module:  SGCONT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   PIDC      
                                    9865  
0DYN                 R*8   QDES      (100)
                                    9782s  9836s  9854  
0PARAMS              R*8   QI        (100)
                                    9782s  9823s  9858  
0DYN                 R*8   RATIO     (100)
                                    9782s  9836s  9862  
0PARAMS              R*8   SETP      (100)
                                    9782s  9823s  9862m  9865a 
0                 f  R*8   SGCONT    (INDC,INDM1,INDM2,INDM3,VIC) 
                                    9770   9867m  9869m 
0                xf  R*8   SLEWC     
                                    9869  
0DESIGN              R*8   SMR       (100)
                                    9782s  9809s  9864  
0DESIGN              R*8   TAUV      (100)
                                    9782s  9809s  9866  
0DESIGN              R*8   TCLOSE    (100)
                                    9782s  9809s  9869a 
0PARAMS              R*8   TI        (100)
                                    9782s  9823s  9858   9860  
0DESIGN              R*8   TOPEN     (100)
                                    9782s  9809s  9869a 
0                xf  R*8   VALVE     
                                    9867  
0                    R*8   VIC       
                                    9770s  9865a 
0PARAMS              R*8   WG        (100)
                                    9782s  9823s  9858  
0DESIGN              R*8   WGD       (100)
                                    9782s  9809s  9854  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0326
 R*8    Module:  SGCONT
0  Label    Line   Line Numbers where Referenced
0100      9857    9853   
0200      9869    9866   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0327
 R*8    Module:  SGCTDO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,DIFFR    
                                    9950d 
0DYN                 R*8   BIAS      (100)
                                    9880s  9934s  9963  
0DYN                 R*8   CPDD      (100)
                                    9880s  9934s  9952   9954  
0DYN                 R*8   CTDD      (100)
                                    9880s  9934s  9952   9954  
0DYN                 R*8   DIFF      (100)
                                    9880s  9934s  9957m  9959m  9959   9960m  9960   9962m  9962a  9963  
0DYN                 R*8   DIFFD     (100)
                                    9880s  9934s  9952   9959  
0                    R*8   DIFFR     (100)
                                    9948s  9954m  9960  
0                xf  R*8   DMIN1     
                                    9959   9962   9965  
0                    R*8   DP        
                                    9964m  9965m  9965   9966a 
0                    I     INDC      
                                    9874s  9951   9952   9952   9952   9952   9952   9954   9954   9954   9955   9957   9957  
                                    9959   9959   9959   9960   9960   9960   9962   9962   9963   9963   9963   9963   9965  
                                    9966a  9966   9967a 
0                    I     INDM1     
                                    9874s  9954   9954   9960   9960  
0                    I     INDM2     
                                    9874s  9964  
0                    I     INDM3     
                                    9874s  9964  
0                    I     INDM4     
                                    9874s  9952   9957   9957   9957   9957   9960   9960  
0          d         I     NN        (100)
                                    9947s  9949d  9951   9955m 
0          d         R*8   OC        (100)
                                    9948s  9950d  9952m  9957  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0328
 R*8    Module:  SGCTDO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   OUT       
                                    9966m  9967a 
0PARAMS              R*8   PD        (100)
                                    9880s  9921s  9957   9960   9964  
0PARAMS              R*8   PI        (100)
                                    9880s  9921s  9960   9964  
0DESIGN              R*8   PID       (100)
                                    9880s  9907s  9954  
0                xf  R*8   PIDC      
                                    9966  
0PARAMS              R*8   QD        (100)
                                    9880s  9921s  9957  
0DYN                 R*8   QDES      (100)
                                    9880s  9934s  9952  
0DYN                 R*8   RATIO     (100)
                                    9880s  9934s  9963  
0PARAMS              R*8   SETP      (100)
                                    9880s  9921s  9963m  9966a 
0                 f  R*8   SGCTDO    (INDC,INDM1,INDM2,INDM3,INDM4,VIC) 
                                    9874   9967m 
0DESIGN              R*8   SMR       (100)
                                    9880s  9907s  9965  
0PARAMS              R*8   TD        (100)
                                    9880s  9921s  9957   9960  
0PARAMS              R*8   TI        (100)
                                    9880s  9921s  9960  
0DESIGN              R*8   TID       (100)
                                    9880s  9907s  9954  
0                xf  R*8   VALVE     
                                    9967  
0                    R*8   VIC       
                                    9874s  9966a 
0PARAMS              R*8   WG        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0329
 R*8    Module:  SGCTDO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9880s  9921s  9957  
0DESIGN              R*8   WGD       (100)
                                    9880s  9907s  9952  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0330
 R*8    Module:  SGCTDO
0  Label    Line   Line Numbers where Referenced
0100      9956    9951   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0331
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    ?     =         
                                    9975m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0332
 I      Module:  MAIN  
0  Label    Line   Line Numbers where Referenced
01        9975     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0333
 R*8    Module:  SILNCR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0BLOGIC              L     CALCZ     (100)
                                    9998s 10008s 10054m 10055  10056  10057m 10087  10096  
0DESIGN              R*8   CT        (100)
                                    9983s 10010s 10055  10056  10087  10096  
0PARAMS              R*8   DELP      (100)
                                    9983s 10024s 10090m 10091  
0BLOGIC              L     DESGN     (100)
                                    9998s 10008s 10053  10071m 
0DESIGN              R*8   DK        (100)
                                    9983s 10010s 10058  
0                    L     DUMMY     
                                   10050s 10076m 
0                    L     FCFL      
                                   10050s 10093m 10095  
0PARAMS              R*8   FD        (100)
                                    9983s 10024s 10079m 10098  
0DESIGN              R*8   FDD       (100)
                                    9983s 10010s 10064  
0PARAMS              R*8   FI        (100)
                                    9983s 10024s 10078m 10079  10082  10089  
0DESIGN              R*8   FID       (100)
                                    9983s 10010s 10062  
0PARAMS              R*8   FOLI      (100)
                                    9983s 10024s 10077m 10083a 10084a 
0FSUM$C              R*8   FSUM      (100,2)
                                    9983s 10046s 10078  
0SCALAR              I     IMAX      
                                   10002s 10076a 
0                    I     IND       
                                    9980s 10053  10054  10054  10054  10055  10055  10055  10055  10055  10055  10056  10056  
                                   10056  10056  10056  10056  10057  10057  10058  10058  10059  10059  10060  10060  10061  
                                   10061  10061  10061  10061  10062  10062  10062  10063  10063  10063  10063  10063  10064  
                                   10064  10064  10065  10065  10066  10066  10067  10067  10067  10067  10067  10067  10067  
                                   10069  10070  10070  10071  10072  10073  10073  10074  10077  10078  10078  10079  10079  
                                   10080  10080  10081  10081  10082  10083a 10083  10084a 10084  10085  10085  10086  10086  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0334
 R*8    Module:  SILNCR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   10087  10087  10087  10087  10087  10087  10088  10088  10088  10088  10088  10089  10089  
                                   10089  10090  10090  10090  10090  10090  10090  10091  10091  10092  10093  10093  10094  
                                   10094  10096  10096  10096  10096  10096  10096  10097  10097  10097  10097  10097  10098  
                                   10098  10098  
0                    R*8   LEH       
                                   10048s 10092m 10093a 
0                xs  I     MOLWT     
                                   10083c 
0          d         R*8   OC        (100)
                                   10051s 10052d 10067m 10090  
0DESIGN              R*8   PC        (100)
                                    9983s 10010s 10054  10055  10056  10087  10096  
0PARAMS              R*8   PD        (100)
                                    9983s 10024s 10073m 10092  10093  10096  10097  
0                    R*8   PDCAL     
                                   10091m 10092  10093  
0DESIGN              R*8   PDD       (100)
                                    9983s 10010s 10056  10063  10067  10073  
0PARAMS              R*8   PI        (100)
                                    9983s 10024s 10070m 10074  10087  10088  10090  10091  10093a 10094  10094m 
0DESIGN              R*8   PID       (100)
                                    9983s 10010s 10055  10061  10067  10067  10070  
0                    R*8   PTURB     
                                   10074m 10075  10075m 10076a 
0PARAMS              R*8   QI        (100)
                                    9983s 10024s 10089m 10090  
0DESIGN              R*8   QID       (100)
                                    9983s 10010s 10062m 10067  
0PARAMS              R*8   R         (100)
                                    9983s 10024s 10086m 10088  10097  
0DESIGN              R*8   RD        (100)
                                    9983s 10010s 10060m 10061  10063  
0                xf  L     SERCH     
                                   10050s 10093  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0335
 R*8    Module:  SILNCR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   SQF       
                                    9983s 10002s 10061  10063  10088  10097  
0                xf  L     SSERCH    
                                   10050s 10076  
0PARAMS              R*8   TD        (100)
                                    9983s 10024s 10080m 10085  10096  10097  
0DESIGN              R*8   TDD       (100)
                                    9983s 10010s 10056  10063  10080  
0PARAMS              R*8   TI        (100)
                                    9983s 10024s 10085m 10087  10088  10090  
0DESIGN              R*8   TID       (100)
                                    9983s 10010s 10055  10061  10067  
0SCALAR              R*8   TOL       
                                    9983s 10002s 10092  
0PARAMS              R*8   VD        (100)
                                    9983s 10024s 10097m 10098  
0DESIGN              R*8   VDD       (100)
                                    9983s 10010s 10063m 10064  
0                xs  R*8   VHTXFR    
                                   10084c 
0PARAMS              R*8   VI        (100)
                                    9983s 10024s 10088m 10089  
0DESIGN              R*8   VID       (100)
                                    9983s 10010s 10057  10061m 10062  
0                    R*8   VX        
                                   10083a 10084a 
0PARAMS              R*8   WG        (100)
                                    9983s 10024s 10059m 10081m 10086  10090  
0DESIGN              R*8   WGD       (100)
                                    9983s 10010s 10059  10060  10067  10081  
0                xf  R*8   ZCALC     
                                   10055  10056  10087  10096  
0PARAMS              R*8   ZD        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0336
 R*8    Module:  SILNCR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                    9983s 10024s 10066m 10096m 10097  
0DESIGN              R*8   ZDD       (100)
                                    9983s 10010s 10056m 10063  10066  
0PARAMS              R*8   ZI        (100)
                                    9983s 10024s 10065m 10087m 10088  
0DESIGN              R*8   ZID       (100)
                                    9983s 10010s 10054  10055m 10061  10065  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0337
 R*8    Module:  SILNCR
0  Label    Line   Line Numbers where Referenced
0100     10072   10053   
0150     10085   10082   
0200     10087   10095   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0338
 R*8    Module:  SLEWC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CLOSE     
                                   10103s 10188  10196  
0                    I     IND       
                                   10103s 10182  10187  10187  10188  10188  10190  10199  10199  10203  10208  
0                    R*8   OPEN      
                                   10103s 10187  10195  
0                    R*8   RATE      
                                   10186m 10187m 10188m 10190  10192  10194m 10195m 10196m 10197  10203  10206  
0                 f  R*8   SLEWC     (IND,X,OPEN,CLOSE) 
                                   10103  10183m 10190m 10192  10195  10196  10200  10203m 10206  10207m 10208  
0SCALAR              R*8   T         
                                   10114s 10133s 10190  10203  
0BLOGIC              R*8   TIME      
                                   10114s 10139s 10184  
0DYN                 R*8   TIMR      (2,2700)
                                   10114s 10168s 10187  10188  10190  10199  10208m 
0                    R*8   TX        
                                   10199m 10200m 10200  10200  10203  10203  10203  
0                    R*8   X         
                                   10103s 10182  10183  10192  10195  10196  10200  10203  10206  10207  
0DYN                 R*8   XT        (2,2700)
                                   10114s 10168s 10182m 10187  10188  10199  10203  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0339
 R*8    Module:  SLEWC 
0  Label    Line   Line Numbers where Referenced
0100     10207   10197   
0200     10208   10184  10192  10206   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0340
 R*8    Module:  SOURCE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BT        
                                   10219s 10238s 10293  
0BLOGIC              L     DESGN     (100)
                                   10234s 10244s 10286  10291m 
0DESIGN              R*8   DK        (100)
                                   10219s 10246s 10287  
0                    I     IND       
                                   10213s 10286  10287  10287  10288  10288  10289  10289  10290  10290  10291  10293  10293  
                                   10293  10293  10294  10294  10295  10295  10296  10296  10297  10297  10297  10297  10297  
                                   10298  10298  10299  10299  10300  10300  10301  10301  
0PARAMS              R*8   PI        (100)
                                   10219s 10260s 10294m 10297  10298  
0DESIGN              R*8   PID       (100)
                                   10219s 10246s 10294  
0PARAMS              R*8   R         (100)
                                   10219s 10260s 10290m 10293  10297  
0DESIGN              R*8   RD        (100)
                                   10219s 10246s 10288m 10290  
0SCALAR              R*8   SQF       
                                   10219s 10238s 10297  
0PARAMS              R*8   TI        (100)
                                   10219s 10260s 10295m 10297  10299  
0DESIGN              R*8   TID       (100)
                                   10219s 10246s 10295  
0PARAMS              R*8   VI        (100)
                                   10219s 10260s 10297m 10301  
0DESIGN              R*8   WGD       (100)
                                   10219s 10246s 10288  10289  
0PARAMS              R*8   XK        (100)
                                   10219s 10260s 10287m 10293  10293  
0PARAMS              R*8   ZI        (100)
                                   10219s 10260s 10296m 10297  10300  
0DESIGN              R*8   ZID       (100)
                                   10219s 10246s 10296  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0341
 R*8    Module:  SOURCE
0  Label    Line   Line Numbers where Referenced
0100     10292   10286   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0342
 R*8    Module:  SPGOV 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   CLIM      (100)
                                   10314s 10368s 10381  
0                    I     IND       
                                   10306s 10381  10382  10382  10383  10385  10385a 10385  10386  10386a 10386  
0SCALAR              I     INTB      (10)
                                   10333s 10383  
0SCALAR              I     NSYS      
                                   10333s 10383  
0                xf  R*8   PIDWR     
                                   10385  
0PARAMS              R*8   POPEN     (100)
                                   10314s 10355s 10385m 10385a 10386m 10386a 
0BLOGIC              L     RAMPS     
                                   10329s 10339s 10381  
0PARAMS              R*8   RPM       (100)
                                   10314s 10355s 10383  
0                    R*8   SENV      
                                   10383m 10384  10385a 
0                    R*8   SET       
                                   10382m 10384m 10385a 
0PARAMS              R*8   SETP      (100)
                                   10314s 10355s 10382  
0DESIGN              R*8   SMR       (100)
                                   10314s 10341s 10382  10383  
0BLOGIC              R*8   TIME      
                                   10314s 10339s 10384  
0                xf  R*8   VALVE     
                                   10386  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0343
 R*8    Module:  SPINT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     IND       
                                   10391s 10464  10465  
0                    I     LOC       
                                   10464m 10466  10467  10468  10469  10469  10469  10469  10471  
0BLOGIC              L     SPEED     (10)
                                   10412s 10422s 10465  
0                 f  R*8   SPINT     (IND,X,TIC) 
                                   10391  10471m 
0SCALAR              R*8   T         
                                   10397s 10416s 10469  
0                    R*8   TIC       
                                   10391s 10468  
0BLOGIC              R*8   TIME      
                                   10397s 10422s 10467  10468  
0DYN                 R*8   TIMR      (2,2700)
                                   10397s 10451s 10468m 10469m 10469  10471  
0                    R*8   X         
                                   10391s 10466  
0DYN                 R*8   XT        (2,2700)
                                   10397s 10451s 10466m 10467m 10469  10469  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0344
 R*8    Module:  SPINT 
0  Label    Line   Line Numbers where Referenced
0100     10470   10465   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0345
 L      Module:  SSERCH
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0              o     R*8   DELTA     
                                   10476s 10567o 10575  10576a 10576a 
0                xf  R*8   DELTA$    
                                   10576  
0              o     I     I         
                                   10476s 10562s 10567  10567o 10568  10569  10570  10571  10572  10573  10574  10575  10576  
                                   10576a 
0IOUT                I     IOUT      
                                   10560s 10567  
0              o     I     ITTYPE    
                                   10476s 10567o 10572  
0              o     I     MAXITC    
                                   10476s 10567o 10574  
0              o     I     MINITC    
                                   10476s 10567o 10573  
0                 f  L     SSERCH    (I,ITTYPE,MINITC,MAXITC,DELTA) 
                                   10476  10577m 
0BLOGIC              L     TRACER    (110)
                                   10508s 10518s 10567  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0346
 L      Module:  SSERCH
0  Label    Line   Line Numbers where Referenced
010      10579   10567   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0347
 R*8    Module:  DELTA$
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*8   DELTA$    (I,DOUBLE,SINGLE) 
                                   10582  10585m 10591m 
0              o     R*8   DOUBLE    
                                   10582s 10583s 10585  10586  10587  10588o 
0              o     I     I         
                                   10582s 10588o 
0                    I     IOUT      
                                   10588  
0              o     R*4   SINGLE    
                                   10582s 10584s 10588o 10589  10590  10591  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0348
 R*8    Module:  DELTA$
0  Label    Line   Line Numbers where Referenced
010      10588   10586   
020      10592   10587  10589  10590   
030      10593   10588   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0349
 L      Module:  SERCH 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SERCH$              L     AH        (110)
                                   10673s 10677s 10702  10713  10721m 10724  
0SERCH$              L     AL        (110)
                                   10673s 10677s 10701  10710m 10712  10723  
0                xf  R*8   AND       
                                   10730  10737  10753  10763  10781  
0SERCH$              L     APREV     (110)
                                   10673s 10677s 10692  10754  10796m 
0                    L     BINARY    
                                   10673s 10699m 10706m 10717m 10735  
0                xf  R*8   DABS      
                                   10703  10703  10704  10704  10714  10714  10715  10715  
0SERCH$              R*8   DEL       (110)
                                   10675s 10677s 10783  10785  10789  10791  
0          d         R*8   DFDX      (110)
                                   10675s 10679d 10731m 10731  10755  10758  10760m 10760  
0              o     R*8   F         
                                   10595s 10681o 10690o 10703a 10704  10704  10709  10714a 10715  10715  10720  10758  10760  
                                   10765  10766  10766  10769  10770  10770  10770  10795  
0SERCH$              R*8   FH        (110)
                                   10675s 10677s 10704  10714a 10715  10720m 10731  10738  10740  10740  
0SERCH$              R*8   FL        (110)
                                   10675s 10677s 10703a 10704  10709m 10715  10731  10738  10738  10740  10740  10740  
0SERCH$              R*8   FPREV     (110)
                                   10675s 10677s 10758m 10760  10765  10766  10769  10770  10770  10795m 
0              o     I     I         
                                   10674s 10680m 10681  10681o 10681  10684  10684  10687  10687  10690o 10692  10693  10697  
                                   10698  10698  10701  10702  10703  10704  10704  10704  10704  10708  10709  10710  10712  
                                   10713  10714  10715  10715  10715  10715  10719  10720  10721  10723  10724  10725  10725  
                                   10725  10730  10731  10731  10731  10731  10731  10731  10731  10731  10737  10738  10738  
                                   10738  10738  10738  10738  10740  10740  10740  10740  10740  10740  10740  10740  10740  
                                   10740  10743  10744  10745  10745  10747  10747  10753  10754  10755  10756  10757  10758  
                                   10758  10760  10760  10760  10760  10760  10763  10765  10766  10766  10769  10769  10770  
                                   10770  10770  10770  10781  10783  10785  10789  10791  10794  10795  10796  
0                    I     I$        
                                   10595s 10680  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0350
 L      Module:  SERCH 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0IOUT                I     IOUT      
                                   10672s 10681  10690  
0SERCH$        o     I     ITC       (110)
                                   10674s 10677s 10681o 10684  10687  10697  10698m 10698  
0SERCH$              I     ITT       (110)
                                   10674s 10677s 10730a 10737a 10753a 10763a 10781a 
0              o     R*8   LEH       
                                   10595s 10670s 10681o 10682  10683  10690o 10697  10700  10776  10782  10788  
0SERCH$              I     MNI       (110)
                                   10674s 10677s 10684  
0SERCH$              I     MXI       (110)
                                   10674s 10677s 10687  
0                 f  L     SERCH     (I$,LEH,X,F) 
                                   10595  10685m 10688m 10694m 10696m 10697m 10726m 
0BLOGIC              L     TRACER    (110)
                                   10620s 10630s 10681  10689  
0              o     R*8   X         
                                   10595s 10681o 10690o 10693  10704  10704  10708  10715  10715  10719  10757  10760  10760  
                                   10766  10766  10769  10770  10770  10770  10773  10773  10774  10774  10777  10778  10783  
                                   10785  10789  10791  10794  10797m 
0SERCH$              R*8   XH        (110)
                                   10675s 10677s 10704  10715  10719m 10725  10731  10731  10738  10740  10740  10744  10745  
                                   10747  
0SERCH$              R*8   XL        (110)
                                   10675s 10677s 10704  10708m 10715  10725  10725  10731  10731  10738  10738  10740  10740  
                                   10740  10743  10745  10747  
0                    R*8   XN        
                                   10738m 10740m 10743  10744  10745m 10745  10747m 10766m 10770m 10773  10773m 10774  10774m 
                                   10777  10778  10783m 10785m 10789m 10791m 10797  
0SERCH$              R*8   XPREV     (110)
                                   10675s 10677s 10693  10757m 10760  10760  10766  10769  10770  10770  10794m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0351
 L      Module:  SERCH 
0  Label    Line   Line Numbers where Referenced
05       10687   10682  10683   
010      10799   10681   
015      10692   10684  10687   
020      10800   10690   
025      10696   10692  10693   
035      10701   10700   
036      10706   10703   
037      10707   10701  10702  10704   
045      10712   10700   
046      10717   10714   
047      10718   10712  10713  10715   
055      10722   10711   
056      10728   10725   
065      10740   10737   
075      10742   10739   
085      10747   10730  10735  10743  10744   
095      10748   10746   
0105     10751   10723  10724   
0106     10759   10754   
0115     10769   10763   
0125     10772   10767   
0135     10777   10776   
0145     10778   10776   
0155     10779   10753  10755  10756  10765  10769  10777  10777  10778  10778   
0165     10785   10782   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0352
 L      Module:  SERCH 
0  Label    Line   Line Numbers where Referenced
0175     10786   10784   
0185     10788   10781   
0195     10791   10788   
0205     10792   10787  10790   
0215     10793   10749  10776  10777  10778   
0225     10798   10686  10689  10691  10695  10700  10727   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0353
 R*8    Module:  SSGCDO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   BIAS      (100)
                                   10811s 10865s 10892  
0DYN                 R*8   CPDD      (100)
                                   10811s 10865s 10885  
0DYN                 R*8   CPID      (100)
                                   10811s 10865s 10885  10886  
0DYN                 R*8   CTDD      (100)
                                   10811s 10865s 10885  
0DYN                 R*8   CTID      (100)
                                   10811s 10865s 10885  10886  
0DYN                 R*8   DIFF      (100)
                                   10811s 10865s 10890m 10891m 10891  10892  
0DYN                 R*8   DIFFD     (100)
                                   10811s 10865s 10886  10891  
0                xf  R*8   DMAX1     
                                   10900  
0                xf  R*8   DMIN1     
                                   10891  10894  
0                    R*8   DP        
                                   10893m 10894m 10894  10895a 
0DYN                 R*8   ERR       (100)
                                   10811s 10865s 10897  10898  
0DYN                 R*8   ERSP      (100)
                                   10811s 10865s 10897  10898  
0                    I     INDC      
                                   10805s 10884  10885  10885  10885  10885  10885  10886  10886  10886  10886  10887  10890  
                                   10890  10891  10891  10891  10892  10892  10892  10892  10894  10895a 10895  10896  10897  
                                   10897  10898  10898  10898  10899a 10899  10901a 
0                    I     INDM1     
                                   10805s 10886  10889  10889  10890  10890  10890  
0                    I     INDM2     
                                   10805s 10893  
0                    I     INDM3     
                                   10805s 10893  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0354
 R*8    Module:  SSGCDO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     INDM4     
                                   10805s 10889  10889  10889  
0          d         I     NN        (100)
                                   10879s 10882d 10884  10887m 
0          d         R*8   OC        (100)
                                   10880s 10883d 10886m 10890  
0                    R*8   OUT       
                                   10895m 10900m 10900a 10901a 
0PARAMS              R*8   PD        (100)
                                   10811s 10852s 10889  10893  
0PARAMS              R*8   PI        (100)
                                   10811s 10852s 10889  10890  10893  
0                xf  R*8   PIDC      
                                   10895  
0PARAMS              R*8   QD        (100)
                                   10811s 10852s 10889  
0DYN                 R*8   QDES      (100)
                                   10811s 10865s 10885  
0                    R*8   QS        
                                   10885m 10886  10889m 10890  
0DYN                 R*8   RATIO     (100)
                                   10811s 10865s 10892  
0PARAMS              R*8   SETP      (100)
                                   10811s 10852s 10892m 10895a 
0DESIGN              R*8   SMR       (100)
                                   10811s 10838s 10894  
0                 f  R*8   SSGCDO    (INDC,INDM1,INDM2,INDM3,INDM4) 
                                   10805  10901m 
0                    R*8   SSL       
                                   10899m 10900a 
0          d         L     SSLOG     (100)
                                   10878s 10881d 10896  10898m 
0                xf  R*8   STIMC     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0355
 R*8    Module:  SSGCDO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   10899  
0DYN                 R*8   TAUD      (100)
                                   10811s 10865s 10899a 
0PARAMS              R*8   TD        (100)
                                   10811s 10852s 10889  
0PARAMS              R*8   TI        (100)
                                   10811s 10852s 10889  10890  
0                xf  R*8   VALVE     
                                   10901  
0PARAMS              R*8   WG        (100)
                                   10811s 10852s 10890  
0DESIGN              R*8   WGD       (100)
                                   10811s 10838s 10886  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0356
 R*8    Module:  SSGCDO
0  Label    Line   Line Numbers where Referenced
0100     10899   10896   
0200     10888   10884   
0300     10901   10897   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0357
 R*8    Module:  SSGCON
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   BIAS      (100)
                                   10912s 10966s 10992  
0DYN                 R*8   CPID      (100)
                                   10912s 10966s 10986  
0DYN                 R*8   CTID      (100)
                                   10912s 10966s 10986  
0DYN                 R*8   DIFF      (100)
                                   10912s 10966s 10990m 10991m 10991  10992  
0DYN                 R*8   DIFFD     (100)
                                   10912s 10966s 10986  10991  
0                xf  R*8   DMAX1     
                                   11000  
0                xf  R*8   DMIN1     
                                   10991  10994  
0                    R*8   DP        
                                   10993m 10994m 10994  10995a 
0DYN                 R*8   ERR       (100)
                                   10912s 10966s 10997  10998  
0DYN                 R*8   ERSP      (100)
                                   10912s 10966s 10997  10998  
0                    I     INDC      
                                   10906s 10985  10986  10986  10986  10986  10986  10988  10990  10990  10991  10991  10991  
                                   10992  10992  10992  10992  10994  10995a 10995  10996  10997  10997  10998  10998  10998  
                                   10999a 10999  11001a 
0                    I     INDM1     
                                   10906s 10986  10990  10990  10990  10990  
0                    I     INDM2     
                                   10906s 10993  
0                    I     INDM3     
                                   10906s 10993  
0          d         I     NN        (100)
                                   10980s 10983d 10985  10988m 
0          d         R*8   OC        (100)
                                   10981s 10984d 10986m 10990  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0358
 R*8    Module:  SSGCON
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   OUT       
                                   10995m 11000m 11000a 11001a 
0PARAMS              R*8   PD        (100)
                                   10912s 10953s 10993  
0PARAMS              R*8   PI        (100)
                                   10912s 10953s 10990  10993  
0                xf  R*8   PIDC      
                                   10995  
0DYN                 R*8   QDES      (100)
                                   10912s 10966s 10986  
0PARAMS              R*8   QI        (100)
                                   10912s 10953s 10990  
0DYN                 R*8   RATIO     (100)
                                   10912s 10966s 10992  
0PARAMS              R*8   SETP      (100)
                                   10912s 10953s 10992m 10995a 
0DESIGN              R*8   SMR       (100)
                                   10912s 10939s 10994  
0                 f  R*8   SSGCON    (INDC,INDM1,INDM2,INDM3) 
                                   10906  11001m 
0                    R*8   SSL       
                                   10999m 11000a 
0          d         L     SSLOG     (100)
                                   10979s 10982d 10996  10998m 
0                xf  R*8   STIMC     
                                   10999  
0DYN                 R*8   TAUD      (100)
                                   10912s 10966s 10999a 
0PARAMS              R*8   TI        (100)
                                   10912s 10953s 10990  
0                xf  R*8   VALVE     
                                   11001  
0PARAMS              R*8   WG        (100)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0359
 R*8    Module:  SSGCON
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   10912s 10953s 10990  
0DESIGN              R*8   WGD       (100)
                                   10912s 10939s 10986  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0360
 R*8    Module:  SSGCON
0  Label    Line   Line Numbers where Referenced
0100     10999   10996   
0200     10989   10985   
0300     11001   10997   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0361
 R*4    Module:  HS    
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ABS       
                                   11014  
0                    R*4   DS        
                                   11012m 11013  11014a 
0                xf  R*4   EXP       
                                   11010  11013  
0blank#              R*4   H         
                                   11006s 11010  11010  
0blank#              R*4   P         
                                   11006s 11010m 11013m 11013  
0                xs  R*4   PH        
                                   11011c 
0blank#              R*4   S         
                                   11006s 11009  11012  11015m 
0                    R*4   SINP      
                                   11009m 11010  11012  11015  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0362
 R*4    Module:  HS    
0  Label    Line   Line Numbers where Referenced
05       11011   11014   
041      11009     
042      11012     
043      11014     
049      11015   11014  11014   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0363
 R*4    Module:  TSL   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   EXP       
                                   11029  
0blank#              R*4   P         
                                   11019s 11029m 
0blank#              R*4   T         
                                   11019s 11021  11023  
0                    R*4   TA        
                                   11021m 11022  11029  
0                    R*4   XA        
                                   11022m 11024  11024  11024  11027  11027  11027  11027  11029  
0                    R*4   YA0       
                                   11024m 11027m 11029  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0364
 R*4    Module:  TSL   
0  Label    Line   Line Numbers where Referenced
054      11021     
055      11024   11023  11023   
056      11027   11023   
057      11029   11026   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0365
 R*4    Module:  PS    
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ABS       
                                   11059  
0blank#              R*4   DT        
                                   11034s 11058  11059a 
0                xs  R*4   DTT       
                                   11057c 
0blank#              R*4   H         
                                   11033s 11045  11048m 
0                    R*4   HFG       
                                   11045m 11048  
0                    R*4   HJ        
                                   11042m 11045  11048  
0                xf  R*4   HSL       
                                   11042  
0blank#              R*4   P         
                                   11033s 11036  
0                xs  R*4   PATA      
                                   11038c 11055c 
0                xs  R*4   PSL       
                                   11037c 
0blank#              R*4   S         
                                   11033s 11035  11040  11044  11051m 11052  11053m 11061m 
0                    R*4   SFG       
                                   11044m 11047  
0blank#              R*4   SINP      
                                   11034s 11035m 11040  11047  11051  11061  
0                    R*4   SJ        
                                   11041m 11044  11047  
0                xf  R*4   SSL       
                                   11041  
0blank#              R*4   T         
                                   11033s 11041a 11042a 11043a 11058m 11058  
0                xs  R*4   TOFSP     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0366
 R*4    Module:  PS    
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11054c 
0blank#              R*4   V         
                                   11033s 11046  11049m 
0                    R*4   VFG       
                                   11046m 11049  
0                xs  R*4   VHS       
                                   11039c 11056c 11060c 
0                    R*4   VJ        
                                   11043m 11046  11049  
0                xf  R*4   VSL       
                                   11043  
0blank#              R*4   X         
                                   11033s 11047m 11048  11049  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0367
 R*4    Module:  PS    
0  Label    Line   Line Numbers where Referenced
03       11055   11059   
04       11035     
05       11037   11036   
010      11051   11036  11036  11040   
011      11057     
012      11059     
014      11060   11059  11059   
015      11054   11052  11052   
016      11053   11052   
017      11040     
018      11041   11040   
027      11047     
049      11061   11040  11050   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0368
 R*4    Module:  PH    
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ABS       
                                   11093  
0                    R*4   DT        
                                   11091m 11092  11093a 
0blank#              R*4   H         
                                   11065s 11067  11071  11076m 11079  11081  11084m 11086m 11091  
0                    R*4   HFG       
                                   11079m 11081  
0                    R*4   HIN       
                                   11067m 11074  11081  11084  11086  11091  
0                    R*4   HJ        
                                   11071m 11074  11079  
0                xf  R*4   HSL       
                                   11076  
0                xs  R*4   PATA      
                                   11069c 11089c 
0                xs  R*4   PSL       
                                   11068c 
0blank#              R*4   S         
                                   11065s 11072  11075m 11078  11082m 11082  
0                    R*4   SFG       
                                   11078m 11082  
0                    R*4   SJ        
                                   11072m 11078  
0                xf  R*4   SSL       
                                   11075  
0blank#              R*4   T         
                                   11065s 11075a 11076a 11077a 11092m 11092  
0                xs  R*4   TOFH      
                                   11087c 
0                    R*4   U         
                                   11088m 11091  
0blank#              R*4   V         
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0369
 R*4    Module:  PH    
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11065s 11073  11077m 11080  11083m 11083  11088  
0                    R*4   VFG       
                                   11080m 11083  
0                xs  R*4   VHS       
                                   11070c 11090c 
0                    R*4   VJ        
                                   11073m 11080  
0                xf  R*4   VSL       
                                   11077  
0blank#              R*4   X         
                                   11065s 11081m 11082  11083  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0370
 R*4    Module:  PH    
0  Label    Line   Line Numbers where Referenced
010      11094     
018      11075   11074   
028      11081     
029      11067     
030      11071     
031      11086   11074  11074   
035      11089   11093   
036      11091     
048      11084   11093  11093   
049      11085     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0371
 R*4    Module:  PT    
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*4   PATA      
                                   11099c 
0                xs  R*4   VHS       
                                   11100c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0372
 R*4    Module:  PSL   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ALOG      
                                   11107  11112  
0blank#              R*4   P         
                                   11104s 11106  11107  11112a 11116  11117  11117  11117  11117  11117  11117  
0blank#              R*4   T         
                                   11104s 11108m 11113m 11117m 
0                    R*4   XC        
                                   11107m 11108  11108  11108  11108  11108  11108  11108  11108  11112m 11113  11113  11113  
                                   11113  11113  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0373
 R*4    Module:  PSL   
0  Label    Line   Line Numbers where Referenced
06       11107   11116   
07       11112   11106  11106   
08       11115   11111  11119   
0106     11116   11106   
0107     11117   11116  11116   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0374
 R*4    Module:  PATA  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0blank#              R*4   B0        
                                   11122s 11131m 11136  11137  11138  11140  11140  11141  
0                    R*4   B1        
                                   11127m 11131  11135  
0blank#              R*4   B2MB3     
                                   11122s 11132m 11137  
0                    R*4   B3        
                                   11128m 11132  11137  
0                    R*4   B4        
                                   11129m 11133  
0blank#              R*4   B4MB5     
                                   11122s 11133m 11136  11140  
0                    R*4   B5        
                                   11130m 11133  11136  
0blank#              R*4   B6        
                                   11122s 11137m 11140  
0blank#              R*4   B7        
                                   11123s 11136m 11140  
0                    R*4   BA        
                                   11141m 11142  
0blank#              R*4   FO        
                                   11123s 11135m 11136  11137  11141  
0                    R*4   G         
                                   11140m 11141  
0blank#              R*4   P         
                                   11122s 11124  
0blank#              R*4   PA        
                                   11122s 11124m 11134  11141  
0                    R*4   POT2      
                                   11134m 11138  
0blank#              R*4   POT2B     
                                   11123s 11138m 11139  
0blank#              R*4   PTB2      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0375
 R*4    Module:  PATA  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11122s 11139m 11140  11141  
0blank#              R*4   R         
                                   11122s 11142m 
0blank#              R*4   T         
                                   11122s 11125  
0blank#              R*4   TA        
                                   11122s 11125m 11126  11126  11127  11128  11129  11130  11134  11141  11142  11142  
0blank#              R*4   TASQ      
                                   11122s 11126m 11127  11135  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0376
 R*4    Module:  PATA  
0  Label    Line   Line Numbers where Referenced
03       11124     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0377
 R*4    Module:  VHS   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ALOG      
                                   11154  11158  11158  
0                    R*4   B         
                                   11153m 11156  
0blank#              R*4   B0        
                                   11146s 11150  11153  11155  
0blank#              R*4   B2MB3     
                                   11146s 11152  11155  
0blank#              R*4   B4MB5     
                                   11146s 11152  
0blank#              R*4   B6        
                                   11146s 11155  
0blank#              R*4   B7        
                                   11147s 11155  
0                    R*4   BP        
                                   11150m 11151  11152  
0                    R*4   BPOT2     
                                   11151m 11152  11153  
0                    R*4   C         
                                   11152m 11153  
0                    R*4   F         
                                   11154m 11157  
0blank#              R*4   FO        
                                   11147s 11157  
0blank#              R*4   H         
                                   11146s 11157m 
0blank#              R*4   PA        
                                   11146s 11150  11156  11157  11158a 
0blank#              R*4   POT2B     
                                   11147s 11155  
0blank#              R*4   PTB2      
                                   11146s 11157  
0                    R*4   Q         
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0378
 R*4    Module:  VHS   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11155m 11157  
0blank#              R*4   R         
                                   11146s 11158  
0blank#              R*4   S         
                                   11146s 11158m 
0blank#              R*4   TA        
                                   11146s 11154a 11154  11154  11156  11158a 
0blank#              R*4   TASQ      
                                   11146s 11151  
0blank#              R*4   V         
                                   11146s 11156m 
0blank#              R*4   X         
                                   11146s 11149m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0379
 R*4    Module:  VHS   
0  Label    Line   Line Numbers where Referenced
015      11156     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0380
 R*4    Module:  DTT   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ALOG      
                                   11164  11164  
0                    R*4   DS        
                                   11165m 11167  11167  
0blank#              R*4   DT        
                                   11163s 11167m 
0blank#              R*4   PA        
                                   11162s 11164a 
0blank#              R*4   R         
                                   11162s 11164  
0blank#              R*4   S         
                                   11162s 11166  11166  
0blank#              R*4   SINP      
                                   11163s 11165  
0                    R*4   SP        
                                   11164m 11165  
0blank#              R*4   T         
                                   11162s 11167  
0blank#              R*4   TA        
                                   11162s 11164a 
0blank#              R*4   V         
                                   11162s 11166m 11167  11167  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0381
 R*4    Module:  DTT   
0  Label    Line   Line Numbers where Referenced
011      11164     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0382
 R*4    Module:  VSL   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*4   CRDT      
                                   11174m 11175  11175  
0                    R*4   DT        
                                   11173m 11174  11175  11175  11175  11175  11175  
0                    R*4   T         
                                   11170s 11173  
0                 f  R*4   VSL       (T) 
                                   11170  11175m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0383
 R*4    Module:  VSL   
0  Label    Line   Line Numbers where Referenced
026      11175     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0384
 R*4    Module:  HSL   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*4   HSL       (T) 
                                   11179  11196m 
0                    R*4   T         
                                   11179s 11182  11196  11196  11196  11196  11196  
0                    R*4   YA0       
                                   11183m 11190m 11196  
0                    R*4   YA1       
                                   11184m 11191m 11196  
0                    R*4   YA2       
                                   11185m 11192m 11196  
0                    R*4   YA3       
                                   11186m 11193m 11196  
0                    R*4   YA4       
                                   11187m 11194m 11196  
0                    R*4   YA5       
                                   11188m 11195m 11196  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0385
 R*4    Module:  HSL   
0  Label    Line   Line Numbers where Referenced
023      11183   11182   
024      11190   11182  11182   
025      11196   11189   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0386
 R*4    Module:  SSL   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                 f  R*4   SSL       (T) 
                                   11199  11229m 
0                    R*4   T         
                                   11199s 11202  11211  11227  
0                    R*4   TBAR      
                                   11211m 11212  11213m 11213  11227m 11228  11229  11229  11229  11229  11229  11229  11229  
0                    R*4   YA0       
                                   11203m 11219m 11229  
0                    R*4   YA1       
                                   11204m 11214m 11214  11220m 11229  
0                    R*4   YA2       
                                   11205m 11221m 11229  
0                    R*4   YA3       
                                   11206m 11215m 11215  11222m 11229  
0                    R*4   YA4       
                                   11207m 11223m 11229  
0                    R*4   YA5       
                                   11208m 11216m 11216  11224m 11229  
0                    R*4   YA6       
                                   11209m 11225m 11229  
0                    R*4   YA7       
                                   11210m 11217m 11217  11226m 11229  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0387
 R*4    Module:  SSL   
0  Label    Line   Line Numbers where Referenced
018      11202     
019      11203   11202   
020      11213   11212  11228   
021      11219   11202  11202   
022      11229   11212  11212  11218  11228  11228   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0388
 R*4    Module:  TOFSP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*4   A1        
                                   11235m 11239  
0                    R*4   A2        
                                   11236m 11239  
0                xf  R*4   ALOG      
                                   11237  
0blank#              R*4   P         
                                   11234s 11237a 
0blank#              R*4   S         
                                   11234s 11235  11236  11237  11237  11238  11238  
0blank#              R*4   T         
                                   11234s 11239m 
0blank#              R*4   V         
                                   11234s 11238m 
0                    R*4   Z         
                                   11237m 11239  11239  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0389
 R*4    Module:  TOFSP 
0  Label    Line   Line Numbers where Referenced
010      11235     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0390
 R*4    Module:  TOFH  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0blank#              R*4   H         
                                   11243s 11244  11246  11247  11249  
0blank#              R*4   P         
                                   11243s 11249  11250  
0blank#              R*4   T         
                                   11243s 11249m 
0blank#              R*4   V         
                                   11243s 11250m 11251  11252m 
0                    R*4   YA1       
                                   11246m 11249  11250  11250  
0                    R*4   YA2       
                                   11244m 11245  11250  
0                    R*4   YA3       
                                   11247m 11248  11250  
0                    R*4   YA4       
                                   11248m 11249  11250  
0                    R*4   YA5       
                                   11245m 11246  11250  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0391
 R*4    Module:  TOFH  
0  Label    Line   Line Numbers where Referenced
031      11244     
032      11252   11251   
035      11253   11251  11251   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0392
 R*4    Module:  VISC  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*4   DA        
                                   11265m 11280  11283  11284  11284  11284  11287  11287  11287  
0                    R*4   P         
                                   11255s 11267  11271  
0                    R*4   T         
                                   11255s 11264  
0                    R*4   TA        
                                   11264m 11266  11277  11278  11279  11280  11283  
0                    R*4   V         
                                   11255s 11265  
0                    R*4   VI1       
                                   11266m 11275  11280  11283  11284  11287  
0                    R*4   VI2       
                                   11280m 11281  11283m 11285  
0                    R*4   VI3       
                                   11284m 11285  11287m 11288  
0                 f  R*4   VISC      (P,T,V) 
                                   11255  11275m 11281m 11285m 11288m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0393
 R*4    Module:  VISC  
0  Label    Line   Line Numbers where Referenced
05       11268   11279   
015      11269   11268   
025      11271   11267   
035      11272   11271   
040      11273   11272   
045      11275   11267  11267   
055      11277   11271  11271   
065      11280   11277  11277   
075      11278   11277   
085      11283   11278   
095      11279   11278  11278   
0105     11287   11279  11279   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0394
 R*8    Module:  STEAMC
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                   11396c 
0BLOGIC              L     CALCZ     (100)
                                   11317s 11327s 11398  11421  11436  
0DESIGN              R*8   CT        (100)
                                   11302s 11329s 11377m 11421  11436  
0                    R*8   DADO      (100,10)
                                   11371s 11389m 11406  
0BLOGIC              L     DESGN     (100)
                                   11317s 11327s 11373  11395m 
0DESIGN              R*8   DFPR      (100)
                                   11302s 11329s 11379m 11414  11427  
0                xf  R*8   DMAX1     
                                   11406  
0                xf  R*8   DMIN1     
                                   11408  
0                    R*8   DSF       (100,10)
                                   11371s 11386m 11391a 11409a 
0DESIGN              R*8   DTC       (100)
                                   11302s 11329s 11417a 11437m 11438a 
0                    L     DUMMY     
                                   11369s 11400m 
0                    L     FCFL      
                                   11369s 11399m 11424m 11425  11429m 11430  
0PARAMS              R*8   FD        (100)
                                   11302s 11343s 11414m 11415  11415m 11416  11432m 11442  
0                    R*8   FERR      
                                   11416m 11417a 11438a 
0PARAMS              R*8   FI        (100)
                                   11302s 11343s 11413m 11416  11420a 11431m 11432  11435a 
0DESIGN              R*8   FID       (100)
                                   11302s 11329s 11379  11386  
0                    R*8   FLOV      (10)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0395
 R*8    Module:  STEAMC
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11371s 11391a 11409a 11410  
0                    R*8   FLV       
                                   11403m 11410m 11410  11411  11411m 11413  11427  11431  
0                    I     I         
                                   11385m 11386  11386  11387  11387  11387  11389  11389  11389  11389  11389  11391a 
0                    I     II        
                                   11380m 11381  11382  
0SCALAR              I     IMAX      
                                   11321s 11400a 
0                    I     IND       
                                   11293s 11373  11374  11375  11376  11377  11378a 11379  11379  11379  11379  11381  11382  
                                   11384  11384  11384  11384  11386  11386  11386  11387  11387  11387  11387  11387  11389  
                                   11389  11389  11389  11389  11391a 11392  11392  11393  11393  11394  11394  11395  11396a 
                                   11397  11397  11398  11398  11398  11400  11401  11401  11401  11401  11402  11402  11402  
                                   11402  11404  11406  11406  11406  11408  11408  11409a 11413  11414  11414  11414  11414  
                                   11415  11415  11416  11416  11417a 11417  11418  11418  11418  11419  11419  11420a 11420  
                                   11421  11421  11421  11421  11421  11421  11422  11422  11422  11422  11423  11424  11427  
                                   11427  11428  11429  11431  11432  11432  11433  11433  11433  11434  11434  11435a 11435  
                                   11436  11436  11436  11436  11436  11436  11437  11437  11437  11437  11437  11437  11438a 
                                   11438  11441  11441  11441  11441  11441  11442  11442  11442  
0                    I     INDC      
                                   11293s 11406  
0                    I     JJ        
                                   11405m 11406  11406  11406  11408  11408  11409a 11410  
0                    I     KK        
                                   11404m 11405  
0                    R*8   LEH       
                                   11367s 11423m 11424a 11428m 11429a 
0                    I     NN        (100)
                                   11370s 11381m 11384  11387  11392m 11392  11404  
0                    R*8   PAREA     (100,10)
                                   11371s 11391a 11406m 11408m 11408  11409a 
0DESIGN              R*8   PC        (100)
                                   11302s 11329s 11376m 11421  11436  
0PARAMS              R*8   PD        (100)
                                   11302s 11343s 11393m 11394m 11401  11401m 11402  11402  11402m 11402  11414  11414  11421  
                                   11423  11424a 11427  11428  11429a 11436  11437  11441  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0396
 R*8    Module:  STEAMC
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   PDD       (100)
                                   11302s 11329s 11379  11379  11393  11394  
0                    R*8   PEXC      
                                   11422m 11423  11424a 11427m 11428  11429a 
0PARAMS              R*8   PI        (100)
                                   11302s 11343s 11400  11401  11401  
0                    R*8   PMIN      
                                   11391a 11409a 
0PARAMS              R*8   POPEN     (100)
                                   11302s 11343s 11406  
0PARAMS              R*8   R         (100)
                                   11302s 11343s 11422  11437  11441  
0                    R*8   RINGP     (10)
                                   11371s 11391a 11409a 
0SCALAR              R*8   S         
                                   11302s 11321s 11416  
0                xf  L     SERCH     
                                   11369s 11424  11429  
0                xs  R*8   SETIN     
                                   11378c 
0SCALAR              R*8   SQF       
                                   11302s 11321s 11422  11437  11441  
0                xf  L     SSERCH    
                                   11369s 11400  
0                xs  R*8   SVALVE    
                                   11391c 11409c 
0PARAMS              R*8   TD        (100)
                                   11302s 11343s 11397m 11418  11421  11422  11433  11436  11437  11441  
0PARAMS              R*8   TI        (100)
                                   11302s 11343s 11397  11418  11433  
0BLOGIC              R*8   TIME      
                                   11302s 11327s 11412  
0SCALAR              R*8   TOL       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0397
 R*8    Module:  STEAMC
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11302s 11321s 11423  11428  
0                xf  R*8   TRINT     
                                   11417  11438  
0PARAMS              R*8   VCUTI     (100,10)
                                   11302s 11343s 11384m 11384  11384  11387m 11387  11387  11389  11389  11406  
0PARAMS              R*8   VCUTO     (100,10)
                                   11302s 11343s 11389  
0PARAMS              R*8   VD        (100)
                                   11302s 11343s 11441m 11442  
0                xs  R*8   VHTXFR    
                                   11420c 11435c 
0PARAMS              R*8   VI        (100)
                                   11302s 11343s 11418  11433  
0                    R*8   VMCAL     
                                   11417m 11422  11438m 
0DESIGN              R*8   VOL       (100)
                                   11302s 11329s 11422  11437  
0PARAMS              R*8   VPFLO     (100,10)
                                   11302s 11343s 11382  11386  11387  11389  
0                    R*8   VX        
                                   11418m 11420a 11433m 11435a 
0PARAMS              R*8   WG        (100)
                                   11302s 11343s 11419  11434  
0                xf  R*8   ZCALC     
                                   11421  11436  
0PARAMS              R*8   ZD        (100)
                                   11302s 11343s 11398m 11421m 11422  11436m 11437  11441  
0PARAMS              R*8   ZI        (100)
                                   11302s 11343s 11398  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0398
 R*8    Module:  STEAMC
0  Label    Line   Line Numbers where Referenced
0100     11391   11385   
0200     11383   11380   
0300     11399     
0400     11384   11382   
0500     11401   11425  11430   
0600     11410   11405   
01000    11427   11412   
01100    11396   11373   
01300    11439   11426   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0399
 R*8    Module:  STIMC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DEXP      
                                   11525  
0                    I     IND       
                                   11447s 11526  11528  11529  11530  11531  11531  11531  11531  11532  
0          d         I     NPASS     (100)
                                   11521s 11523d 11528  11530m 
0DYN                 R*8   STIM      (2,100)
                                   11453s 11507s 11529m 11531m 11531  11531  11532  
0                 f  R*8   STIMC     (IND,TINPUT,TAU,TIC) 
                                   11447  11532m 
0SCALAR              R*8   T         
                                   11453s 11472s 11524  
0                    R*8   TAU       
                                   11447s 11524  
0                    R*8   TIC       
                                   11447s 11529  
0                    R*8   TINPUT    
                                   11447s 11526  
0          d         R*8   XO        (100)
                                   11520s 11522d 11526m 11531  
0                    R*8   Z1        
                                   11524m 11525a 
0                    R*8   Z2        
                                   11525m 11531  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0400
 R*8    Module:  STIMC 
0  Label    Line   Line Numbers where Referenced
0100     11531   11528   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0401
 R*8    Module:  STMHO 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         R*8   D1000P    (13)
                                   11625s 11675d 11752a 11755a 
0          d         R*8   D100P     (17)
                                   11616s 11645d 11716a 11719a 
0          d         R*8   D1200P    (13)
                                   11626s 11677d 11756a 11759a 
0          d         R*8   D1400P    (13)
                                   11627s 11679d 11760a 11763a 
0          d         R*8   D15P      (19)
                                   11614s 11637d 11708a 11711a 
0          d         R*8   D1600P    (11)
                                   11628s 11681d 11764a 
0          d         R*8   D1P       (21)
                                   11612s 11629d 11700a 11703a 
0          d         R*8   D200P     (17)
                                   11617s 11649d 11720a 11723a 
0          d         R*8   D300P     (15)
                                   11618s 11653d 11724a 11727a 
0          d         R*8   D400P     (15)
                                   11619s 11657d 11728a 11731a 
0          d         R*8   D500P     (15)
                                   11620s 11661d 11732a 11735a 
0          d         R*8   D50P      (19)
                                   11615s 11641d 11712a 11715a 
0          d         R*8   D5P       (21)
                                   11613s 11633d 11704a 11707a 
0          d         R*8   D600P     (15)
                                   11621s 11665d 11736a 11739a 
0          d         R*8   D700P     (13)
                                   11622s 11669d 11740a 11743a 
0          d         R*8   D800P     (13)
                                   11623s 11671d 11744a 11747a 
0          d         R*8   D900P     (13)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0402
 R*8    Module:  STMHO 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11624s 11673d 11748a 11751a 
0                    R*8   HOUT      (17)
                                   11611s 11700m 11701  11703m 11704m 11705  11705  11705  11707m 11708m 11709  11709  11709  
                                   11711m 11712m 11713  11713  11713  11715m 11716m 11717  11717  11717  11719m 11720m 11721  
                                   11721  11721  11723m 11724m 11725  11725  11725  11727m 11728m 11729  11729  11729  11731m 
                                   11732m 11733  11733  11733  11735m 11736m 11737  11737  11737  11739m 11740m 11741  11741  
                                   11741  11743m 11744m 11745  11745  11745  11747m 11748m 11749  11749  11749  11751m 11752m 
                                   11753  11753  11753  11755m 11756m 11757  11757  11757  11759m 11760m 11761  11761  11761  
                                   11763m 11764m 11765  11765  11765  
0                    R*8   PIN       
                                   11537s 11683  11684  11684  11685  11685  11686  11686  11687  11687  11688  11688  11689  
                                   11689  11690  11690  11691  11691  11692  11692  11693  11693  11694  11694  11695  11695  
                                   11696  11696  11697  11697  11698  11698  11699  11705  11709  11713  11717  11721  11725  
                                   11729  11733  11737  11741  11745  11749  11753  11757  11761  11765  
0                 f  R*8   STMHO     (PIN,TIN) 
                                   11537  11701m 11705m 11709m 11713m 11717m 11721m 11725m 11729m 11733m 11737m 11741m 11745m 
                                   11749m 11753m 11757m 11761m 11765m 
0                    R*8   TIN       
                                   11537s 11700a 11703a 11704a 11707a 11708a 11711a 11712a 11715a 11716a 11719a 11720a 11723a 
                                   11724a 11727a 11728a 11731a 11732a 11735a 11736a 11739a 11740a 11743a 11744a 11747a 11748a 
                                   11751a 11752a 11755a 11756a 11759a 11760a 11763a 11764a 
0                xf  R*8   UNIVC     
                                   11700  11703  11704  11707  11708  11711  11712  11715  11716  11719  11720  11723  11724  
                                   11727  11728  11731  11732  11735  11736  11739  11740  11743  11744  11747  11748  11751  
                                   11752  11755  11756  11759  11760  11763  11764  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0403
 R*8    Module:  STMHO 
0  Label    Line   Line Numbers where Referenced
0100     11700   11683   
0200     11703   11684   
0300     11707   11685   
0400     11711   11686   
0500     11715   11687   
0600     11719   11688   
0700     11723   11689   
0800     11727   11690   
0900     11731   11691   
01000    11735   11692   
01100    11739   11693   
01200    11743   11694   
01300    11747   11695   
01400    11751   11696   
01500    11755   11697   
01600    11759   11698   
01700    11763   11699   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0404
 R*8    Module:  STMPH 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         R*8   D1000P    (15)
                                   11858s 11911d 11991a 11994a 
0          d         R*8   D100P     (19)
                                   11849s 11878d 11955a 11958a 
0          d         R*8   D1200P    (15)
                                   11859s 11914d 11995a 11998a 
0          d         R*8   D1400P    (15)
                                   11860s 11917d 11999a 12002a 
0          d         R*8   D15P      (21)
                                   11847s 11870d 11947a 11950a 
0          d         R*8   D1600P    (13)
                                   11861s 11920d 12003a 
0          d         R*8   D1P       (23)
                                   11845s 11862d 11939a 11942a 
0          d         R*8   D200P     (19)
                                   11850s 11882d 11959a 11962a 
0          d         R*8   D300P     (17)
                                   11851s 11886d 11963a 11966a 
0          d         R*8   D400P     (17)
                                   11852s 11890d 11967a 11970a 
0          d         R*8   D500P     (17)
                                   11853s 11894d 11971a 11974a 
0          d         R*8   D50P      (21)
                                   11848s 11874d 11951a 11954a 
0          d         R*8   D5P       (23)
                                   11846s 11866d 11943a 11946a 
0          d         R*8   D600P     (17)
                                   11854s 11898d 11975a 11978a 
0          d         R*8   D700P     (15)
                                   11855s 11902d 11979a 11982a 
0          d         R*8   D800P     (15)
                                   11856s 11905d 11983a 11986a 
0          d         R*8   D900P     (15)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0405
 R*8    Module:  STMPH 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   11857s 11908d 11987a 11990a 
0                    R*8   HIN       
                                   11770s 11939a 11942a 11943a 11946a 11947a 11950a 11951a 11954a 11955a 11958a 11959a 11962a 
                                   11963a 11966a 11967a 11970a 11971a 11974a 11975a 11978a 11979a 11982a 11983a 11986a 11987a 
                                   11990a 11991a 11994a 11995a 11998a 11999a 12002a 12003a 
0                    R*8   PIN       
                                   11770s 11922  11923  11923  11924  11924  11925  11925  11926  11926  11927  11927  11928  
                                   11928  11929  11929  11930  11930  11931  11931  11932  11932  11933  11933  11934  11934  
                                   11935  11935  11936  11936  11937  11937  11938  11944  11948  11952  11956  11960  11964  
                                   11968  11972  11976  11980  11984  11988  11992  11996  12000  12004  
0                 f  R*8   STMPH     (PIN,HIN) 
                                   11770  11940m 11944m 11948m 11952m 11956m 11960m 11964m 11968m 11972m 11976m 11980m 11984m 
                                   11988m 11992m 11996m 12000m 12004m 
0                    R*8   TOUT      (17)
                                   11844s 11939m 11940  11942m 11943m 11944  11944  11944  11946m 11947m 11948  11948  11948  
                                   11950m 11951m 11952  11952  11952  11954m 11955m 11956  11956  11956  11958m 11959m 11960  
                                   11960  11960  11962m 11963m 11964  11964  11964  11966m 11967m 11968  11968  11968  11970m 
                                   11971m 11972  11972  11972  11974m 11975m 11976  11976  11976  11978m 11979m 11980  11980  
                                   11980  11982m 11983m 11984  11984  11984  11986m 11987m 11988  11988  11988  11990m 11991m 
                                   11992  11992  11992  11994m 11995m 11996  11996  11996  11998m 11999m 12000  12000  12000  
                                   12002m 12003m 12004  12004  12004  
0                xf  R*8   UNIVC     
                                   11939  11942  11943  11946  11947  11950  11951  11954  11955  11958  11959  11962  11963  
                                   11966  11967  11970  11971  11974  11975  11978  11979  11982  11983  11986  11987  11990  
                                   11991  11994  11995  11998  11999  12002  12003  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0406
 R*8    Module:  STMPH 
0  Label    Line   Line Numbers where Referenced
0100     11939   11922   
0200     11942   11923   
0300     11946   11924   
0400     11950   11925   
0500     11954   11926   
0600     11958   11927   
0700     11962   11928   
0800     11966   11929   
0900     11970   11930   
01000    11974   11931   
01100    11978   11932   
01200    11982   11933   
01300    11986   11934   
01400    11990   11935   
01500    11994   11936   
01600    11998   11937   
01700    12002   11938   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0407
 R*8    Module:  STMVO 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         R*8   D1000P    (13)
                                   12098s 12148d 12230a 12233a 
0          d         R*8   D100P     (17)
                                   12089s 12122d 12194a 12197a 
0          d         R*8   D1200P    (13)
                                   12099s 12150d 12234a 12237a 
0          d         R*8   D1400P    (13)
                                   12100s 12152d 12238a 12241a 
0          d         R*8   D15P      (19)
                                   12086s 12110d 12182a 12185a 
0          d         R*8   D1600P    (11)
                                   12101s 12154d 12242a 
0          d         R*8   D1P       (21)
                                   12084s 12102d 12174a 12177a 
0          d         R*8   D200P     (17)
                                   12090s 12126d 12198a 12201a 
0          d         R*8   D25P      (19)
                                   12087s 12114d 12186a 12189a 
0          d         R*8   D300P     (15)
                                   12091s 12130d 12202a 12205a 
0          d         R*8   D400P     (15)
                                   12092s 12133d 12206a 12209a 
0          d         R*8   D500P     (15)
                                   12093s 12136d 12210a 12213a 
0          d         R*8   D50P      (19)
                                   12088s 12118d 12190a 12193a 
0          d         R*8   D5P       (21)
                                   12085s 12106d 12178a 12181a 
0          d         R*8   D600P     (15)
                                   12094s 12139d 12214a 12217a 
0          d         R*8   D700P     (13)
                                   12095s 12142d 12218a 12221a 
0          d         R*8   D800P     (13)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0408
 R*8    Module:  STMVO 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   12096s 12144d 12222a 12225a 
0          d         R*8   D900P     (13)
                                   12097s 12146d 12226a 12229a 
0                    R*8   PIN       
                                   12009s 12156  12157  12157  12158  12158  12159  12159  12160  12160  12161  12161  12162  
                                   12162  12163  12163  12164  12164  12165  12165  12166  12166  12167  12167  12168  12168  
                                   12169  12169  12170  12170  12171  12171  12172  12172  12173  12179  12183  12187  12191  
                                   12195  12199  12203  12207  12211  12215  12219  12223  12227  12231  12235  12239  12243  
0                 f  R*8   STMVO     (PIN,TIN) 
                                   12009  12175m 12179m 12183m 12187m 12191m 12195m 12199m 12203m 12207m 12211m 12215m 12219m 
                                   12223m 12227m 12231m 12235m 12239m 12243m 
0                    R*8   TIN       
                                   12009s 12174a 12177a 12178a 12181a 12182a 12185a 12186a 12189a 12190a 12193a 12194a 12197a 
                                   12198a 12201a 12202a 12205a 12206a 12209a 12210a 12213a 12214a 12217a 12218a 12221a 12222a 
                                   12225a 12226a 12229a 12230a 12233a 12234a 12237a 12238a 12241a 12242a 
0                xf  R*8   UNIVC     
                                   12174  12177  12178  12181  12182  12185  12186  12189  12190  12193  12194  12197  12198  
                                   12201  12202  12205  12206  12209  12210  12213  12214  12217  12218  12221  12222  12225  
                                   12226  12229  12230  12233  12234  12237  12238  12241  12242  
0                    R*8   VOUT      (18)
                                   12083s 12174m 12175  12177m 12178m 12179  12179  12179  12181m 12182m 12183  12183  12183  
                                   12185m 12186m 12187  12187  12187  12189m 12190m 12191  12191  12191  12193m 12194m 12195  
                                   12195  12195  12197m 12198m 12199  12199  12199  12201m 12202m 12203  12203  12203  12205m 
                                   12206m 12207  12207  12207  12209m 12210m 12211  12211  12211  12213m 12214m 12215  12215  
                                   12215  12217m 12218m 12219  12219  12219  12221m 12222m 12223  12223  12223  12225m 12226m 
                                   12227  12227  12227  12229m 12230m 12231  12231  12231  12233m 12234m 12235  12235  12235  
                                   12237m 12238m 12239  12239  12239  12241m 12242m 12243  12243  12243  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0409
 R*8    Module:  STMVO 
0  Label    Line   Line Numbers where Referenced
0100     12174   12156   
0200     12177   12157   
0300     12181   12158   
0400     12185   12159   
0500     12189   12160   
0600     12193   12161   
0700     12197   12162   
0800     12201   12163   
0900     12205   12164   
01000    12209   12165   
01100    12213   12166   
01200    12217   12167   
01300    12221   12168   
01400    12225   12169   
01500    12229   12170   
01600    12233   12171   
01700    12237   12172   
01800    12241   12173   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0410
 R*8    Module:  STREAM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   ACF       
                                   12329m 12331a 12344m 12348a 
0SCALAR              R*8   BT        
                                   12254s 12273s 12338  
0DESIGN              R*8   CT        (100)
                                   12254s 12281s 12331a 12332  12348a 12349  
0PARAMS              R*8   DELP      (100)
                                   12254s 12295s 12340  12365m 
0BLOGIC              L     DESGN     (100)
                                   12269s 12279s 12323  12336m 
0DESIGN              R*8   DK        (100)
                                   12254s 12281s 12324  
0                    L     DUMMY     
                                   12322s 12346m 
0                    L     FCFL      
                                   12322s 12358m 12359  
0PARAMS              R*8   FD        (100)
                                   12254s 12295s 12360m 12364  
0PARAMS        o     R*8   FI        (100)
                                   12254s 12295s 12341o 12343  12352  12353  12354a 12360  
0DESIGN              R*8   FID       (100)
                                   12254s 12281s 12335a 
0SCALAR              I     IMAX      
                                   12273s 12346a 
0                    I     IND       
                                   12248s 12323  12324  12324  12325  12325  12326  12326  12327  12327  12328  12328  12328  
                                   12330  12330  12331  12331  12332  12332  12333  12334  12334  12335a 12335  12335  12335  
                                   12336  12338  12338  12338  12338  12339  12340  12340  12341  12343  12343  12345  12347  
                                   12347  12348  12348  12349  12349  12350  12351  12351  12351  12351  12351  12352  12352  
                                   12352  12353  12354a 12354  12354  12354  12355  12355  12355  12357  12358  12358  12360  
                                   12360  12361  12361  12362  12362  12363  12363  12363  12363  12363  12364  12364  12364  
                                   12365  12365  12365  
0                    I     INDC      
                                   12248s 12335a 12354a 
0IOUT                I     IOUT      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0411
 R*8    Module:  STREAM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   12321s 12341  12355  
0                    R*8   LEH       
                                   12319s 12357m 12358a 
0SCALAR              I     NSYS      
                                   12273s 12341  12355  
0DESIGN              R*8   PC        (100)
                                   12254s 12281s 12330  12347  
0PARAMS        o     R*8   PD        (100)
                                   12254s 12295s 12339  12355o 12357  12358  12363  12365  
0DESIGN              R*8   PDD       (100)
                                   12254s 12281s 12328  
0              o     R*8   PDREQ     
                                   12339m 12340  12341o 12343  12357  12358  
0PARAMS        o     R*8   PI        (100)
                                   12254s 12295s 12340m 12343m 12345  12347  12351  12354a 12355o 12358a 12365  
0DESIGN              R*8   PID       (100)
                                   12254s 12281s 12328  12330  12335a 
0PARAMS              R*8   PR        (100)
                                   12254s 12295s 12362  
0DESIGN              R*8   PRD       (100)
                                   12254s 12281s 12328m 12334  
0                    R*8   PTURB     
                                   12345m 12346a 
0                xs  R*8   PVALV     
                                   12335c 12354c 
0PARAMS              R*8   R         (100)
                                   12254s 12295s 12327m 12338  12351  12363  
0DESIGN              R*8   RD        (100)
                                   12254s 12281s 12325m 12327  
0                    R*8   RP        
                                   12330m 12331a 12333a 12334  12347m 12348a 12350a 12362  
0                    R*8   RT        
                                   12332m 12333a 12334a 12349m 12350a 12362a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0412
 R*8    Module:  STREAM
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  L     SERCH     
                                   12322s 12358  
0SCALAR              R*8   SQF       
                                   12254s 12273s 12351  12363  
0                xf  L     SSERCH    
                                   12322s 12346  
0PARAMS              R*8   TD        (100)
                                   12254s 12295s 12361m 12363  
0PARAMS        o     R*8   TI        (100)
                                   12254s 12295s 12348m 12349  12351  12354a 12355o 12361  
0DESIGN              R*8   TID       (100)
                                   12254s 12281s 12331m 12332  12335a 
0SCALAR              R*8   TOL       
                                   12254s 12273s 12357  
0BLOGIC              L     TRACER    (110)
                                   12269s 12279s 12341  12355  
0                xf  R*8   TSAT      
                                   12331  12348  
0PARAMS              R*8   VD        (100)
                                   12254s 12295s 12363m 12364  
0PARAMS              R*8   VI        (100)
                                   12254s 12295s 12351m 12352  
0DESIGN              R*8   WGD       (100)
                                   12254s 12281s 12325  12326  
0PARAMS              R*8   XK        (100)
                                   12254s 12295s 12324m 12338  12338  
0                xf  R*8   ZCALC     
                                   12333  12334  12350  12362  
0PARAMS              R*8   ZD        (100)
                                   12254s 12295s 12362m 12363  
0PARAMS              R*8   ZI        (100)
                                   12254s 12295s 12350m 12351  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0413
 R*8    Module:  STREAM
0  Label    Line   Line Numbers where Referenced
0100     12337   12323   
0200     12347   12359   
0300     12360   12353   
01000    12342   12341   
01100    12356   12355   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0414
 R*8    Module:  STZERO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     I         
                                   12446m 12448  12449  12452m 12453  12454  12456m 12457  12458  
0                    I     J         
                                   12447m 12448  12449  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0415
 R*8    Module:  STZERO
0  Label    Line   Line Numbers where Referenced
0100     12451   12446   
0200     12450   12447   
0300     12455   12452   
0400     12459   12456   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0416
 R*8    Module:  SUM   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     IXXX      
                                   12471m 12472  12472  
0                    I     JXXX      
                                   12464s 12471  
0                    I     NXXX      
                                   12464s 12471  
0                 f  R*8   SUM       (XIN,YIN,JXXX,NXXX) 
                                   12464  12473m 
0                    R*8   SUMQ      
                                   12470m 12472m 12472  12473  
0                    R*8   XIN       (100)
                                   12464s 12469s 12472  
0                    R*8   YIN       (100)
                                   12464s 12469s 12472  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0417
 R*8    Module:  SUM   
0  Label    Line   Line Numbers where Referenced
0100     12472   12471   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0418
 R*8    Module:  SVADP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     I         
                                   12483s 12490m 12491  12493m 12494  12494  12494  12494  12494  12494  
0                 f  R*8   SVADP     (WACR) 
                                   12478  12494m 
0                    R*8   WACR      
                                   12478s 12491  12494  
0          d         R*8   WCO       (12)
                                   12484s 12486d 12491  12494  12494  12494  
0          d         R*8   WDP       (12)
                                   12485s 12488d 12494  12494  12494  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0419
 R*8    Module:  SVADP 
0  Label    Line   Line Numbers where Referenced
010      12492   12490   
020      12494   12491   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0420
 R*8    Module:  SVAEF 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DPDCS     
                                   12500s 12513  12516  
0          d         R*8   DPO       (16)
                                   12506s 12508d 12513  12516  12516  12516  
0          d         R*8   EFO       (16)
                                   12507s 12510d 12516  12516  12516  
0                    I     I         
                                   12505s 12512m 12513  12515m 12516  12516  12516  12516  12516  12516  
0                 f  R*8   SVAEF     (DPDCS) 
                                   12500  12516m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0421
 R*8    Module:  SVAEF 
0  Label    Line   Line Numbers where Referenced
010      12514   12512   
020      12516   12513   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0422
 R*8    Module:  SVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AKV       (100,10)
                                   12596s 12599m 12605  12609  
0BLOGIC              L     DESGN     (100)
                                   12543s 12553s 12598  
0                    R*8   DSF       (100,10)
                                   12522s 12596s 12599  
0                xf  R*8   DSQRT     
                                   12599  12605  12609  
0                    L     DUMMY     
                                   12595s 12603m 
0                xf  R*8   FPR       
                                   12599  12609  
0                    I     ICO       
                                   12522s 12599  12599  12605  12605  12605  12609  12609  12609  
0SCALAR              I     IMAX      
                                   12547s 12603a 
0                    I     IND       
                                   12522s 12598  12599  12599  12599  12599  12599  12599  12599  12599  12602  12602  12605  
                                   12605  12605  12605  12605  12605  12609  12609  12609  12609  12609  12609  
0                    R*8   PAREA     (100,10)
                                   12522s 12596s 12605  12609  
0PARAMS              R*8   PD        (100)
                                   12528s 12569s 12602  
0DESIGN              R*8   PDD       (100)
                                   12528s 12555s 12599  
0PARAMS              R*8   PI        (100)
                                   12528s 12569s 12602  12605  12609  
0DESIGN              R*8   PID       (100)
                                   12528s 12555s 12599  12599  
0                    R*8   PRV       
                                   12602m 12604  12608  12608m 12609a 
0PARAMS              R*8   R         (100)
                                   12528s 12569s 12605  12609  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0423
 R*8    Module:  SVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   RD        (100)
                                   12528s 12555s 12599  
0                xf  L     SSERCH    
                                   12595s 12603  
0PARAMS              R*8   TI        (100)
                                   12528s 12569s 12605  12609  
0DESIGN              R*8   TID       (100)
                                   12528s 12555s 12599  
0PARAMS              R*8   ZI        (100)
                                   12528s 12569s 12605  12609  
0DESIGN              R*8   ZID       (100)
                                   12528s 12555s 12599  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0424
 R*8    Module:  SVALVE
0  Label    Line   Line Numbers where Referenced
0100     12602   12598   
0200     12604     
0300     12608   12604   
0400     12611   12607   
01000    12612   12601   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0425
 R*8    Module:  SVAMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,NDAT     
                                   12731d 
0                xf  R*8   BIVC      
                                   12791  12804  
0                    R*8   DPDCS     (100)
                                   12693s 12738m 12778m 12791a 12797  12803  
0                    R*8   DPDES     (100)
                                   12693s 12734m 12803  
0                    R*8   DPDOL     
                                   12792m 12793a 12795  12797  
0                xf  R*8   DPFL      
                                   12803  
0                    R*8   DPRAT     
                                   12797m 12799  12799m 12800  
0                xf  R*8   DSQRT     
                                   12735  12736  12743  12744  
0PARAMS              R*8   EF        (100)
                                   12622s 12663s 12801m 12801  12807m 
0DESIGN              R*8   EFD       (100)
                                   12622s 12649s 12807  
0          d         R*8   EFDAT     (113)
                                   12692s 12722d 12804a 
0                    R*8   EFDCS     
                                   12791m 12796  12805  
0                    R*8   EFDOL     
                                   12793m 12796  
0                    R*8   EFOL      
                                   12804m 12805  
0                    R*8   EFP       
                                   12805m 12807  
0                    R*8   EFRAT     
                                   12796m 12798  12798m 12801  
0          d         R*8   EVDAT     (137)
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0426
 R*8    Module:  SVAMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   12691s 12706d 12791a 
0PARAMS              R*8   FI        (100)
                                   12622s 12663s 12744  
0DESIGN              R*8   FID       (100)
                                   12622s 12649s 12736  
0                    I     IDPDCS    
                                   12763m 12768  12770m 12770  12778  12778  
0                    I     IND       
                                   12616s 12732  12734  12734  12734  12735  12735  12735  12736  12736  12736  12736  12736  
                                   12737  12738  12743  12743  12743  12744  12744  12744  12744  12745  12758  12761  12778  
                                   12791  12791  12791  12794  12797  12800  12800  12800  12800  12801  12801  12803  12803  
                                   12804  12806  12806  12806  12807  12807  
0                    I     ISVA      
                                   12756m 12757  12758  12759m 12759  12761  12761  12761  12764  
0                    I     IWAC      
                                   12764m 12765  12765  12766m 12766  12767  12767  12771m 12771  12773  12773  
0                    I     NDAT      
                                   12694s 12733m 12733  12737  
0                    I     NDPDCS    
                                   12754m 12755  12758  12761  12761  12761  12764  12765  12767  12768  12773  
0          d         I     NPASS     (100)
                                   12694s 12731d 12732  12737m 12791  12804  
0                    I     NSVA      
                                   12755m 12757  12764  
0DESIGN              R*8   PDD       (100)
                                   12622s 12649s 12734  
0                    R*8   PDP       
                                   12803m 12806  
0PARAMS              R*8   PI        (100)
                                   12622s 12663s 12744  12800  12800  12806  12806  
0DESIGN              R*8   PID       (100)
                                   12622s 12649s 12734  12736  
0PARAMS              R*8   PR        (100)
                                   12622s 12663s 12800m 12800  12806m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0427
 R*8    Module:  SVAMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   QOLOQ     
                                   12745  
0PARAMS              R*8   R         (100)
                                   12622s 12663s 12744  
0DESIGN              R*8   RD        (100)
                                   12622s 12649s 12736  
0PARAMS              R*8   RPM       (100)
                                   12622s 12663s 12743  
0                    R*8   RPMC      
                                   12743m 12745a 12803a 12804a 
0                    R*8   RPMCD     (100)
                                   12693s 12735m 12743  
0DESIGN              R*8   RPMD      (100)
                                   12622s 12649s 12735  
0PARAMS              R*8   SVA       (100)
                                   12622s 12663s 12758  12761  12791a 12794  
0                xf  R*8   SVADP     
                                   12792  
0                xf  R*8   SVAEF     
                                   12793  
0          d         R*8   SVDAT     (109)
                                   12690s 12696d 12754  12755  12758  12761  12761  12761  12765  12765  12767  12767  12773  
                                   12773  12778  12778  
0PARAMS              R*8   TI        (100)
                                   12622s 12663s 12743a 12744  
0DESIGN              R*8   TID       (100)
                                   12622s 12649s 12735a 12736  
0                    R*8   WAC1      
                                   12765m 12772m 12775  12775  12777  12777  
0                    R*8   WAC2      
                                   12767m 12769  12772  12773m 12776  12776  12777  
0                    R*8   WACFL     
                                   12745m 12746  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0428
 R*8    Module:  SVAMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   WACI      
                                   12744m 12746  
0                    R*8   WACR      
                                   12746m 12753  
0                    R*8   WACS      
                                   12753m 12769  12775  12775m 12776  12776m 12777  12792a 
0                    R*8   WACSD     (100)
                                   12693s 12736m 12745  
0                    R*8   XSVA      
                                   12761m 12765  12765  12767  12767  12773  12773  
0                    R*8   XWAC      
                                   12777m 12778  12778  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0429
 R*8    Module:  SVAMAP
0  Label    Line   Line Numbers where Referenced
0100     12739   12732   
0110     12757   12760   
0120     12761   12757  12758   
0130     12768   12774   
0140     12775   12768  12769   
0300     12803   12794  12795   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0430
 R*8    Module:  SYNGEN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   AVAIL     
                                   12896m 12899m 12899  12901  12902  
0DESIGN              R*8   BRGL      (100)
                                   12821s 12848s 12891  
0PARAMS              R*8   GHP       (100)
                                   12821s 12862s 12889m 12899  12901m 12907m 
0DESIGN              R*8   GHPD      (100)
                                   12821s 12848s 12893  12907  
0                    I     I         
                                   12897m 12898  12899  12903m 12904  12904  
0                    I     IND       
                                   12813s 12889  12891  12891  12891  12891  12891  12891  12893  12898  12901  12902  12904  
                                   12904  12907  12907  
0SHAFTS              I     ISHAFT    (100)
                                   12885s 12898  12898  12904  12904  
0                    R*8   LOSS      
                                   12888s 12891m 12902  12907  
0TITLES              I     NPART     
                                   12844s 12897  12903  
0PARAMS              R*8   RPM       (100)
                                   12821s 12862s 12891  12891  12904m 
0DESIGN              R*8   RPMD      (100)
                                   12821s 12848s 12891  12891  12904  
0DESIGN              R*8   WIND      (100)
                                   12821s 12848s 12891  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0431
 R*8    Module:  SYNGEN
0  Label    Line   Line Numbers where Referenced
050      12900   12897  12898   
060      12905   12903   
0100     12907   12893   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0432
 R*8    Module:  TAP   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                   12989c 
0BLOGIC              L     DESGN     (100)
                                   12934s 12944s 12986  12988m 
0PARAMS              R*8   FD        (100)
                                   12919s 12960s 13001m 13004  13006m 13006  13008  13010  13014  
0DESIGN              R*8   FDD       (100)
                                   12919s 12946s 13000  
0PARAMS              R*8   FGES      (10)
                                   12919s 12960s 12994m 12995  
0PARAMS              R*8   FI        (100)
                                   12919s 12960s 12990  12992  12995m 12996  12997m 12998  13001  13004  13010  
0DESIGN              R*8   FID       (100)
                                   12919s 12946s 13000  
0                    R*8   FIX       
                                   13000m 13001  13004  13004  13010  13010  
0PARAMS              R*8   FOLD      (100)
                                   12919s 12960s 12997  13008m 
0FSUM$C              R*8   FSUM      (100,2)
                                   12919s 12982s 12992  12994  13006  
0SCALAR              I     INCO      (10)
                                   12938s 12994  12995  12996  12997  13006  
0                    I     IND       
                                   12911s 12986  12987a 12988  12989a 12994  12995  12995  12996  12996  12996  12996  12997  
                                   12997  12997  12998  12998  13000  13000  13001  13001  13003  13003  13004  13004  13004  
                                   13004  13004  13004  13006  13006  13006  13006  13007  13007  13008  13008  13010  13010  
                                   13010  13010  13010  13012  13012  13012  13012  13013  13013  13013  13013  13013  13014  
                                   13014  13014  
0SCALAR              I     NCO       (10)
                                   12938s 12990  12992  12992  12993  12993  12994  
0SCALAR              I     NSYS      
                                   12938s 12990  12992  12992  12993  12993  12994  12994  12994  12995  12995  12996  12997  
                                   13006  
0PARAMS              R*8   PD        (100)
                                   12919s 12960s 12993  13007m 13013  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0433
 R*8    Module:  TAP   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0PARAMS              R*8   PI        (100)
                                   12919s 12960s 12993  13007  
0PARAMS              R*8   R         (100)
                                   12919s 12960s 13012m 13013  
0                xs  R*8   SETIN     
                                   12987c 
0SCALAR              R*8   SQF       
                                   12919s 12938s 13013  
0PARAMS              R*8   TD        (100)
                                   12919s 12960s 13003m 13004m 13013  
0PARAMS              R*8   TI        (100)
                                   12919s 12960s 13003  13004  
0DESIGN              R*8   TID       (100)
                                   12919s 12946s 13004  
0BLOGIC              R*8   TIME      
                                   12919s 12944s 12991  
0DESIGN              R*8   U         (100)
                                   12919s 12946s 13004  
0PARAMS              R*8   VD        (100)
                                   12919s 12960s 13013m 13014  
0PARAMS              R*8   VI        (100)
                                   12919s 12960s 12996  
0PARAMS              R*8   WG        (100)
                                   12919s 12960s 13010m 13010  13012  13012  
0DESIGN              R*8   WGD       (100)
                                   12919s 12946s 13010  13012  
0PARAMS              R*8   ZD        (100)
                                   12919s 12960s 13013  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0434
 R*8    Module:  TAP   
0  Label    Line   Line Numbers where Referenced
0100     12989   12986   
0110     12995   12990  12991  12992  12993   
0999     13015     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0435
 R*8    Module:  TAUCAL
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DABS      
                                   13093  13094  
0BLOGIC              L     EXTRAC    (100)
                                   13040s 13050s 13097  
0PARAMS              R*8   FD        (100)
                                   13025s 13066s 13094a 
0PARAMS              R*8   FI        (100)
                                   13025s 13066s 13093a 
0                    R*8   FIN       
                                   13093m 13096  13097  
0                    R*8   FLAVG     
                                   13096m 13097m 13099  13099m 13100  
0                    R*8   FOUT      
                                   13094m 13096  
0                    I     IND       
                                   13019s 13092  13093  13094  13095  13095  13097  13100  13100  13101  13102  
0SCALAR              R*8   S         
                                   13025s 13044s 13100  
0                    R*8   VAVG      
                                   13095m 13098  13098m 13100  
0PARAMS              R*8   VD        (100)
                                   13025s 13066s 13095  
0PARAMS              R*8   VI        (100)
                                   13025s 13066s 13095  
0DESIGN              R*8   VOL       (100)
                                   13025s 13052s 13092  13100  13101  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0436
 R*8    Module:  TAUCAL
0  Label    Line   Line Numbers where Referenced
0100     13101   13092   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0437
 R*8    Module:  TCSOLT
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CCSOCD    
                                   13107s 13112s 13119  13122  
0          d         R*8   COC       (10)
                                   13114s 13116d 13119  13122  13122  13122  
0                    I     I         
                                   13113s 13118m 13119  13121m 13122  13122  13122  13122  13122  13122  
0                 f  R*8   TCSOLT    (CCSOCD) 
                                   13107  13122m 
0          d         R*8   TOT       (10)
                                   13115s 13117d 13122  13122  13122  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0438
 R*8    Module:  TCSOLT
0  Label    Line   Line Numbers where Referenced
010      13120   13118   
020      13122   13119   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0439
 R*8    Module:  TELLIO
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0CK$                 R*8   CK        (120,100)
                                   13201s 13203s 13213a 13222a 13225a 
0                    L     CL        (300)
                                   13205s 13213a 13216a 13227a 
0                    L     CLK       (300)
                                   13205s 13213a 13224a 13227a 
0CN$                 R*8   CN        (120,100)
                                   13201s 13202s 13213a 13214a 13225a 
0                xs  I     INPUT     
                                   13218c 
0                    I     NI        (500)
                                   13204s 13213a 13215a 13226a 
0                    I     NK        (500)
                                   13204s 13213a 13223a 13226a 
0                xs  R*8   PRINTL    
                                   13227c 
0                xs  R*8   PRINTN    
                                   13226c 
0                xs  R*8   PRINTV    
                                   13225c 
0                xs  R*8   SETINT    
                                   13215c 13223c 
0                xs  R*8   SETLOG    
                                   13216c 13224c 
0                xs  R*8   SETVAR    
                                   13214c 13222c 
0                xs  R*8   STZERO    
                                   13213c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0440
 R*8    Module:  TELLIO
0  Label    Line   Line Numbers where Referenced
0100     13222     
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0441
 I      Module:  MAIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*4   ETIME     
                                   13232  13241  
0                xs  I     ITIME     
                                   13234c 13236c 13239c 
0              o     R*4   T         
                                   13232m 13233o 13241m 13242o 
0                    I     T0        
                                   13230s 13235m 13237  13238m 13240  
0              o     R*4   TARRAY    (2)
                                   13231s 13232a 13233o 13241a 13242o 
0                    I     TIME      (3)
                                   13230s 13234a 13235  13236a 13237  13238  13239a 13240  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0442
 I      Module:  MAIN  
0  Label    Line   Line Numbers where Referenced
01       13236   13237   
02       13239   13240   
03       13244   13233  13242   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0443
 R*8    Module:  TIMCC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DEXP      
                                   13344  
0                    R*8   DEXPZ1    
                                   13343m 13344m 13345  13346  13346  
0                    I     IND       
                                   13248s 13339  13346  13346  13346  13346  13349  13350  13351  13353  
0SCALAR              R*8   T         
                                   13272s 13291s 13342  13345  
0                    R*8   TAU       
                                   13248s 13341  13342  13345  
0                 f  R*8   TIMCC     (IND,X,TAU) 
                                   13248  13353m 
0BLOGIC              R*8   TIME      
                                   13272s 13297s 13340  
0DYN                 R*8   TIMR      (2,2700)
                                   13272s 13326s 13346m 13346  13350m 13351m 13353  
0                    R*8   X         
                                   13248s 13339  13349  13350  13351  
0DYN                 R*8   XT        (2,2700)
                                   13272s 13326s 13339m 13346  13346  13349m 
0                    R*8   Z1        
                                   13342m 13343  13344  13344a 
0                    R*8   Z2        
                                   13345m 13346  13346  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0444
 R*8    Module:  TIMCC 
0  Label    Line   Line Numbers where Referenced
010      13349   13340  13341   
020      13352   13348   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0445
 R*4    Module:  TIMEA 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   CURTIM    
                                   13358s 13362s 13363a 
0                xs  R*4   TIME      
                                   13363c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0446
 R*4    Module:  TPROP 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0447
 R*8    Module:  TRIN  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     IND       
                                   13381s 13455  13456  13457  13458  13459  13461  13462  13462  13462  13462  13463  
0SCALAR              R*8   T         
                                   13387s 13406s 13462  
0                    R*8   TIC       
                                   13381s 13457  13458  
0BLOGIC              R*8   TIME      
                                   13387s 13412s 13454  
0DYN                 R*8   TIMR      (2,2700)
                                   13387s 13441s 13457m 13458m 13459  13462m 13462  13463  
0                 f  R*8   TRIN      (IND,X,TIC) 
                                   13381  13459m 13463m 
0                    R*8   X         
                                   13381s 13461  
0DYN                 R*8   XT        (2,2700)
                                   13387s 13441s 13455m 13456m 13461m 13462  13462  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0448
 R*8    Module:  TRIN  
0  Label    Line   Line Numbers where Referenced
010      13461   13454   
020      13464   13460   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0449
 R*8    Module:  TRINT 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     IND       
                                   13468s 13559  13560  13561  13562  13563  13565  13566  13566  13566  13566  13567  
0SCALAR              R*8   T         
                                   13491s 13510s 13566  
0                    R*8   TIC       
                                   13468s 13561  13562  
0BLOGIC              R*8   TIME      
                                   13491s 13516s 13558  
0DYN                 R*8   TINT      (2,100)
                                   13491s 13545s 13561m 13562m 13563  13566m 13566  13567  
0                 f  R*8   TRINT     (IND,X,TIC) 
                                   13468  13563m 13567m 
0                    R*8   X         
                                   13468s 13565  
0DYN                 R*8   XP        (2,100)
                                   13491s 13545s 13559m 13560m 13565m 13566  13566  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0450
 R*8    Module:  TRINT 
0  Label    Line   Line Numbers where Referenced
010      13565   13558   
020      13568   13564   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0451
 R*8    Module:  TRIP  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DYN                 R*8   CLIM      (100)
                                   13578s 13632s 13647  
0                    I     IND       
                                   13572s 13647  13648  13649  13650  
0                    I     INDS      
                                   13572s 13649  
0PARAMS              R*8   RPM       (100)
                                   13578s 13619s 13649  
0                    R*8   SETV      
                                   13572s 13649  
0BLOGIC              R*8   TIME      
                                   13578s 13603s 13649  
0                 f  R*8   TRIP      (IND,SETV,INDS) 
                                   13572  13647m 13650m 
0          d         L     TRLOG     (100)
                                   13645s 13646d 13648  13649m 13650  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0452
 R*8    Module:  TRIP  
0  Label    Line   Line Numbers where Referenced
0100     13650   13648   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0453
 R*8    Module:  TSAT  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   ACF       
                                   13655s 13659  
0                    R*8   CT        
                                   13655s 13661  
0                xf  R*8   DLOG      
                                   13660  
0                    R*8   PR        
                                   13655s 13660a 
0                    R*8   TR        
                                   13660m 13661  
0                 f  R*8   TSAT      (PR,CT,ACF) 
                                   13655  13661m 
0                    R*8   X         
                                   13659m 13660  13660  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0454
 R*8    Module:  TURBIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BH        
                                   13674s 13693s 13759  
0                xs  R*8   BLOCIN    
                                   13751c 
0DESIGN              R*8   BRGL      (100)
                                   13674s 13701s 13755  
0                xs  R*8   DELPT     
                                   13748c 13753c 
0BLOGIC              L     DESGN     (100)
                                   13689s 13699s 13743  13749m 
0PARAMS              R*8   FD        (100)
                                   13674s 13715s 13757m 13758  
0PARAMS              R*8   FI        (100)
                                   13674s 13715s 13757  
0PARAMS              R*8   GHP       (100)
                                   13674s 13715s 13755m 13755  13759  
0                    I     IND       
                                   13666s 13743  13744  13745  13746  13747a 13748a 13749  13751a 13752a 13753a 13754a 13755  
                                   13755  13755  13755  13755  13755  13755  13755  13757  13757  13758  13758  13758  13759  
                                   13759  13759  
0SCALAR              R*8   PY        
                                   13674s 13693s 13759  
0PARAMS              R*8   RPM       (100)
                                   13674s 13715s 13755  13755  13759  
0DESIGN              R*8   RPMD      (100)
                                   13674s 13701s 13755  13755  
0                xs  R*8   SETIN     
                                   13747c 
0                xs  R*8   TPROP     
                                   13754c 
0                xs  R*8   TURBS     
                                   13752c 
0PARAMS              R*8   VD        (100)
                                   13674s 13715s 13758  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0455
 R*8    Module:  TURBIN
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   WIND      (100)
                                   13674s 13701s 13755  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0456
 R*8    Module:  TURBIN
0  Label    Line   Line Numbers where Referenced
0100     13750   13743   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0457
 R*8    Module:  TURBS 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0          d         ?     ,IDAT     
                                   13836d 
0                    R*8   DAT       (1020,10)
                                   13834s 13840a 13844a 
0                xf  R*8   DMAX1     
                                   13845  
0PARAMS              R*8   EF        (100)
                                   13767s 13808s 13846m 13847  13848m 
0                xf  R*8   FAMC      
                                   13844  
0PARAMS              R*8   FI        (100)
                                   13767s 13808s 13842  13846  13849  
0DESIGN              R*8   FID       (100)
                                   13767s 13794s 13842  
0                    R*8   FIF       
                                   13834s 13842m 13844a 
0PARAMS              R*8   GHP       (100)
                                   13767s 13808s 13844m 13845m 13845a 13846  13849m 
0DESIGN              R*8   GHPD      (100)
                                   13767s 13794s 13844  
0                    I     IDAT      (100)
                                   13835s 13837  13839m 13844  
0                    I     IND       
                                   13764s 13835s 13837  13839  13840  13841  13841  13842  13842  13844  13844a 13844  13844  
                                   13845  13845  13846  13846  13846  13846  13847  13848  13849  13849  13849  
0DESIGN              I     MAP       (100)
                                   13794s 13840a 
0          d         I     NDAT      
                                   13835s 13836d 13838m 13838  13839  13840  
0PARAMS              R*8   RPM       (100)
                                   13767s 13808s 13841  
0DESIGN              R*8   RPMD      (100)
                                   13767s 13794s 13841  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0458
 R*8    Module:  TURBS 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   RPMFAC    
                                   13834s 13843m 13844  
0                    R*8   RPMOR     
                                   13834s 13841m 13843  13844a 
0SCALAR              R*8   S         
                                   13767s 13786s 13846  13849  
0DESIGN              R*8   TSR       (100)
                                   13767s 13794s 13846  13849  
0                xs  R*8   TURMAP    
                                   13840c 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0459
 R*8    Module:  TURBS 
0  Label    Line   Line Numbers where Referenced
010      13841   13837   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0460
 R*8    Module:  TURMAP
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   APNO      
                                   13928  
0            i       R*8   DAT       (1020)
                                   13854s 13924s 13931i 13932  13935m 13935  13936  13937  13939m 13939  13940m 13940  
0            i       R*8   FIDES     
                                   13924s 13931i 13939  
0            i       R*8   GHPDES    
                                   13924s 13931i 13940  
0                    I     I         
                                   13925s 13933m 13935  13935  13936  13937  13939  13939  13940  13940  13942m 13942  
0                    I     IX        
                                   13925s 13938m 13939  13939  13940  13940  
0                    I     IY        
                                   13925s 13934m 
0                    I     MAPNO     
                                   13854s 13925s 13928  13931  
0                    I     NXP       
                                   13925s 13937m 13938  13940  13940  13942  
0                    I     NY        
                                   13925s 13932m 13934  
0                sf  R*8   READ      (10,REC=MAPNO)
                                   13928s 
0                    R*8   REC       
                                   13928  
0            i       R*8   RPMDES    
                                   13924s 13931i 13935  
0                    R*8   RPMFAC    
                                   13924s 13936m 13940  
0            i       R*8   UNUSED    
                                   13924s 13931i 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0461
 R*8    Module:  TURMAP
0  Label    Line   Line Numbers where Referenced
010      13941   13938   
020      13942   13934   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0462
 R*8    Module:  TVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xs  R*8   BLOCIN    
                                   14031c 
0                xf  R*8   BVALVE    
                                   14037  
0BLOGIC              L     CALCZ     (100)
                                   13968s 13978s 14047  
0DESIGN              R*8   CT        (100)
                                   13953s 13980s 14047  
0BLOGIC              L     DESGN     (100)
                                   13968s 13978s 14020  14030m 
0DESIGN              R*8   DK        (100)
                                   13953s 13980s 14028  
0PARAMS              R*8   FD        (100)
                                   13953s 13994s 14045m 14049  
0PARAMS              R*8   FI        (100)
                                   13953s 13994s 14044m 14045  
0PARAMS              R*8   FIT       (20,100)
                                   13953s 13994s 14037m 14040  14042  
0FSUM$C              R*8   FSUM      (100,2)
                                   13953s 14016s 14044  
0                xs  R*8   FSUM$S    
                                   14039c 14041c 
0                    I     I         
                                   14023m 14024  14025  14026  14027  14028  
0                    I     IND       
                                   13947s 14020  14021a 14022  14022  14024  14025  14026  14027  14028  14030  14031a 14032  
                                   14032  14032  14033  14033  14033  14034  14034  14034  14037  14037  14037  14037  14037a 
                                   14039a 14040  14040  14041a 14042  14044  14044  14045  14045  14046  14046  14047  14047  
                                   14047  14047  14047  14047  14048  14048  14048  14048  14048  14049  14049  14049  
0                    I     J         
                                   14035m 14036  14037  14037a 14040  14040  14042  14042  
0                    I     K         
                                   14036m 14037  14037  14037a 
0                    I     NIC       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0463
 R*8    Module:  TVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   13947s 14036  
0                    I     NVI       
                                   13947s 14023  14035  14036  
0                    I     NVO       
                                   13947s 14023  14035  
0DYN                 R*8   PAREAC    (100)
                                   13953s 14007s 14037a 
0DESIGN              R*8   PC        (100)
                                   13953s 13980s 14047  
0PARAMS              R*8   PD        (100)
                                   13953s 13994s 14022m 14032m 14033  14034m 14037a 14047  14048  
0DESIGN              R*8   PDD       (100)
                                   13953s 13980s 14022  14025  
0PARAMS              R*8   PI        (100)
                                   13953s 13994s 14033  14034  14037a 
0DESIGN              R*8   PID       (100)
                                   13953s 13980s 14024  
0PARAMS              R*8   PR        (100)
                                   13953s 13994s 14033m 14034  
0PARAMS              R*8   PST       (100)
                                   13953s 13994s 14032  14032  
0PARAMS              R*8   R         (100)
                                   13953s 13994s 14048  
0                xs  R*8   SETIN     
                                   14021c 
0SCALAR              R*8   SQF       
                                   13953s 13972s 14048  
0DESIGN              R*8   TAUV      (100)
                                   13953s 13980s 14037a 
0PARAMS              R*8   TD        (100)
                                   13953s 13994s 14046m 14047  14048  
0PARAMS              R*8   TI        (100)
                                   13953s 13994s 14037a 14046  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0464
 R*8    Module:  TVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0DESIGN              R*8   TID       (100)
                                   13953s 13980s 14027  
0PARAMS              R*8   VD        (100)
                                   13953s 13994s 14048m 14049  
0DESIGN              R*8   WGD       (100)
                                   13953s 13980s 14026  
0                xf  R*8   ZCALC     
                                   14047  
0PARAMS              R*8   ZD        (100)
                                   13953s 13994s 14047m 14048  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0465
 R*8    Module:  TVALVE
0  Label    Line   Line Numbers where Referenced
0100     14031   14020   
0110     14029   14023   
0200     14043   14035   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0466
 R*8    Module:  UNIVC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   DEL       
                                   14113m 14114  
0                    I     HIGH      
                                   14081s 14097m 14101m 14102  14103  14107m 
0                    I     IDAT      
                                   14087m 14101  14111  14111  14112  
0                    I     IND       
                                   14054s 14088  14115  
0          d         I     JJ        (2000)
                                   14080s 14082d 14088  14115m 
0                    I     JN        
                                   14088m 14090  14092  14097  14100  14109m 14110  14110m 14111  14111m 14112  14113  14113  
                                   14113  14115  
0                    I     LOW       
                                   14081s 14096m 14100m 14102  14103  14105m 14109  
0                    I     MID       
                                   14081s 14103m 14104  14105  14107  
0                    I     MM        
                                   14112m 14114  14114  14114  
0                 f  R*8   UNIVC     (IND,XDAT,XINP) 
                                   14054  14114m 
0                    R*8   XDAT      (1)
                                   14054s 14080s 14087  14090  14092  14104  14113  14113  14113  14114  14114  14114  
0                    R*8   XINP      
                                   14054s 14090  14092  14104  14113  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0467
 R*8    Module:  UNIVC 
0  Label    Line   Line Numbers where Referenced
010      14096   14090   
020      14100   14092   
030      14102   14098  14106  14108   
040      14107   14104   
050      14109   14102   
060      14112   14094   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0468
 R*8    Module:  VALVE 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     INDV      
                                   14120s 14197  14198  14198  14199  14199  14201  14201  14203  14203  14203  14204  14204  
                                   14204  14206  14206  14206  14209  14209  14209  14210  14210  14211  
0SCALAR              R*8   T         
                                   14130s 14149s 14203  14204  14206  14209  
0                    R*8   TAU       
                                   14197m 14198m 14199a 
0DESIGN              R*8   TAUV      (100)
                                   14130s 14157s 14197  
0DESIGN              R*8   TAUV2     (100)
                                   14130s 14157s 14198  
0DESIGN              R*8   TCLOSE    (100)
                                   14130s 14157s 14204  14206  
0                xf  R*8   TIMCC     
                                   14199  
0BLOGIC              R*8   TIME      
                                   14130s 14155s 14200  
0DESIGN              R*8   TOPEN     (100)
                                   14130s 14157s 14203  14209  
0                 f  R*8   VALVE     (INDV,X) 
                                   14120  14211m 
0                    R*8   X         
                                   14120s 14198  14199a 
0DYN                 R*8   XV        (2,100)
                                   14130s 14184s 14198  14199m 14201m 14201  14203  14203  14204  14204  14206m 14206  14209m 
                                   14209  14210  14211  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0469
 R*8    Module:  VALVE 
0  Label    Line   Line Numbers where Referenced
010      14203   14200   
020      14209   14203   
030      14210     
040      14211   14202  14204  14207   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0470
 R*8    Module:  VAR   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   DMAX1     
                                   14290  
0                xf  R*8   DMIN1     
                                   14291  
0                    R*8   FIV       
                                   14216s 14290a 14291a 
0                    I     I         
                                   14322m 14323  14325m 14326  14327  14330m 14331  
0                    I     ICO       
                                   14320m 14322  
0SCALAR              I     INCO      (10)
                                   14241s 14294  14295  14320  14323  14327  14331  14331  
0                    I     INDV      
                                   14216s 14294  14294  14295  14296  14297  14298  14299  14300  14301  14302  14303  14304  
                                   14305  14306  14307  14308  14309  14310  14311  14312  14313  14314  14315  14316  14318  
                                   14319  14323  14324  
0                    I     IOC       
                                   14321m 14322  
0                    I     J         
                                   14319m 14320  14321  
0                    I     K         
                                   14326m 14329  
0                    I     KK        
                                   14329m 14330  
0SCALAR              I     NCO       (10)
                                   14241s 14321  
0                    I     NT        
                                   14216s 14289  
0                    I     NVAR      
                                   14216s 14292  14293  14294  14295  14296  14297  14298  14299  14300  14301  14302  14303  
                                   14304  14305  14306  14307  14308  14309  14310  14311  14312  14313  14314  14315  14316  
                                   14317  
0PARAMS              R*8   RPM       (100)
                                   14222s 14263s 14294m 14295m 14323m 14323  14331m 14331  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0471
 R*8    Module:  VAR   
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   T         
                                   14222s 14241s 14292m 
0BLOGIC              R*8   TIME      
                                   14222s 14247s 14293m 
0                    R*8   VARIBL    
                                   14289m 14290m 14290a 14291m 14291a 14293  14294  14295  14296  14297  14298  14299  14300  
                                   14301  14302  14303  14304  14305  14306  14307  14308  14309  14310  14311  14312  14313  
                                   14314  14315  14316  
0                    R*8   VIN       
                                   14216s 14289  
0                    R*8   VINC      
                                   14216s 14289  14290  14291  14292  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0472
 R*8    Module:  VAR   
0  Label    Line   Line Numbers where Referenced
0200     14323   14322   
0300     14325   14318   
0400     14328   14325   
0500     14329   14327   
0600     14331   14330   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0473
 R*8    Module:  VCHAR 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    I     IND       
                                   14358  
0                    I     IVTYPE    
                                   14336s 14359  14360  14361  14362  14363  
0                    I     LOC       
                                   14358m 14360a 14361a 14362a 14363a 
0                    R*8   OPEN      
                                   14336s 14359  14360a 14361a 14362a 14363a 
0                xf  R*8   UNIVC     
                                   14360  14361  14362  14363  
0                 f  R*8   VCHAR     (IND,IVTYPE,OPEN) 
                                   14336  14359m 14360m 14361m 14362m 14363m 
0          d         R*8   VDAT1     (23)
                                   14346s 14350d 14360a 
0          d         R*8   VDAT2     (23)
                                   14347s 14352d 14361a 
0          d         R*8   VDAT3     (23)
                                   14348s 14354d 14362a 
0          d         R*8   VDAT4     (21)
                                   14349s 14356d 14363a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0474
 R*8    Module:  VENT  
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   BVALVE    
                                   14448  14453  
0PARAMS              R*8   FDT       (20,100)
                                   14379s 14420s 14453m 14456  
0PARAMS              R*8   FIT       (20,100)
                                   14379s 14420s 14448m 14451  
0                xs  R*8   FSUM$S    
                                   14450c 14455c 
0                xf  I     IABS      
                                   14446  
0                    I     IND       
                                   14368s 14448  14448a 14448  14451  14451  14453  14453a 14456  14456  
0                    I     INDC      
                                   14368s 14448  14448  14448a 14453  14453  14453a 
0                    I     INDI      
                                   14368s 14446a 14447  
0                    I     INDX      
                                   14446m 14448  14448  14448  14448a 14450a 14451  14453  14453  14453  14453  14453a 14455a 
                                   14456  
0DYN                 R*8   PAREAC    (100)
                                   14379s 14433s 14448a 14453a 
0PARAMS              R*8   PD        (100)
                                   14379s 14420s 14448a 14453a 
0PARAMS              R*8   PST       (100)
                                   14379s 14420s 14448a 14453a 
0DESIGN              R*8   TAUV      (100)
                                   14379s 14406s 14448a 14453a 
0PARAMS              R*8   TD        (100)
                                   14379s 14420s 14453a 
0DESIGN              R*8   VTID      (20)
                                   14379s 14406s 14448a 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0475
 R*8    Module:  VENT  
0  Label    Line   Line Numbers where Referenced
0100     14453   14447   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0476
 R*8    Module:  VHTXFR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0SCALAR              R*8   BT        
                                   14470s 14489s 14539  
0DESIGN              R*8   CPG       (100)
                                   14470s 14497s 14539m 14540  14541  14552  14554  14556  14560  14566  
0                    R*8   CPI       
                                   14540m 14541m 14544  
0                    R*8   DHDT      
                                   14550m 14551a 14554m 14555a 
0                    R*8   DHT       
                                   14551m 14552  14555m 14556  14566m 
0                    R*8   DUMMY     
                                   14565m 
0                    R*8   FCPT      
                                   14544m 14550  14554  14560  14560  
0PARAMS              R*8   FD        (100)
                                   14470s 14511s 14553  14554  
0                xf  R*8   FMUL2     
                                   14545  
0FSUM$C              R*8   FSUM      (100,2)
                                   14470s 14533s 14549  14553  14559  
0                    R*8   FT        
                                   14559m 14560  14560  
0                    R*8   FX        
                                   14461s 14544  14549  14553  14559  
0                    I     IND       
                                   14461s 14539  14539  14539  14539  14540  14541  14541  14541  14541  14541  14542  14542  
                                   14543  14544  14545a 14547  14549a 14549  14551  14552  14552  14553a 14553  14553  14554  
                                   14554  14554  14555  14556  14556  14558  14558  14559  14560  14560  14562  14562  14563  
                                   14564  14564  14564  14565a 14566  14566  14566  
0                    R*8   OMASS     
                                   14549m 14552  14553m 14556  14564m 14565a 14566  
0PARAMS              R*8   R         (100)
                                   14470s 14511s 14539  
0SCALAR              R*8   S         
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0477
 R*8    Module:  VHTXFR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   14470s 14489s 14549  14550  14553  14554  
0                    R*8   SFCPT     
                                   14545m 14550  14554  14560  14560  
0PARAMS              R*8   TD        (100)
                                   14470s 14511s 14542m 14556m 14558m 14560m 14562  
0PARAMS              R*8   TI        (100)
                                   14470s 14511s 14542  14544  14558  14564  
0BLOGIC              R*8   TIME      
                                   14470s 14495s 14546  
0          d         R*8   TOUT      (100)
                                   14537s 14538d 14552m 14554  14562m 14564  14566  
0                xf  R*8   TRIN      
                                   14549  14551  14553  14555  14565  14566  
0DESIGN              R*8   U         (100)
                                   14470s 14497s 14543  
0DESIGN              R*8   VOL       (100)
                                   14470s 14497s 14547  14563  14564  
0                    R*8   VX        
                                   14461s 14564  
0PARAMS              R*8   WG        (100)
                                   14470s 14511s 14541  14541  
0PARAM2              R*8   WGI       (100)
                                   14470s 14510s 14541  14541  
0PARAMS              R*8   XK        (100)
                                   14470s 14511s 14539  14539  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0478
 R*8    Module:  VHTXFR
0  Label    Line   Line Numbers where Referenced
0100     14558   14546  14547   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0479
 R*8    Module:  VVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  R*8   AVALVE    
                                   14664  
0                xs  R*8   BLOCIN    
                                   14658c 
0BLOGIC              L     CALCZ     (100)
                                   14592s 14602s 14674  
0DESIGN              R*8   CT        (100)
                                   14577s 14604s 14674  
0BLOGIC              L     DESGN     (100)
                                   14592s 14602s 14647  14657m 
0DESIGN              R*8   DK        (100)
                                   14577s 14604s 14654  
0                xf  R*8   DMAX1     
                                   14669  
0                xf  R*8   DMIN1     
                                   14670  
0                    L     DUMMY     
                                   14644s 14660m 
0                    L     FCONV     
                                   14644s 14659m 14668m 14671  
0PARAMS              R*8   FD        (100)
                                   14577s 14618s 14676  
0PARAMS              R*8   FI        (100)
                                   14577s 14618s 14667  14668  
0PARAMS              R*8   FI2       (20)
                                   14577s 14618s 14664a 14666  
0          d         R*8   FPZ       (100)
                                   14645s 14646d 14656m 14664a 14668a 14669m 14669a 14670m 14670a 
0                    R*8   FSUM$     
                                   14661m 14666m 14666  14667  14668  
0                    I     I         
                                   14649m 14650  14651  14652  14653  14654  
0SCALAR              I     IMAX      
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0480
 R*8    Module:  VVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   14596s 14660a 
0                    I     IND       
                                   14571s 14647  14648a 14650  14651  14652  14653  14654  14656  14657  14658a 14664  14664  
                                   14664  14664a 14667  14668  14668  14669  14669  14670  14670  14672  14672  14673  14673  
                                   14674  14674  14674  14674  14674  14674  14675  14675  14675  14675  14675  14676  14676  
                                   14676  14677a 
0                    I     J         
                                   14662m 14663  14664a 14664  14666  
0                    I     K         
                                   14663m 14664  14664  14664a 
0                    R*8   LEH       
                                   14642s 14667m 14668a 
0                    I     NIC       
                                   14571s 14663  
0                    I     NVI       
                                   14571s 14649  14662  14663  
0                    I     NVO       
                                   14571s 14649  14662  
0DYN                 R*8   PAREAC    (100)
                                   14577s 14631s 14664a 
0DESIGN              R*8   PC        (100)
                                   14577s 14604s 14674  
0PARAMS              R*8   PD        (100)
                                   14577s 14618s 14672m 14674  14675  
0DESIGN              R*8   PDD       (100)
                                   14577s 14604s 14651  
0PARAMS              R*8   PI        (100)
                                   14577s 14618s 14664a 14672  
0DESIGN              R*8   PID       (100)
                                   14577s 14604s 14650  
0                    R*8   PRV       
                                   14664m 14672  
0PARAMS              R*8   R         (100)
                                   14577s 14618s 14675  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0481
 R*8    Module:  VVALVE
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                xf  L     SERCH     
                                   14644s 14668  
0                xs  R*8   SETIN     
                                   14648c 
0SCALAR              R*8   SQF       
                                   14577s 14596s 14675  
0                xf  L     SSERCH    
                                   14644s 14660  
0                xs  R*8   TAUCAL    
                                   14677c 
0DESIGN              R*8   TAUV      (100)
                                   14577s 14604s 14664a 
0PARAMS              R*8   TD        (100)
                                   14577s 14618s 14673m 14674  14675  
0PARAMS              R*8   TI        (100)
                                   14577s 14618s 14664a 14673  
0DESIGN              R*8   TID       (100)
                                   14577s 14604s 14653  
0SCALAR              R*8   TOL       
                                   14577s 14596s 14667  
0PARAMS              R*8   VD        (100)
                                   14577s 14618s 14675m 14676  
0DESIGN              R*8   WGD       (100)
                                   14577s 14604s 14652  
0                xf  R*8   ZCALC     
                                   14674  
0PARAMS              R*8   ZD        (100)
                                   14577s 14618s 14674m 14675  
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0482
 R*8    Module:  VVALVE
0  Label    Line   Line Numbers where Referenced
0100     14658   14647   
0110     14655   14649   
0200     14666   14662   
0300     14661   14671   
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0483
 R*4    Module:  XHTVAR
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0484
 R*8    Module:  ZCALC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
0                    R*8   A         
                                   14695m 14697  14697  14697  14705  
0                    R*8   AA        
                                   14700m 14702  
0                    R*8   ANG       
                                   14706m 14707a 14710a 
0                    R*8   B         
                                   14696m 14697  14697  14700  14701  14706  
0                    R*8   BB        
                                   14701m 14702  
0                    R*8   C         
                                   14690m 14693  14693  14693  14694  
0                sf  R*8   CBRT      (X)
                                   14689s 14700  14701  
0                    R*8   D         
                                   14691m 14693  14694  
0                xf  R*8   DATAN2    
                                   14706  
0                xf  R*8   DCOS      
                                   14707  
0                xf  R*8   DSIN      
                                   14710  
0                xf  R*8   DSQRT     
                                   14691  14699  14704  14705  
0                    R*8   P         
                                   14692m 14695  14695  14696  14696  14696  14696  14702  14708  14709  
0                    R*8   PR        
                                   14687s 14690  14691  
0                    R*8   Q         
                                   14693m 14695  14696  
0                    R*8   R         
                                   14694m 14696  
0                    R*8   RAD       
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0485
 R*8    Module:  ZCALC 
0Common  e d i o xx  Type  Variable  (Dimensions/Parameters)  Line Numbers where Referenced
                                   14705m 14707  14710  
0                    R*8   S         
                                   14699m 14700  14701  14704m 14706a 
0                    R*8   S1        
                                   14697m 14698  14699a 14704  
0                    R*8   TR        
                                   14687s 14690  14691  14691  14691a 
0                    R*8   X         
                                   14689  14689  14689  14689  
0                    R*8   Z         
                                   14702m 14708m 14712  14712m 14714  
0                    R*8   Z1        
                                   14707m 14708  14709m 14709  14712  14712  
0                    R*8   Z2        
                                   14710m 14711  14711m 14711  14712  14712  
0                 f  R*8   ZCALC     (PR,TR) 
                                   14687  14714m 
1                                           Automated Documentation Facility
+                                           _________ _____________ ________
0FORTRAN Cross Reference Listing for EDSCAN                                                          at 10:18 on 05/06/92  Page 0486
 R*8    Module:  ZCALC 
0  Label    Line   Line Numbers where Referenced
020      14704   14698   
030      14713   14703   
