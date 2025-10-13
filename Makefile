# This is a simple Makefile to compile and clean a C project.
# It assumes a single source file named main.c and an output executable named my_program.

CC=gcc
CFLAGS=-Wall -g
TARGET=my_program
SOURCES=main.c

# The 'all' target is the default target that will be executed if 'make' is run without arguments.
all: $(TARGET)

# Rule to build the target executable from its source files.
$(TARGET): $(SOURCES)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCES)

# The 'clean' target removes the compiled executable.
clean:
	rm -f $(TARGET)

# The 'help' target prints available targets.
help:
	@echo "Available targets:"
	@echo "  all   - Compiles the program (default)"
	@echo "  clean - Removes the compiled executable"
	@echo "  help  - Shows this help message"

.PHONY: all clean help