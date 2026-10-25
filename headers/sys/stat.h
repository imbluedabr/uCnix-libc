#ifndef _STAT_H
#define _STAT_H

#ifdef __cplusplus
extern "C" {
#endif

#include <armv8-m/sys/stat.h>
#include "types.h"
#include "../limits.h"
#include "time.h"

int stat(const char* pathname, struct stat* statbuf);
int fstat(int fd, struct stat* statbuf);
int mkdir(const char* pathname, mode_t mode);
int mknod(const char* pathname, mode_t mode, dev_t dev);
mode_t umask(mode_t mask);

#ifdef __cplusplus
}
#endif

#endif
