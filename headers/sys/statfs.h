#ifndef _STATFS_H
#define _STATFS_H

#ifdef __cplusplus
extern "C" {
#endif

#include "types.h"
#include <armv8-m/sys/statfs.h>

int statfs(const char* path, struct statfs* buf);
int fstatfs(int fd, struct statfs* buf);

#ifdef __cplusplus
}
#endif

#endif
