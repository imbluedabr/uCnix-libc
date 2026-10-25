#include <sys/time.h>
#include <syscalls.h>
#include "svcall.h"


[[gnu::naked]] int clock_gettime(int clockid, struct timespec* tp)
{
	SVCALL(SYS_CLOCK_GETTIME);
}


