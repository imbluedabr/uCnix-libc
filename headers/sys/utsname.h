#ifndef _UTSNAME_H
#define _UTSNAME_H

#ifdef __cplusplus
extern "C" {
#endif

#include "../limits.h"
#include <armv8-m/sys/utsname.h>

int uname(struct utsname* buff);

#ifdef __cplusplus
}
#endif

#endif
