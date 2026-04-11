CC = gcc
CFLAGS = -Wall -O3
LDFLAGS = -lwayland-client -lxkbcommon
TARGET = wtype
SRC = wtype.c
PROTO_SRC = virtual-keyboard-unstable-v1-protocol.c
PROTO_HDR = virtual-keyboard-unstable-v1-client-protocol.h
OBJ = $(SRC:.c=.o) $(PROTO_SRC:.c=.o)

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CC) $(OBJ) -o $(TARGET) $(LDFLAGS)

%.o: %.c $(PROTO_HDR)
	$(CC) $(CFLAGS) -c $< -o $@

$(PROTO_HDR):
	wayland-scanner client-header protocols/virtual-keyboard-unstable-v1.xml $@

$(PROTO_SRC): $(PROTO_HDR)
	wayland-scanner private-code protocols/virtual-keyboard-unstable-v1.xml $@

clean:
	rm -f $(TARGET) $(OBJ) $(PROTO_SRC) $(PROTO_HDR)

fetch-deps:
	mkdir -p protocols
	curl -s -o protocols/virtual-keyboard-unstable-v1.xml https://gitlab.freedesktop.org/wlroots/wlroots/-/raw/master/protocol/virtual-keyboard-unstable-v1.xml

.PHONY: all clean fetch-deps
