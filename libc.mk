
INCLUDES = -I$(SYSROOT)/usr/include -isystem $(shell $(TOOLCHAIN)-gcc -print-file-name=include)
CFLAGS = -flto -nostdinc -nostartfiles -nostdlib -std=gnu11 $(INCLUDES)
LDFLAGS = -flto -nostartfiles -nostdlib -T$(SYSROOT)/usr/lib/libc.ld $(SYSROOT)/usr/lib/libc.a

$(info ARCH="$(ARCH)")

ifeq ("$(ARCH)", "armv8-m")
TOOLCHAIN = arm-none-eabi
CFLAGS += -ffreestanding -Wall -mthumb -mcpu=cortex-m33+nodsp -mfloat-abi=soft -fpie
LDFLAGS += -pie -mthumb -mcpu=cortex-m33+nodsp
endif

$(info TOOLCHAIN="$(TOOLCHAIN)")

