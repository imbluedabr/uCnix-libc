#ifndef _SVCALL_H
#define _SVCALL_H

#define SVCALL(n) __asm volatile( \
    "svc %[imm]\n" \
    "bx lr\n" \
    : : [imm] "I" (n) \
)


#endif
