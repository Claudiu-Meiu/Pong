CC = gcc

CFLAGS = -Wall -Wextra -I./src -I./third-party/raylib/include

TARGET_DIR = bin/Pong
TARGET = $(TARGET_DIR)/pong

RESOURCES_SRC = resources
RESOURCES_DST = $(TARGET_DIR)/resources

SRC := $(shell find src -type f -name '*.c')

ifeq ($(OS),Windows_NT)

    TARGET = $(TARGET_DIR)/pong.exe
    LDFLAGS = ./third-party/raylib/windows/libraylibdll.a -lgdi32 -lwinmm
    RAYLIB_RUNTIME = third-party/raylib/windows/raylib.dll

else

    LDFLAGS = -L./third-party/raylib/linux -lraylib -lm -Wl,-rpath,'$$ORIGIN/lib'
    RAYLIB_RUNTIME = third-party/raylib/linux/libraylib.so.600
    RAYLIB_RUNTIME_REAL = third-party/raylib/linux/libraylib.so.6.0.0

endif

.PHONY: all clean resources libraries

all: $(TARGET) resources libraries

$(TARGET): $(SRC)
	@mkdir -p $(TARGET_DIR)
	$(CC) $(CFLAGS) -o $@ $(SRC) $(LDFLAGS)

resources:
	@mkdir -p $(RESOURCES_DST)
	@cp -r $(RESOURCES_SRC)/. $(RESOURCES_DST)/

libraries:
ifeq ($(OS),Windows_NT)
	@cp $(RAYLIB_RUNTIME) $(TARGET_DIR)/
else
	@mkdir -p $(TARGET_DIR)/lib
	@cp -L $(RAYLIB_RUNTIME) $(TARGET_DIR)/lib/libraylib.so.600
	@cp $(RAYLIB_RUNTIME_REAL) $(TARGET_DIR)/lib/
endif

clean:
	rm -rf bin
