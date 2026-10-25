#ifndef _SELECT_H
#define _SELECT_H

#ifdef __cplusplus
extern "C" {
#endif

#include <armv8-m/sys/select.h>
#include "time.h"

int select(int nfds, fd_set* readfds, fd_set* writefds, fd_set* exceptfds, struct timeval* timeout);

#ifdef __cplusplus
}
#endif

#endif
