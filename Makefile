ODIN ?= odin
SRC ?= .
OUT ?= build/app
FLAGS ?= -debug

.PHONY: all build run clean

all: run

build:
	@mkdir -p $(dir $(OUT))
	$(ODIN) build $(SRC) -out:$(OUT) $(FLAGS)

run: build
	./$(OUT)

clean:
	rm -rf $(dir $(OUT))
