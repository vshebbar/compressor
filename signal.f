	integer i, x(1)
	a = 0.
	call setsig
	b = 1. / a
	do 1 i = 1,1073741824
1	x(i) = x(i)
	stop
	end
