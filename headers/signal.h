#pragma once
#include "sys/types.h"
#include <armv8-m/signal.h>

int kill(pid_t pid, int sig);
int sigprocmask(int how, const sigset_t* set, sigset_t* oldset);

