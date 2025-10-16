# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Source files directory
SRC_DIR = src

# Test files directory
TEST_DIR = test

# Build directory
BUILD_DIR = build

# Executable name
TARGET = main

# Test executable name
TEST_TARGET = test_runner

# Source files (adjust these based on your actual source files)
SOURCES = $(wildcard $(SRC_DIR)/*.cpp)

# If no source files in src directory, use root directory files
ifeq ($(SOURCES),)
SOURCES = $(wildcard *.cpp)
endif

# Object files
OBJECTS = $(SOURCES:$(SRC_DIR)/%.cpp=$(BUILD_DIR)/%.o)
# For root source files
ROOT_OBJECTS = $(filter-out $(BUILD_DIR)/%,$(SOURCES:.cpp=.o))

# Test source files
TEST_SOURCES = $(wildcard $(TEST_DIR)/*.cpp)

# Test object files
TEST_OBJECTS = $(TEST_SOURCES:$(TEST_DIR)/%.cpp=$(BUILD_DIR)/%.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(BUILD_DIR) $(TARGET)

$(TARGET): $(OBJECTS) $(ROOT_OBJECTS)
	$(CXX) $(OBJECTS) $(ROOT_OBJECTS) -o $(BUILD_DIR)/$(TARGET)
	@echo "Build complete. Executable: $(BUILD_DIR)/$(TARGET)"

# Compile source files into object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Compile root directory source files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: $(BUILD_DIR) build run-tests

run-tests: $(TEST_TARGET)
	@echo "Running tests..."
	./$(BUILD_DIR)/$(TEST_TARGET)

$(TEST_TARGET): $(OBJECTS) $(ROOT_OBJECTS) $(TEST_OBJECTS)
	@mkdir -p $(BUILD_DIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(ROOT_OBJECTS) $(TEST_OBJECTS) -o $(BUILD_DIR)/$(TEST_TARGET)

$(BUILD_DIR)/%.o: $(TEST_DIR)/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Create build directory
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Clean target
.PHONY: clean
clean:
	rm -rf $(BUILD_DIR)
	rm -f $(ROOT_OBJECTS)
	@echo "Clean complete."

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build  - Compile the project"
	@echo "  test   - Compile and run tests"
	@echo "  clean  - Remove build artifacts"
	@echo "  all    - Build the project (default)"
	@echo "  help   - Show this help message"

.PHONY: all build test clean run-tests help