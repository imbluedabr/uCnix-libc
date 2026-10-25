STACK_SIZE ?= 0x200
INCLUDES = -I$(SYSROOT)/include -isystem $(shell $(TOOLCHAIN)-gcc -print-file-name=include)
CFLAGS = -D__uCnix__ -flto -nostdinc -std=gnu11 $(INCLUDES)
CXXFLAGS = -D__uCnix__ -flto -nostdinc -std=gnu++11 -fno-exceptions -fno-rtti -fno-threadsafe-statics -fno-use-cxa-atexit -fno-unwind-tables -fno-asynchronous-unwind-tables $(INCLUDES)
ASFLAGS = -nostdinc $(INCLUDES)
LDFLAGS = -flto -nostartfiles -nostdlib -Wl,--defsym,__stack_size=$(STACK_SIZE) -T$(SYSROOT)/lib/libc.ld $(SYSROOT)/lib/libc.a $(SYSROOT)/lib/crt0.o

$(info ARCH="$(ARCH)")

ifeq ("$(ARCH)", "armv8-m")
TOOLCHAIN = arm-none-eabi
CFLAGS += -ffreestanding -Wall -mthumb -mcpu=cortex-m33+nodsp -mfloat-abi=soft -fpie
CXXFLAGS += -ffreestanding -Wall -mthumb -mcpu=cortex-m33+nodsp -mfloat-abi=soft -fpie
ASFLAGS += -ffreestanding -Wall -mthumb -mcpu=cortex-m33+nodsp -fpie
LDFLAGS += -pie -mthumb -mcpu=cortex-m33+nodsp
endif

$(info TOOLCHAIN="$(TOOLCHAIN)")

