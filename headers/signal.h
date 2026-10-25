#ifndef _SIGNAL_H
#define _SIGNAL_H

#ifdef __cplusplus
extern "C" {
#endif

#include "sys/types.h"
#include <armv8-m/signal.h>

int kill(pid_t pid, int sig);
int sigprocmask(int how, const sigset_t* set, sigset_t* oldset);

#ifdef __cplusplus
}
#endif

#endif
