if test `hostname` = "SS10"
then
	/usr/ccs/bin/make $*
else
	cwd=`pwd`
	rsh ss10 "source /home/cjc/.login;cd $cwd;make"
fi
