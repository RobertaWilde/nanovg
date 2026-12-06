CC ?= cc
CFLAGS ?= -O2 -std=c99 -Wall -Wextra -Wno-unused-function -Isrc
LDLIBS ?= -lm

TEST_BIN := build/fill_rule_test

.PHONY: all test clean

all: test

$(TEST_BIN): test/fill_rule_test.c src/nanovg.c src/nanovg.h
	@mkdir -p build
	$(CC) $(CFLAGS) -DNVG_NO_STB test/fill_rule_test.c src/nanovg.c $(LDLIBS) -o $@

test: $(TEST_BIN)
	./$(TEST_BIN)

clean:
	rm -f $(TEST_BIN)
