#ifndef _DIR_H
#define _DIR_H

#ifdef __cplusplus
extern "C" {
#endif

#include <armv8-m/sys/dir.h>
int readdir(int fd, struct dirent* buf, int count);

#ifdef __cplusplus
extern "C" {
#endif

#endif
