# This target is to ensure accidental execution of Makefile as a bash script 
# will not execute commands like rm in unexpected directories and exit gracefully.
.prevent_execution:
	exit 0

CC = gcc

# CFLAGS = -Wall -Wextra -I./includes
CFLAGS = -I./includes

# `make DEBUG=1` will enable debugging
ifeq ($(DEBUG), 1)
	CFLAGS += -g
endif

# remove @ for suppressing command output 
# or just use `make -n` to see commands without execution
SUPRESS = @

# If you have a main.c file, this will generate an object file called main
# If you have another name for your main.c file, enter that in place of $(TARGET)
# Make sure the name of the file you enter here matches exactly with the file saved
# in your project directory.
TARGET = main

# source and object files
SRCS = $(TARGET).c $(wildcard src/*.c)
OBJS = $(SRCS:.c=.o)

.PHONY: all clean rebuild

all: $(TARGET)

# linking
$(TARGET): $(OBJS)
	$(SUPRESS) $(CC) -o $@ $^

# compiling
%.o: %.c
	$(SUPRESS) $(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(OBJS) $(TARGET)

rebuild: clean all
