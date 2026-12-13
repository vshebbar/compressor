#include <stdio.h>
#include <signal.h>
extern int errno;

setsig_() {
	void handler();
	struct sigvec old, new;

	new.sv_handler = handler;
	new.sv_mask = new.sv_flags = 0;
	if (sigvec(SIGFPE, &new, &old) < 0 ||
			sigvec(SIGBUS, &new, &old) < 0 ||
			sigvec(SIGSEGV, &new, &old) < 0) {
		fprintf(stderr, "Can't install signal handlers: code %d\n", errno);
		exit(errno);
	}
}

void handler(sig, code, context, data)
int sig, code;
struct sigcontext *context;
void *data;
{
	int at;
	static char unknown[64];
	static char *messages[] = {
		unknown, 
		"integer divide by zero",
		"floating overflow",
		"floating divide by zero",
		"floating underflow",
		"floating inexact result",
		"branch/set on unordered condition",
		"not a number",
		"operand error",
	};

	at = context->sc_pc;
	switch (sig) {
	case SIGFPE:
		if (code < 1 || code > 8) {
			sprintf(unknown, "unknown code %d", code);
			code = 0;
		}
		fprintf(stderr, "Floating point exception: %s at 0x%x\n",
			messages[code], at);
		break;
	case SIGBUS:
		fprintf(stderr, "Bus error at 0x%x\n", at);
		break;
	case SIGSEGV:
		fprintf(stderr, "Segmentation violation at 0x%x\n", at);
	}
	switch (sig) {
	case SIGFPE:
		return;
	case SIGBUS:
	case SIGSEGV:
		exit(sig);
	}
}
