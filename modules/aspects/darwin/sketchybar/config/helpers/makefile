# Every helper is one source file, compiled to bin/.
VPATH = event_providers/cpu_load event_providers/network_load event_providers/ram_load menus notch

all: $(addprefix bin/,cpu_load network_load ram_load menus notch)

bin/menus: LDFLAGS = -F/System/Library/PrivateFrameworks/ -framework Carbon -framework SkyLight
bin/notch: LDFLAGS = -framework AppKit

bin/%: %.c | bin
	clang -std=c99 -O3 $< $(LDFLAGS) -o $@

bin/%: %.m | bin
	clang -O2 -fobjc-arc $< $(LDFLAGS) -o $@

bin:
	mkdir bin
