#ifndef _SPAWN_H
#define _SPAWN_H

#ifdef __cplusplus
extern "C" {
#endif

#include "select.h"
#include "types.h"

pid_t spawn(const char* path, fd_set* fds, const char** argv);

#ifdef __cplusplus
}
#endif

#endif

