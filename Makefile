# SDR Trim — Makefile
# Cross-compile for Windows 64-bit using MinGW-w64

CC      = x86_64-w64-mingw32-gcc
TARGET  = sdrtrim.exe
SRC     = sdrtrim.c
LIBS    = -lcomctl32 -lcomdlg32 -lshlwapi -luuid -lole32 -luxtheme -lwinmm -lmsimg32
WINDRES = x86_64-w64-mingw32-windres
RES     = sdrtrim_res.o
CFLAGS  = -O2 -mwindows -municode -Wall -Wextra -Wno-unused-parameter

.PHONY: all clean

all: $(TARGET)

$(RES): sdrtrim.rc sdrtrim.ico
	$(WINDRES) sdrtrim.rc -O coff -o $@

$(TARGET): $(SRC) $(RES)
	$(CC) $(CFLAGS) -o $@ $(SRC) $(RES) $(LIBS)

clean:
	rm -f $(TARGET) $(RES)
