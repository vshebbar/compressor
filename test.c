main() {
	union {
		int i;
		float f;
	} u;
	int i;

	for (i = 0xff700000; i != 0; i += 0x10000) {
		u.i = i & 0x7fffffff;
		printf("%08x %g\t", u.i, u.f);
		u.i = i;
		printf("%08x %g\n", u.i, u.f);
	}
}
