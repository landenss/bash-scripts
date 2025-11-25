CC = gcc
CFLAGS = -Wall
OBJS = main.o math_utils.o
TARGET = may_app

.PHONY: all clean

all: $(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $(TARGET)

main.o: main.c
	$(CC) $(CFLAGS) -c main.c

math_utils.o: math_utils.c
	$(CC) $(CFLAGS) -c math_utils.c
