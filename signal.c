#include <stdio.h>

main() {
	int i, *x;

	setsig_();
	x = NULL;
	do {
		i = *x++;
	} while (x != NULL);
}
