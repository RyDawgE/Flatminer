# Platform-independent Makefile for Flatminer

# Detect OS
UNAME_S := $(shell uname -s)

# Compiler
CC = gcc

# Project structure
SRC_DIR = src
INC_DIR = include
LIB_DIR = lib
BUILD_DIR = build

# Source files
SRCS = $(wildcard $(SRC_DIR)/*.c)

# Compiler flags
CFLAGS = -I$(INC_DIR) -Wall -Wextra
LDFLAGS = -L$(LIB_DIR)

# Output binary name (platform-specific)
ifeq ($(UNAME_S),Linux)
    TARGET = $(BUILD_DIR)/flatminer
    MKDIR_P = mkdir -p
endif
ifeq ($(UNAME_S),Darwin)
    TARGET = $(BUILD_DIR)/flatminer
    MKDIR_P = mkdir -p
endif
ifeq ($(OS),Windows_NT)
    TARGET = $(BUILD_DIR)/flatminer.exe
    MKDIR_P = mkdir
endif

# Default target
.PHONY: all
all: $(TARGET)

# Create build directory if it doesn't exist
$(BUILD_DIR):
	$(MKDIR_P) $(BUILD_DIR)

# Build the executable
$(TARGET): $(SRCS) | $(BUILD_DIR)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

# Clean build artifacts
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)

# Run the program (pass arguments with ARGS variable)
.PHONY: run
run: $(TARGET)
	$(TARGET) $(ARGS)

# Help target
.PHONY: help
help:
	@echo "Flatminer Build System"
	@echo ""
	@echo "Available targets:"
	@echo "  make          - Build the project (default)"
	@echo "  make all      - Build the project"
	@echo "  make clean    - Remove build artifacts"
	@echo "  make run      - Build and run (use ARGS='...' to pass arguments)"
	@echo "  make help     - Show this help message"
	@echo ""
	@echo "Examples:"
	@echo "  make"
	@echo "  make run ARGS='data/a.bin'"
	@echo "  make run ARGS='data/a.bin -ao'"

