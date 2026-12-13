#include <stdio.h>
#include <math.h>

int matherr(x)
register struct exception *x;
{
	static int nerr = 0;

	fprintf(stderr, "%d %s %g %g %g\n", x->type, x->name, x->arg1, x->arg2, x->retval);
	return (++nerr <= 1000);
}
