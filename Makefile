CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic
CPPFLAGS = -Iinclude

TARGET = bin/programa
SRC = $(wildcard src/*.c)
OBJ = $(SRC: src/%.c=build/%.o)

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(OBJ) -o $@

%.o: %.c
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	rm -f build/*.c $(TARGET)

rebuild: clean all

.PHONY: all clean rebuild
