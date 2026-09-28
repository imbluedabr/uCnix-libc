STACK_SIZE ?= 0x200
INCLUDES = -I$(SYSROOT)/include -isystem $(shell $(TOOLCHAIN)-gcc -print-file-name=include)
CFLAGS = -flto -nostdinc -nostartfiles -nostdlib -std=gnu11 $(INCLUDES)
ASFLAGS = -nostdinc -nostartfiles -nostdlib $(INCLUDES)
LDFLAGS = -flto -nostartfiles -nostdlib -Wl,--defsym,__stack_size=$(STACK_SIZE) -T$(SYSROOT)/lib/libc.ld $(SYSROOT)/lib/libc.a $(SYSROOT)/lib/crt0.o

$(info ARCH="$(ARCH)")

ifeq ("$(ARCH)", "armv8-m")
TOOLCHAIN = arm-none-eabi
CFLAGS += -ffreestanding -Wall -mthumb -mcpu=cortex-m33+nodsp -mfloat-abi=soft -fpie
ASFLAGS += -ffreestanding -Wall -mthumb -mcpu=cortex-m33+nodsp -fpie
LDFLAGS += -pie -mthumb -mcpu=cortex-m33+nodsp
endif

$(info TOOLCHAIN="$(TOOLCHAIN)")

