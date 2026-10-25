#ifndef _SYSCTL_H
#define _SYSCTL_H

#ifdef __cplusplus
extern "C" {
#endif

#include "types.h"
#include <armv8-m/sys/sysctl.h>

int sysctl(int cmd, void* buffer, ssize_t count);

#ifdef __cplusplus
}
#endif

#endif

