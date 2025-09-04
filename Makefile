MLTON       := mlton
MLTON_FLAGS :=

all: run

run: hello
	./hello

hello: hello.mlb 
	$(MLTON) $<
