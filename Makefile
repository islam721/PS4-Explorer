.RECIPEPREFIX := >

TARGET = PS4Explorer
BUILD = build
SOURCE = src/main.cpp
OBJECT = $(BUILD)/main.o
TOOLCHAIN = $(OO_PS4_TOOLCHAIN)

CXX = clang++
LD = ld.lld

CXXFLAGS = --target=x86_64-pc-freebsd12-elf -fPIC -funwind-tables -c -isysroot $(TOOLCHAIN) -isystem $(TOOLCHAIN)/include -isystem $(TOOLCHAIN)/include/c++/v1

LDFLAGS = -m elf_x86_64 -pie --script $(TOOLCHAIN)/link.x --eh-frame-hdr -L$(TOOLCHAIN)/lib -lc -lkernel -lc++ $(TOOLCHAIN)/lib/crt1.o

all: $(BUILD)/$(TARGET).elf

$(BUILD):
>mkdir -p $(BUILD)

$(OBJECT): $(SOURCE) | $(BUILD)
>$(CXX) $(CXXFLAGS) -o $@ $<

$(BUILD)/$(TARGET).elf: $(OBJECT)
>$(LD) $< -o $@ $(LDFLAGS)
