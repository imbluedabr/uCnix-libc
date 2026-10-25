#include <sys/fcntl.h>
#include <syscalls.h>
#include "svcall.h"

[[gnu::naked]] int ioctl(int fd, int op, void* arg) {
    SVCALL(SYS_IOCTL);
}
