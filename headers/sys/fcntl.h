#ifndef _FCNTL_H
#define _FCNTL_H

#ifdef __cplusplus
extern "C" {
#endif

#include <armv8-m/sys/fcntl.h>
int open(const char* pathname, int flags);
int openat(int dirfd, const char* pathname, int flags);
int fcntl(int fd, int op, void* arg);

#ifdef __cplusplus
}
#endif

#endif
