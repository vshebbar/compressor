#include <stdio.h>
#include <ctype.h>

#define LOGICAL_1 2
#define LOGICAL_2 3
#define LOGICAL_4 4
#define INTEGER_1 6
#define INTEGER_2 7
#define INTEGER_4 8
#define REAL_4 10
#define REAL_8 11
#define COMPLEX_8 12
#define COMPLEX_16 13
#define CHARACTER 14

struct var {
	unsigned char array_flag, type;
	unsigned short elsize;
	char *addr;
	unsigned char ndim, f6, f7, f8;
	unsigned long totsize;
	char *base;
	int dim[1];
};

struct item {
	char *name;
	struct var *var;
};

struct namel {
	char *name;
	long items;
	struct item list[1];
};

int endrec, intrec, filetype, buffersize, accessm, reclen, real_reclen,
	zero, lasterror, buffer;
int _default_new, _default_zero, _nof77, lasterrorunit;

struct namel *format_ptr;
char *thisrec, *begrec, *recptr;
int error, no_blanks, _vms_fortran, direction, form, recsize;
int check_rec(), errputs(), next_char(), strlen(), write_A();
struct var *evaluate_name();

double realpart = 0., immpart = 0.;

s_rsni(arg)
void *arg;
{
	return start_rec_f(0, 0, 3, 0, arg);
}

e_rsni()
{
	return end_rec_n(0, 0);
}

s_rsne(arg)
void *arg;
{
	return start_rec_f(0, 0, 3, 1, arg);
}

e_rsne()
{
	return end_rec_n(0, 0);
}

s_rdni(arg)
void *arg;
{
	return start_rec_f(0, 1, 3, 0, arg);
}

e_rdni()
{
	return end_rec_n(0, 1);
}

s_rdne(arg)
void *arg;
{
	return start_rec_f(0, 1, 3, 1, arg);
}

e_rdne()
{
	return end_rec_n(0, 1);
}

s_wsni(arg)
void *arg;
{
	return start_rec_f(1, 0, 3, 0, arg);
}

e_wsni()
{
	return end_rec_n(1, 0);
}

s_wsne(arg)
void *arg;
{
	return start_rec_f(1, 0, 3, 1, arg);
}

e_wsne()
{
	return end_rec_n(1, 0);
}

s_wdni(arg)
void *arg;
{
	return start_rec_f(1, 1, 3, 0, arg);
}

e_wdni()
{
	return end_rec_n(1, 1);
}

s_wdne(arg)
void *arg;
{
	return start_rec_f(1, 1, 3, 1, arg);
}

e_wdne()
{
	return end_rec_n(1, 1);
}

end_rec_n(arg1, arg2)
int arg1, arg2;
{
	struct namel *namelist = format_ptr; 

	_assert(form == 3, "fnml.c", 170);
	if (direction == 0) {
		if ((error = get_groupname(namelist->name)) != 0)
			return ioerror(thisrec);
		if ((error = input_group(namelist)) != 0)
			return ioerror(thisrec);
	} else {
		if ((error = output_group(namelist)) != 0)
			return ioerror(thisrec);
	}
	return end_rec_f(arg1, arg2, 3);
}

get_groupname(name)
char *name;
{
	char char_test, char_in;

	do {
		skip_blanks();
		if (*recptr == '$' || *recptr == '&') {
			char *test_p;

			test_p = name;
			++recptr;
			skip_blanks();
			while (!end_of_rec() && *test_p != 0) {
				char_test = *test_p++;
				if (islower(char_test))
					char_test = toupper(char_test);
				char_in = *recptr++;
				if (islower(char_in))
					char_in = toupper(char_in);
				if (char_test != char_in)
					goto next;
			}
			if (*test_p == 0 &&
					(end_of_rec() || *recptr == ' ' || *recptr == '\t'))
				return 0;
next:;
		}
		error = next_record();
	} while (error == 0);
	return error;
}

input_group(namelist)
struct namel *namelist;
{
	int code;
	char *addr;
	int length;
	int type;
	int count;

	if (code = skip_white_space())
		return code;
	while (*recptr != '$' && *recptr != '&') {
		if (*recptr == '?') {
			print_namelist(namelist);
			if (code = next_record())
				return code;
		} else {
			if (code = evaluate_entity(namelist, &addr, &length, &type, &count))
				return code;
			if (code = skip_white_space())
				return code;
			if (*recptr != '=')
				return 111;
			if (code = next_char())
				return code;
			if (code = assign_to_entity(namelist, addr, length, type, count))
				return code;
		}
		if (code = skip_white_space())
			return code;
	}
	return 0;
}

assign_to_entity(namelist, addr, length, type, count)
struct namel *namelist;
char *addr;
{
	int code;
	char curr_char;
	char *start;
	int ic;
	int iv;
	int quote;
	int repeat_count;

	do {
		if (code = skip_white_space())
			return code;
		if (end_of_rec())
			curr_char = 0;
		else {
			if (isalnum(*recptr)) {
				start = recptr;
				while (!end_of_rec() && (isalnum(*recptr) || *recptr == '.' ||
						*recptr == '$' || *recptr == '_'))
					++recptr;
				while (!end_of_rec() && (*recptr == ' ' || *recptr == '\t'))
					++recptr;
				if (end_of_rec())
					curr_char = 0;
				else
					curr_char = *recptr;
				recptr = start;
			} else if (*recptr == '$' || *recptr == '&')
				return 0;
			else
				curr_char = 0;
		}
		repeat_count = 1;
		if (curr_char != 0) {
			if (curr_char == '=' || curr_char == '(' || curr_char == '?')
				return 0;
			if (curr_char == '*') {
				if (code = get_nml_unsigned(&repeat_count))
					return code;
				if (repeat_count < 0)
					return 114;
				if (*recptr != '*')
					return 113;
				_assert(*recptr == '*', "fnml.c", 311);
				++recptr;
			}
		}
		if (repeat_count > count)
			return 116;
		if (!end_of_rec() && *recptr != ',' && *recptr != ' ' &&
				*recptr != '\t') {
			if (*recptr == '\'') {
				if (type != 14)
					return 115;
				if (code = next_char())
					return code;
				ic = 0;
				quote = 0;
				while (quote == 0 || *recptr == '\'') {
					if (quote == 0 &&
							*recptr == '\'')
						quote = 1;
					else {
						quote = 0;
						if (ic < length) {
							iv = 0;
							while (iv < repeat_count) {
								addr[ic + iv * length] = *recptr;
								++iv;
							}
						}
						++ic;
					}
					if (code = next_char())
						return code;
				}
				while (ic < length) {
					iv = 0;
					while (iv < repeat_count) {
						addr[ic + iv * length] = ' ';
						++iv;
					}
					++ic;
				}
			} else {
				realpart = 0.;
				immpart = 0.;
				if (*recptr == '(') {
					if (code = next_char())
						return code;
					if (code = get_namelist_real(&realpart))
						return code;
					if (code = skip_white_space())
						return code;
					if (*recptr != ',')
						return 118;
					if (code = next_char())
						return code;
					if (code = get_namelist_real(&immpart))
						return code;
					if (*recptr != ')')
						return 117;
					if (code = next_char())
						return code;
				} else if (is_real()) {
					if (code = get_namelist_real(&realpart))
						return code;
				} else {
					if (*recptr == '.' && (code = next_char()))
						return code;
					if (*recptr == 't' || *recptr == 'T')
						if (_vms_fortran)
							realpart = -1.;
						else
							realpart = 1.;
					else if (*recptr != 'f' && *recptr != 'F')
						return 119;
					else
						realpart = 0.;
					while (!end_of_rec() && *recptr != ',' && *recptr != ' ' &&
							*recptr != '\t')
						++recptr;
				}
				switch (type) {
				case LOGICAL_1: case LOGICAL_2: case LOGICAL_4:
				case INTEGER_1: case INTEGER_2: case INTEGER_4: /* +41c */
					iv = 0;
					while (iv < repeat_count) {
						asstoint(length * iv + addr, length, (int) realpart);
						++iv;
					}
					break;
				case REAL_4: case REAL_8: case 27: case 28: /* +450 */
					iv = 0;
					while (iv < repeat_count) {
						asstofloat(length * iv + addr, length, realpart);
						++iv;
					}
					break;
				case COMPLEX_8: case COMPLEX_16: case 29: case 30: /* +480 */
					iv = 0;
					while (iv < repeat_count) {
						asstofloat(length * iv + addr, length / 2, realpart);
						asstofloat(length * iv + addr + length / 2, length / 2,
							immpart);
						++iv;
					}
					break;
				case 5: case 9: default: /* +4e4 */
					return 115;
				}
			}
		}
		count -= repeat_count;
		addr += length * repeat_count;
		if (code = skip_white_space())
			return code;
	} while (*recptr != ',' || !(code = next_char()));
	return code;
}

is_real()
{
	int ok;

	if (*recptr == '.') {
		++recptr;
		if (!end_of_rec() && isdigit(*recptr)) {
			--recptr;
			return 1;
		}
		--recptr;
		return 0;
	}
	ok = 1;
	if (!isdigit(*recptr) && *recptr != '-' && *recptr != '+')
		ok = 0;
	return ok;
}

get_namelist_real(arg)
double *arg;
{
	int end_of_rec();
	int exp_ten;
	int (*dummy3)();
	int is_negative;
	double fp2;
	double fp1;
	int exponent;

	dummy3 = end_of_rec;
	exp_ten = 0;
	is_negative = 0;
	if (error = skip_white_space())
		return error;
	if (*recptr == '+' || *recptr == '-') {
		is_negative = *recptr == '-';
		++recptr;
	}
	fp2 = 0.;
	while (!end_of_rec() && isdigit(*recptr)) {
		fp2 = fp2 * 10. + (*recptr - '0');
		++recptr;
	}
	if (!end_of_rec() && *recptr == '.') {
		if (error = next_char())
			return error;
		while (!end_of_rec() && isdigit(*recptr)) {
			fp2 = fp2 * 10. + (*recptr - '0');
			++recptr;
			--exp_ten;
		}
	}
	if (!end_of_rec() && (*recptr == 'e' || *recptr == 'E' || *recptr == 'd' ||
			*recptr == 'D')) {
		if (error = next_char())
			return error;
		if (error = get_nml_int(&exponent))
			return error;
		exp_ten += exponent;
	}
	if (exp_ten < 0) {
		exp_ten = -exp_ten;
		fp1 = 0.1;
	} else
		fp1 = 10.;
	while (exp_ten != 0) {
		if (exp_ten & 1)
			fp2 *= fp1;
		exp_ten >>= 1;
		fp1 *= fp1;
	}
	if (is_negative)
		*arg = -fp2;
	else
		*arg = fp2;
	return 0;
}

evaluate_entity(namelist, addr, length, type, count)
char **addr;
struct namel *namelist;
int *length, *type, *count;
{
	int code;
	struct var *var;

	if (code = skip_white_space())
		return code;
	if (!isalpha(*recptr))
		return 120;
	if ((var = evaluate_name(namelist)) == 0)
		return 121;
	if (code = evaluate_index(var, addr, length, type, count))
		return code;
	if (code = evaluate_substring(addr, length, type, count))
		return code;
	return 0;
}

struct var *evaluate_name(namelist)
struct namel *namelist;
{
	int item;
	int nc;
	char *start;

	start = recptr;
	while (!end_of_rec() &&
			(isalnum(*recptr) || *recptr == '$' || *recptr == '_')) {
		if (islower(*recptr))
			*recptr += 'A' - 'a';
		++recptr;
	}
	nc = recptr - start;
	item = 0;
	while (item < namelist->items) {
		if (strncmp(namelist->list[item].name, start, nc) == 0 &&
				strlen(namelist->list[item].name) == nc)
			return namelist->list[item].var;
		++item;
	}
	return NULL;
}

evaluate_index(var, addr, elsize, type, count)
struct var *var;
char **addr;
int *elsize, *type, *count;
{
	register int code;
	unsigned short elem_size;
	int section_size;
	int idim;
	int offset;
	int subscript;
char *cjcp;

	section_size = 1;
	offset = 0;
	*elsize = var->elsize;
	*type = var->type;
	*addr = var->addr;
	*count = 1;
	if (var->array_flag == 4) {
		if ((code = skip_white_space()))
			return code;
		if (*recptr == '(') {
cjcp = recptr;
			++recptr;
			idim = 0;
			while (idim < var->ndim) {
				if ((code = skip_white_space()))
					return code;
				if ((code = get_nml_int(&subscript)))
					return code;
				offset += section_size *
					(subscript - var->dim[var->ndim + 2 * idim]);
				section_size *= var->dim[idim];
				if (code = skip_white_space())
					return code;
				if (*recptr == ',')
					++recptr;
				++idim;
			}
			if (code = skip_white_space())
				return code;
			if (*recptr != ')')
				return 117;
			++recptr;
		}
		elem_size = var->elsize;
		*addr = offset * elem_size + var->addr;
		*count = var->totsize / elem_size - offset;
	}
	return 0;
}

evaluate_substring(addr, length, type, count)
int *length;
char **addr;
int *type, *count;
{
	int start;
	int end;
char *cjcp;

	if (*type == CHARACTER) {
		if (error = skip_white_space())
			return error;
		if (*recptr == '(') {
cjcp = recptr;
			++recptr;
			if (error = skip_white_space())
				return error;
			if (*recptr == ':')
				start = 1;
			else {
				if (error = get_nml_unsigned(&start))
					return error;
				if (start == 0)
					return 122;
			}
			if (error = skip_white_space())
				return error;
			if (*recptr != ':')
				return 123;
			++recptr;
			if (error = skip_white_space())
				return error;
			if (*recptr == ')')
				end = *length;
			else {
				if (error = get_nml_unsigned(&end))
					return error;
				if (end > *length)
					return 124;
				if (start > end)
					end = start - 1;
			}
			if (*recptr != ')')
				return 117;
			++recptr;
			*addr += start - 1;
			*length = end - start + 1;
			*count = 1;
		}
	}
	return 0;
}

print_namelist(namelist)
struct namel *namelist;
{
	int item;

	errputs("\n $");
	errputs(namelist->name);
	item = 0;
	while (item < namelist->items) {
		errputs("\r\n ");
		errputs(namelist->list[item].name);
		++item;
	}
	errputs("\r\n $END\r");
}

get_nml_unsigned(arg)
int *arg;
{
	*arg = 0;
	if (!isdigit(*recptr))
		return 112;
	while (isdigit(*recptr))
		*arg = *arg * 10 + (*recptr++ - '0');
	return 0;
}

get_nml_int(arg)
int *arg;
{
	int is_negative = 0;

	if (!end_of_rec() && (*recptr == '-' || *recptr == '+')) {
		is_negative = *recptr == '-';
		if (error = next_char())
			return error;
	}
	if (error = get_nml_unsigned(arg))
		return error;
	if (is_negative)
		*arg = -*arg;
	return 0;
}

next_char()
{
	int code;

	++recptr;
	if (end_of_rec())
		while (end_of_rec())
			if (code = next_record())
				return code;
	return 0;
}

skip_blanks()
{
	while (!end_of_rec() && (*recptr == ' ' || *recptr == '\t'))
		++recptr;
}

skip_white_space()
{
	while (end_of_rec() || *recptr == ' ' || *recptr == '\t') {
		if (!end_of_rec())
			++recptr;
		else if (error = next_record())
			return error;
	}
	return 0;
}

output_group(namelist)
struct namel *namelist;
{
	int item;
	char *name;

	write_A(" $", 2, 2);
	write_A(namelist->name, strlen(namelist->name), strlen(namelist->name));
	if (error = next_record())
		return error;
	item = 0;
	while (item < namelist->items) {
		write_A(" ", 1, 1);
		name = namelist->list[item].name;
		write_A(name, strlen(name), strlen(namelist->list[item].name));
		write_A("        ", 8 - strlen(namelist->list[item].name),
			8 - strlen(namelist->list[item].name));
		write_A("=", 1, 1);
		put_nml_descrp(namelist->list[item].var, item == namelist->items - 1);
		if (error = next_record())
			return error;
		++item;
	}
	write_A(" $END", 5, 5);
	return 0;
}

put_nml_descrp(var, last)
struct var *var;
int last;
{
	static int count;
	int curr_item, item_count, save_no_blanks;

	if (var->array_flag != 4)
		put_nml_item(var->addr, (int) var->type, (int) var->elsize, last);
	else {
		count = 0;
		item_count = var->totsize / var->elsize;
		curr_item = 0;
		while (curr_item < item_count) {
			++count;
			if (curr_item == item_count - 1 ||
					bcmp(var->addr + curr_item * var->elsize,
					var->addr + (curr_item + 1) * var->elsize, var->elsize)) {
				save_no_blanks = no_blanks;
				if (count != 1) {
					check_rec(17);
					write_A(" ", 1, 1);
					write_count(count);
					write_A("*", 1, 1);
					no_blanks = 1;
				}
				put_nml_item(curr_item * var->elsize + var->addr,
					(int) var->type, (int) var->elsize,
					last & (curr_item == item_count - 1));
				count = 0;
				no_blanks = save_no_blanks;
			}
			++curr_item;
		}
	}
}

write_count(count)
int count;
{
	char digit;

	if (count >= 10)
		write_count(count / 10);
	digit = count % 10 + '0';
	write_A(&digit, 1, 1);
}

put_nml_item(base, type, size, last)
char *base; /* base address */
int type; /* item type */
int size; /* item size */
int last; /* last item flag */
{
	int ndigits, real_size, save_no_blanks;

	switch (type) {
	case LOGICAL_2: case LOGICAL_4: /* 9c */
		check_rec(2 + !last);
		write_L(base, size, 2);
		break;
	case LOGICAL_1: case INTEGER_1: case INTEGER_2: case INTEGER_4: /* c4 */
		check_rec(((size + 1) * 5) / 2 + !last);
		write_I(base, size, ((size + 1) * 5) / 2, -1);
		break;
	case REAL_4: case REAL_8: case 27: case 28: /* 114 */
		check_rec((size * 9) / 4 + 6 + !last);
		write_G(base, size, (size * 9) / 4 + 6, (size * 9) / 4 - 2, -1);
		break;
	case COMPLEX_8: case COMPLEX_16: case 29: case 30: /* 186 */
		save_no_blanks = no_blanks;
		no_blanks = 1;
		real_size = size / 2;
		ndigits = (real_size * 9) / 4;
		if (recptr > begrec &&
				(recptr - begrec) + (2 * ndigits) + 14 + !last > recsize)
			next_record();
		write_A(" (", 2, 2);
		write_G(base, real_size, ndigits+5, ndigits-2, -1);
		write_A(",", 1, 1);
		check_rec(ndigits + 7 + !last);
		write_G(base + real_size, real_size, ndigits + 5, ndigits - 2, -1);
		write_A(")", 1, 1);
		no_blanks = save_no_blanks;
		break;
	case CHARACTER: /* 282 */
		check_rec(2);
		write_A(" '", 2, 2);
		while (size > 0) {
			if (*base == '\'') {
				check_rec(2);
				write_A("''", 2, 2);
			} else {
				check_rec(1);
				write_A(base, 1, 1);
			}
			++base;
			--size;
		}
		check_rec(1);
		write_A("'", 1, 1);
		break;
	default: /* 2fc */
		_assert(0, "fnml.c", 882);
	}
	if (!last)
		write_A(",", 1, 1);
}

check_rec(bytes)
int bytes;
{
	if (recptr + bytes - begrec > recsize) {
		next_record();
		write_A(" ", 1, 1);
	}
}
