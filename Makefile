.RECIPEPREFIX := >

TARGET = PS4Explorer
BUILD = build
SOURCE = src/main.cpp

all:
>mkdir -p $(BUILD)
>$(OO_PS4_TOOLCHAIN)/bin/prospero-clang++ $(SOURCE) -o $(BUILD)/$(TARGET).elf
