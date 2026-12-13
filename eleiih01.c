#include <stdio.h>
#include <ctype.h>
/* jcl converter for edscan */
main() {
	char *cp;
	int i;
	FILE *ofp;
	int linect, nameln[3], page;
	static char *name[] = { "SOURCE.F", "DATA", "PLOT" };
	char line[81];
	char *value, *strchr();
	int n, last;

	cp = line;
	for (i = 0; i < 3; ++i) {
		if (cp != NULL)
			while ((cp = fgets(line, sizeof line, stdin)) != NULL &&
					line[0] == '/')
				;
		if (cp == NULL) {
			fprintf(stderr, "missing input for %s file\n", name[i]);
			if (i < 2)
				exit(1);
		} else {
			if ((ofp = fopen(name[i], "w")) == NULL) {
				fprintf(stderr, "can't open %s file\n", name[i]);
				exit(1);
			}
			page = 0;
			linect = 9999;
			do {
				if (++linect > 60) {
					fprintf(stdout, "1Input for file %-56s Page %3d\n",
						name[i], ++page);
					fputs(" --------------------------------------------------------------------------------\n", stdout);
					linect = 2;
				}
				fputc(' ', stdout);
				fputs(line, stdout);
				if (i != 1 || (cp = strchr(line, '.')) == NULL || cp[1] != '.' ||
						cp[2] != '.')
					fputs(line, ofp);
				else if ((value = strchr(line, '=')) == NULL)
					fputs(line, ofp);
				else {
					for (n = 6, cp = line; n > 0; ++cp)
						if (*cp == '(')
							break;
						else if (*cp != ' ')
							--n;
					if (*cp != '(')
						fputs(line, ofp);
					else {
						*cp = 0;
						n = atoi(++cp);
						while (isdigit(*cp))
							++cp;
						if (cp[0] != '.' || cp[1] != '.' || cp[2] != '.' ||
								!isdigit(cp[3]))
							fputs(line, ofp);
						else {
							last = atoi(cp+3);
							while (n <= last) {
								fprintf(ofp, "%s(%d)%s", line, n, value);
								++n;
							}
						}
					}
				}
			} while ((cp = fgets(line, sizeof line, stdin)) != NULL &&
				line[0] != '/');
			fclose(ofp);
		}
	}
	exit(0);
}
