CC = cc
FC = f77
SDIR = /home/edscan/SunOS
MFLAGS =
MFILES = main.o autos.o tellio.o datap.o datapl.o \
	input.o printa.o printl.o printn.o printv.o setint.o \
	setlog.o setvar.o stzero.o datea.o timea.o var.o ascbtm.o setsig.o \
	matherr.o
RFILES1 = knock.o  combin.o comitr.o syngen.o tap.o axcom.o cencom.o convg.o \
	dcnvg.o  dcoolr.o divolm.o divolv.o dvalve.o dvolum.o dynams.o \
	exitr.o  expdr.o  export.o extcon.o fcontl.o fvcont.o ghpitr.o \
	incal.o  intvol.o invold.o involm.o involp.o involv.o lotorq.o \
	mcontl.o motor.o  mvcont.o pcontl.o pdcont.o provol.o pvalve.o \
	pvcont.o rampsw.o ramp.o   reclin.o save.o   sdlvol.o sgcont.o \
	sgctdo.o silncr.o source.o spgov.o  ssgcdo.o ssgcon.o steamc.o \
	stream.o trip.o   turbin.o tvalve.o vchar.o  vent.o   vvalve.o \
	pring.o  acompr.o avalve.o bvalve.o comprs.o dvalv.o  expdrs.o
RFILES2 = hetxfr.o pvalv.o svalve.o tprop.o turbs.o axmap.o blocin.o \
	commap.o delpt.o  drop.o   expmap.o fparm.o  fprm2.o  mix.o \
	molwt.o  pidc.o   pidwr.o  qcal.o   setin.o  stmho.o  stmph.o \
	stmvo.o  svamap.o turmap.o vhtxfr.o asurge.o bivc.o   delzrt.o \
	deriv.o  dpfl.o   famc.o   famc2.o  fmul.o   fmul2.o  fpr.o \
	frec.o   fsum.o   gamma.o  qoloq.o  range.o  redat.o  rinv.o \
	rldlg.o  scfac.o  sflavg.o slewc.o  spint.o  sserch.o stimc.o \
	valve.o  synmot.o rsynmot.o \
	sum.o    svadp.o  svaef.o  taucal.o tcsolt.o timcc.o  trin.o \
	trint.o  tsat.o   univc.o  zcalc.o  steam.o  config.o rpmvar.o \
	run.o    xhtvar.o brncho.o dummies.o segment.o pvsplt.o sscon.o \
	rvalve.o xreclin.o fsgcont.o lvcal.o lvoldp.o lvolum.o \
	qinvolv.o qsdlvol.o qvhtxfr.o sqcont.o tcalc.o tmix.o myuid.o \
	reclin2.o
Make.date: main.a rest.a check eleiih24 eleiih01 cvt showcurve smoothcurve
	touch Make.date
smoothcurve: smoothcurve.o
	$(FC) -g smoothcurve.o -o smoothcurve \
	/home/svlib/uhcbs.a /home/svlib/applib.a /home/svlib/primos.a /home/svlib/subs.a \
	/home/svlib/dati.a /home/svlib/ratlib.a -lxnet
smoothcurve.o: smoothcurve.F ELEIIHCO
	$(FC) $(MFLAGS) -g -c smoothcurve.F
showcurve: showcurve.o pfamc2.o
	$(FC) -g showcurve.o -o showcurve \
	/home/svlib/uhcbs.a /home/svlib/applib.a /home/svlib/primos.a /home/svlib/subs.a \
	/home/svlib/dati.a /home/svlib/ratlib.a -lxnet
showcurve.o: showcurve.F ELEIIHCO
	$(FC) $(MFLAGS) -g -c showcurve.F
#signal: signal.f setsig.o
	#$(FC) -g signal.f setsig.o -o signal
main.a: $(MFILES)
	ar xv /home/svlib/dati.a date_c.o time_c.o
	echo ar qsv main.a $(MFILES) date_c.o time_c.o
	ar qsv /tmp/edscan.main $(MFILES) date_c.o time_c.o
	/bin/mv /tmp/edscan.main main.a
rest.a: $(RFILES1) $(RFILES2)
	echo ar qv rest.a $(RFILES1)
	ar qv /tmp/edscan.rest $(RFILES1)
	echo ar qsv rest.a $(RFILES2)
	ar qsv /tmp/edscan.rest $(RFILES2)
	ld -G -B dynamic -o rest.so $(RFILES1) $(RFILES2)
	/bin/mv /tmp/edscan.rest rest.a
check: $(MFILES) $(RFILES1) $(RFILES2) timvar.o
	$(FC) $(MFLAGS) $(MFILES) $(RFILES1) $(RFILES2) timvar.o /u/lib/gaspro.a /u/lib/primos.a -o check
eleiih24: eleiih24.o
	$(FC) $(MFLAGS) -g eleiih24.o -o eleiih24 /home/svlib/subs.a \
	/home/svlib/hcbs.a /home/svlib/dati.a
eleiih01: eleiih01.o
	$(CC) $(MFLAGS) eleiih01.o -o eleiih01
eleiih01.o: eleiih01.c
	$(CC) $(MFLAGS) -g -c $(SDIR)/$*.c
fnml.o: fnml.c
	$(CC) $(MFLAGS) -g -c $(SDIR)/$*.c
steam.o: steam.f
	$(FC) $(MFLAGS) -g -c $(SDIR)/steam.f
#setsig.o: setsig.c
	#$(CC) -I/usr/ucbinclude -O -g -c $(SDIR)/$*.c
setsig.o: setsig.F
	$(FC) -F setsig.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setsig.f
matherr.o: matherr.c
	$(CC) -O -g -c $(SDIR)/$*.c
accm.o: accm.F ELEIIHCO
	$(FC) -F accm.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/accm.f
acompr.o: acompr.F ELEIIHCO
	$(FC) -F acompr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/acompr.f
actu.o: actu.F ELEIIHCO
	$(FC) -F actu.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/actu.f
ascbtm.o: ascbtm.F
	$(FC) -F ascbtm.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/ascbtm.f
asurge.o: asurge.F ELEIIHCO
	$(FC) -F asurge.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/asurge.f
atrin.o: atrin.F ELEIIHCO
	$(FC) -F atrin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/atrin.f
attdev.o: attdev.F
	$(FC) -F attdev.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/attdev.f
autos.o: autos.F ELEIIHCO
	$(FC) -F autos.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/autos.f
avalve.o: avalve.F ELEIIHCO
	$(FC) -F avalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/avalve.f
axcom.o: axcom.F ELEIIHCO
	$(FC) -F axcom.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/axcom.f
axmap.o: axmap.F ELEIIHCO
	$(FC) -F axmap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/axmap.f
bivc.o: bivc.F
	$(FC) -F bivc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/bivc.f
blocin.o: blocin.F ELEIIHCO
	$(FC) -F blocin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/blocin.f
blockdata.o: blockdata.F ELEIIHCO ELEIIHDA
	$(FC) -F blockdata.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/blockdata.f
brake.o: brake.F ELEIIHCO
	$(FC) -F brake.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/brake.f
brnchi.o: brnchi.F ELEIIHCO
	$(FC) -F brnchi.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/brnchi.f
brncho.o: brncho.F ELEIIHCO
	$(FC) -F brncho.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/brncho.f
brntee.o: brntee.F ELEIIHCO
	$(FC) -F brntee.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/brntee.f
bvalve.o: bvalve.F ELEIIHCO
	$(FC) -F bvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/bvalve.f
cencom.o: cencom.F ELEIIHCO
	$(FC) -F cencom.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/cencom.f
chkint.o: chkint.F ELEIIHCO
	$(FC) -F chkint.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/chkint.f
chklog.o: chklog.F ELEIIHCO
	$(FC) -F chklog.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/chklog.f
chkvar.o: chkvar.F ELEIIHCO
	$(FC) -F chkvar.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/chkvar.f
combin.o: combin.F ELEIIHCO
	$(FC) -F combin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/combin.f
comitr.o: comitr.F ELEIIHCO
	$(FC) -F comitr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/comitr.f
commap.o: commap.F
	$(FC) -F commap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/commap.f
comprs.o: comprs.F ELEIIHCO
	$(FC) -F comprs.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/comprs.f
convg.o: convg.F ELEIIHCO
	$(FC) -F convg.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/convg.f
cooler.o: cooler.F ELEIIHCO
	$(FC) -F cooler.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/cooler.f
datap.o: datap.F ELEIIHCO
	$(FC) -F datap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/datap.f
datapl.o: datapl.F ELEIIHCO
	$(FC) -F datapl.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/datapl.f
datea.o: datea.F
	$(FC) -F datea.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/datea.f
dcnvg.o: dcnvg.F ELEIIHCO
	$(FC) -F dcnvg.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dcnvg.f
dcoolr.o: dcoolr.F ELEIIHCO
	$(FC) -F dcoolr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dcoolr.f
delpt.o: delpt.F ELEIIHCO
	$(FC) -F delpt.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/delpt.f
delzrt.o: delzrt.F ELEIIHCO
	$(FC) -F delzrt.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/delzrt.f
dens.o: dens.F
	$(FC) -F dens.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dens.f
deriv.o: deriv.F ELEIIHCO
	$(FC) -F deriv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/deriv.f
divolm.o: divolm.F ELEIIHCO
	$(FC) -F divolm.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/divolm.f
divolv.o: divolv.F ELEIIHCO
	$(FC) -F divolv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/divolv.f
dpfl.o: dpfl.F
	$(FC) -F dpfl.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dpfl.f
drop.o: drop.F
	$(FC) -F drop.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/drop.f
dvalv.o: dvalv.F ELEIIHCO
	$(FC) -F dvalv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dvalv.f
dvalve.o: dvalve.F ELEIIHCO
	$(FC) -F dvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dvalve.f
dvolmf.o: dvolmf.F ELEIIHCO
	$(FC) -F dvolmf.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dvolmf.f
dvolum.o: dvolum.F ELEIIHCO
	$(FC) -F dvolum.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dvolum.f
dynams.o: dynams.F ELEIIHCO
	$(FC) -F dynams.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dynams.f
eleiih24.o: eleiih24.F
	$(FC) -F eleiih24.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/eleiih24.f
exitr.o: exitr.F ELEIIHCO
	$(FC) -F exitr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/exitr.f
expdr.o: expdr.F ELEIIHCO
	$(FC) -F expdr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/expdr.f
expdrs.o: expdrs.F ELEIIHCO
	$(FC) -F expdrs.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/expdrs.f
expmap.o: expmap.F
	$(FC) -F expmap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/expmap.f
export.o: export.F ELEIIHCO
	$(FC) -F export.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/export.f
extcon.o: extcon.F ELEIIHCO
	$(FC) -F extcon.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/extcon.f
famc.o: famc.F
	$(FC) -F famc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/famc.f
famc2.o: famc2.F
	$(FC) -F famc2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/famc2.f
fcontl.o: fcontl.F ELEIIHCO
	$(FC) -F fcontl.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fcontl.f
flow.o: flow.F ELEIIHCO
	$(FC) -F flow.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/flow.f
fmul.o: fmul.F ELEIIHCO
	$(FC) -F fmul.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fmul.f
fmul2.o: fmul2.F ELEIIHCO
	$(FC) -F fmul2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fmul2.f
fparm.o: fparm.F
	$(FC) -F fparm.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fparm.f
fpr.o: fpr.F
	$(FC) -F fpr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fpr.f
fprm2.o: fprm2.F
	$(FC) -F fprm2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fprm2.f
frec.o: frec.F ELEIIHCO
	$(FC) -F frec.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/frec.f
fsum.o: fsum.F ELEIIHCO
	$(FC) -F fsum.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fsum.f
fvcont.o: fvcont.F ELEIIHCO
	$(FC) -F fvcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fvcont.f
gamma.o: gamma.F
	$(FC) -F gamma.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/gamma.f
ghpitr.o: ghpitr.F ELEIIHCO
	$(FC) -F ghpitr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/ghpitr.f
hdcal.o: hdcal.F ELEIIHCO
	$(FC) -F hdcal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/hdcal.f
header.o: header.F ELEIIHCO
	$(FC) -F header.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/header.f
hetxfr.o: hetxfr.F ELEIIHCO
	$(FC) -F hetxfr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/hetxfr.f
hgbyp.o: hgbyp.F ELEIIHCO
	$(FC) -F hgbyp.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/hgbyp.f
incal.o: incal.F ELEIIHCO
	$(FC) -F incal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/incal.f
index.o: index.F ELEIIHCO
	$(FC) -F index.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/index.f
input.o: input.F ELEIIHCO ELEIIHNL
	$(FC) -F input.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/input.f
intvol.o: intvol.F ELEIIHCO
	$(FC) -F intvol.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/intvol.f
invold.o: invold.F ELEIIHCO
	$(FC) -F invold.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/invold.f
involm.o: involm.F ELEIIHCO
	$(FC) -F involm.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/involm.f
involp.o: involp.F ELEIIHCO
	$(FC) -F involp.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/involp.f
involv.o: involv.F ELEIIHCO
	$(FC) -F involv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/involv.f
knock.o: knock.F ELEIIHCO
	$(FC) -F knock.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/knock.f
lfamc.o: lfamc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lfamc.f
	$(FC) -F lfamc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lfamc.f
lfamc2.o: lfamc2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lfamc2.f
	$(FC) -F lfamc2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lfamc2.f
lotorq.o: lotorq.F ELEIIHCO
	$(FC) -F lotorq.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lotorq.f
lvcal.o: lvcal.F ELEIIHCO
	$(FC) -F lvcal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lvcal.f
lvoldp.o: lvoldp.F ELEIIHCO
	$(FC) -F lvoldp.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lvoldp.f
lvolum.o: lvolum.F ELEIIHCO
	$(FC) -F lvolum.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/lvolum.f
main.o: main.F ELEIIHCO
	$(FC) -F main.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/main.f
mcontl.o: mcontl.F ELEIIHCO
	$(FC) -F mcontl.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/mcontl.f
mix.o: mix.F ELEIIHCO
	$(FC) -F mix.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/mix.f
molwt.o: molwt.F ELEIIHCO
	$(FC) -F molwt.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/molwt.f
motitr.o: motitr.F ELEIIHCO
	$(FC) -F motitr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/motitr.f
motor.o: motor.F ELEIIHCO
	$(FC) -F motor.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/motor.f
mtrain.o: mtrain.F ELEIIHCO
	$(FC) -F mtrain.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/mtrain.f
mvcont.o: mvcont.F ELEIIHCO
	$(FC) -F mvcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/mvcont.f
node.o: node.F ELEIIHCO
	$(FC) -F node.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/node.f
orifce.o: orifce.F ELEIIHCO
	$(FC) -F orifce.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/orifce.f
pcompr.o: pcompr.F ELEIIHCO
	$(FC) -F pcompr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pcompr.f
pcontl.o: pcontl.F ELEIIHCO
	$(FC) -F pcontl.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pcontl.f
pconv.o: pconv.F ELEIIHCO
	$(FC) -F pconv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pconv.f
pdcont.o: pdcont.F ELEIIHCO
	$(FC) -F pdcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pdcont.f
pfamc.o: pfamc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pfamc.f
	$(FC) -F pfamc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pfamc.f
pfamc2.o: pfamc2.F
	$(FC) -F pfamc2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pfamc2.f
pidc.o: pidc.F ELEIIHCO
	$(FC) -F pidc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pidc.f
pidr.o: pidr.F ELEIIHCO
	$(FC) -F pidr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pidr.f
pidrwr.o: pidrwr.F ELEIIHCO
	$(FC) -F pidrwr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pidrwr.f
pidwr.o: pidwr.F ELEIIHCO
	$(FC) -F pidwr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pidwr.f
pipe.o: pipe.F ELEIIHCO
	$(FC) -F pipe.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pipe.f
pncal.o: pncal.F ELEIIHCO
	$(FC) -F pncal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pncal.f
pnode.o: pnode.F ELEIIHCO
	$(FC) -F pnode.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pnode.f
pring.o: pring.F ELEIIHCO
	$(FC) -F pring.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pring.f
printa.o: printa.F ELEIIHCO
	$(FC) -F printa.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/printa.f
printl.o: printl.F ELEIIHCO
	$(FC) -F printl.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/printl.f
printn.o: printn.F ELEIIHCO
	$(FC) -F printn.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/printn.f
printv.o: printv.F ELEIIHCO
	$(FC) -F printv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/printv.f
provol.o: provol.F ELEIIHCO
	$(FC) -F provol.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/provol.f
pturbs.o: pturbs.F ELEIIHCO
	$(FC) -F pturbs.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pturbs.f
pump.o: pump.F ELEIIHCO
	$(FC) -F pump.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pump.f
pvalv.o: pvalv.F ELEIIHCO
	$(FC) -F pvalv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pvalv.f
pvalve.o: pvalve.F ELEIIHCO
	$(FC) -F pvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pvalve.f
pvcont.o: pvcont.F ELEIIHCO
	$(FC) -F pvcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pvcont.f
qcal.o: qcal.F ELEIIHCO
	$(FC) -F qcal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/qcal.f
qoloq.o: qoloq.F
	$(FC) -F qoloq.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/qoloq.f
ramp.o: ramp.F ELEIIHCO
	$(FC) -F ramp.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/ramp.f
rampsw.o: rampsw.F ELEIIHCO
	$(FC) -F rampsw.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rampsw.f
range.o: range.F
	$(FC) -F range.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/range.f
reclin.o: reclin.F ELEIIHCO
	$(FC) -F reclin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/reclin.f
redat.o: redat.F
	$(FC) -F redat.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/redat.f
rinv.o: rinv.F
	$(FC) -F rinv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rinv.f
rldlg.o: rldlg.F ELEIIHCO
	$(FC) -F rldlg.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rldlg.f
rlgdr.o: rlgdr.F ELEIIHCO
	$(FC) -F rlgdr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rlgdr.f
save.o: save.F ELEIIHCO
	$(FC) -F save.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/save.f
scfac.o: scfac.F ELEIIHCO
	$(FC) -F scfac.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/scfac.f
sdlvol.o: sdlvol.F ELEIIHCO
	$(FC) -F sdlvol.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sdlvol.f
serv.o: serv.F ELEIIHCO
	$(FC) -F serv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/serv.f
setcon.o: setcon.F ELEIIHCO
	$(FC) -F setcon.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setcon.f
setin.o: setin.F ELEIIHCO
	$(FC) -F setin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setin.f
setint.o: setint.F ELEIIHCO
	$(FC) -F setint.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setint.f
setlog.o: setlog.F ELEIIHCO
	$(FC) -F setlog.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setlog.f
setmul.o: setmul.F ELEIIHCO
	$(FC) -F setmul.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setmul.f
setsys.o: setsys.F ELEIIHCO
	$(FC) -F setsys.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setsys.f
setvar.o: setvar.F ELEIIHCO
	$(FC) -F setvar.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/setvar.f
sflavg.o: sflavg.F ELEIIHCO
	$(FC) -F sflavg.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sflavg.f
sgcont.o: sgcont.F ELEIIHCO
	$(FC) -F sgcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sgcont.f
sgctdo.o: sgctdo.F ELEIIHCO
	$(FC) -F sgctdo.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sgctdo.f
silncr.o: silncr.F ELEIIHCO
	$(FC) -F silncr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/silncr.f
slewc.o: slewc.F ELEIIHCO
	$(FC) -F slewc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/slewc.f
sndord.o: sndord.F ELEIIHCO
	$(FC) -F sndord.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sndord.f
source.o: source.F ELEIIHCO
	$(FC) -F source.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/source.f
spgov.o: spgov.F ELEIIHCO
	$(FC) -F spgov.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/spgov.f
spint.o: spint.F ELEIIHCO
	$(FC) -F spint.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/spint.f
sserch.o: sserch.F ELEIIHCO
	$(FC) -F sserch.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sserch.f
ssgcdo.o: ssgcdo.F ELEIIHCO
	$(FC) -F ssgcdo.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/ssgcdo.f
ssgcon.o: ssgcon.F ELEIIHCO
	$(FC) -F ssgcon.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/ssgcon.f
steamc.o: steamc.F ELEIIHCO
	$(FC) -F steamc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/steamc.f
stimc.o: stimc.F ELEIIHCO
	$(FC) -F stimc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/stimc.f
stmho.o: stmho.F ELEIIHCO
	$(FC) -F stmho.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/stmho.f
stmph.o: stmph.F ELEIIHCO
	$(FC) -F stmph.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/stmph.f
stmvo.o: stmvo.F ELEIIHCO
	$(FC) -F stmvo.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/stmvo.f
stream.o: stream.F ELEIIHCO
	$(FC) -F stream.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/stream.f
stzero.o: stzero.F ELEIIHCO
	$(FC) -F stzero.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/stzero.f
sum.o: sum.F
	$(FC) -F sum.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sum.f
svadp.o: svadp.F
	$(FC) -F svadp.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/svadp.f
svaef.o: svaef.F
	$(FC) -F svaef.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/svaef.f
svalve.o: svalve.F ELEIIHCO
	$(FC) -F svalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/svalve.f
svamap.o: svamap.F ELEIIHCO
	$(FC) -F svamap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/svamap.f
syngen.o: syngen.F ELEIIHCO
	$(FC) -F syngen.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/syngen.f
synmot.o: synmot.F ELEIIHCO
	$(FC) -F synmot.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/synmot.f
rsynmot.o: rsynmot.F ELEIIHCO
	$(FC) -F rsynmot.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rsynmot.f
tap.o: tap.F ELEIIHCO
	$(FC) -F tap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tap.f
taucal.o: taucal.F ELEIIHCO
	$(FC) -F taucal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/taucal.f
tcsolt.o: tcsolt.F
	$(FC) -F tcsolt.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tcsolt.f
tellio.o: tellio.F ELEIIHCO
	$(FC) -F tellio.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tellio.f
timcc.o: timcc.F ELEIIHCO
	$(FC) -F timcc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/timcc.f
timea.o: timea.F
	$(FC) -F timea.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/timea.f
timinv.o: timinv.F ELEIIHCO
	$(FC) -F timinv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/timinv.f
tkcal.o: tkcal.F ELEIIHCO
	$(FC) -F tkcal.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tkcal.f
tprop.o: tprop.F ELEIIHCO
	$(FC) -F tprop.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tprop.f
trin.o: trin.F ELEIIHCO
	$(FC) -F trin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/trin.f
trint.o: trint.F ELEIIHCO
	$(FC) -F trint.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/trint.f
trip.o: trip.F ELEIIHCO
	$(FC) -F trip.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/trip.f
tsat.o: tsat.F
	$(FC) -F tsat.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tsat.f
turbin.o: turbin.F ELEIIHCO
	$(FC) -F turbin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/turbin.f
turbs.o: turbs.F ELEIIHCO
	$(FC) -F turbs.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/turbs.f
turmap.o: turmap.F ELEIIHCO
	$(FC) -F turmap.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/turmap.f
tvalve.o: tvalve.F ELEIIHCO
	$(FC) -F tvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tvalve.f
univc.o: univc.F
	$(FC) -F univc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/univc.f
uvalve.o: uvalve.F ELEIIHCO
	$(FC) -F uvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/uvalve.f
valv.o: valv.F ELEIIHCO
	$(FC) -F valv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/valv.f
var.o: var.F ELEIIHCO
	$(FC) -F var.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/var.f
vchar.o: vchar.F
	$(FC) -F vchar.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/vchar.f
vent.o: vent.F ELEIIHCO
	$(FC) -F vent.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/vent.f
vhtxfr.o: vhtxfr.F ELEIIHCO
	$(FC) -F vhtxfr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/vhtxfr.f
vicos.o: vicos.F
	$(FC) -F vicos.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/vicos.f
volume.o: volume.F ELEIIHCO
	$(FC) -F volume.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/volume.f
vvalve.o: vvalve.F ELEIIHCO
	$(FC) -F vvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/vvalve.f
xmittr.o: xmittr.F ELEIIHCO
	$(FC) -F xmittr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/xmittr.f
zcalc.o: zcalc.F
	$(FC) -F zcalc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/zcalc.f
config.o: config.F
	$(FC) -F config.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/config.f
rpmvar.o: rpmvar.F
	$(FC) -F rpmvar.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rpmvar.f
run.o: run.F
	$(FC) -F run.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/run.f
xhtvar.o: xhtvar.F
	$(FC) -F xhtvar.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/xhtvar.f
dummies.o: dummies.F
	$(FC) -F dummies.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/dummies.f
valve.o: valve.F ELEIIHCO
	$(FC) -F valve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/valve.f
segment.o: segment.F ELEIIHCO
	$(FC) -F segment.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/segment.f
pvsplt.o: pvsplt.F ELEIIHCO
	$(FC) -F pvsplt.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/pvsplt.f
sscon.o: sscon.F ELEIIHCO
	$(FC) -F sscon.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sscon.f
rvalve.o: rvalve.F ELEIIHCO
	$(FC) -F rvalve.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/rvalve.f
xreclin.o: xreclin.F ELEIIHCO
	$(FC) -F xreclin.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/xreclin.f
fsgcont.o: fsgcont.F ELEIIHCO
	$(FC) -F fsgcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/fsgcont.f

qinvolv.o: qinvolv.F ELEIIHCO
	$(FC) -F qinvolv.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/qinvolv.F
qsdlvol.o: qsdlvol.F ELEIIHCO
	$(FC) -F qsdlvol.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/qsdlvol.F
qvhtxfr.o: qvhtxfr.F ELEIIHCO
	$(FC) -F qvhtxfr.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/qvhtxfr.F
sqcont.o: sqcont.F ELEIIHCO
	$(FC) -F sqcont.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/sqcont.F
tcalc.o: tcalc.F ELEIIHCO
	$(FC) -F tcalc.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tcalc.F
tmix.o: tmix.F ELEIIHCO
	$(FC) -F tmix.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/tmix.F
myuid.o: myuid.F
	$(FC) -F myuid.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/myuid.F
reclin2.o: reclin2.F ELEIIHCO
	$(FC) -F reclin2.F
	$(FC) $(MFLAGS) -g -c $(SDIR)/reclin2.f
