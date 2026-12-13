#include <stdio.h>
#include <time.h>

void date_(datea)
char *datea;
{
	time_t now, time();
	struct tm *tm;

	now = time(0);
	tm = localtime(&now);
	tm->tm_mon++;
	datea[0] = '0' + tm->tm_mon / 10;
	datea[1] = '0' + tm->tm_mon % 10;
	datea[2] = '/';
	datea[3] = '0' + tm->tm_mday / 10;
	datea[4] = '0' + tm->tm_mday % 10;
	datea[5] = '/';
	datea[6] = '0' + (tm->tm_year / 10) % 10;
	datea[7] = '0' + tm->tm_year % 10;
} /* date_ */

void time_(timea)
char *timea;
{
	time_t now, time();
	struct tm *tm;

	now = time(0);
	tm = localtime(&now);
	timea[0] = '0' + tm->tm_hour / 10;
	timea[1] = '0' + tm->tm_hour % 10;
	timea[2] = ':';
	timea[3] = '0' + tm->tm_min / 10;
	timea[4] = '0' + tm->tm_min % 10;
	timea[5] = ':';
	timea[6] = '0' + tm->tm_sec / 10;
	timea[7] = '0' + tm->tm_sec % 10;
} /* time_ */
