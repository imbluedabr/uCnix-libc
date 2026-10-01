#include <sys/sysctl.h>
#include <syscalls.h>
#include "svcall.h"

[[gnu::naked]] int sysctl(int cmd, void* buffer, ssize_t count) {
	SVCALL(SYS_SYSCTL);
}


