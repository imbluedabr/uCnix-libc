#ifndef _TIME_H
#define _TIME_H

#ifdef __cplusplus
extern "C" {
#endif

#include <stdint.h>
#include <armv8-m/sys/time.h>

int clock_gettime(int clockid, struct timespec* tp);

#ifdef __cplusplus
}
#endif

#endif
