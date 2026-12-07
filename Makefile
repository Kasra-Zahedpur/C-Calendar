CC      ?= gcc
CFLAGS  ?= -std=c11 -Wall -Wextra -O2
TARGET  := ccal
SRC     := src/calendar.c
PREFIX  ?= /usr/local

.PHONY: all debug test install uninstall clean

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) $< -o $@

# Build with AddressSanitizer + UBSan for catching memory bugs
debug: CFLAGS = -std=c11 -Wall -Wextra -g -fsanitize=address,undefined
debug: clean $(TARGET)

test: $(TARGET)
	./$(TARGET) 2 2024 | grep -q '^25 26 27 28 29'
	./$(TARGET) 10 2026 | grep -q '^             1  2  3'
	./$(TARGET) 2026 | grep -c 'Su Mo Tu We Th Fr Sa' | grep -qx 12
	! ./$(TARGET) 13 2026 2>/dev/null
	@echo "All tests passed."

install: $(TARGET)
	install -Dm755 $(TARGET) $(DESTDIR)$(PREFIX)/bin/$(TARGET)

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/$(TARGET)

clean:
	rm -f $(TARGET) $(TARGET).exe
