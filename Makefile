MLTON := mlton

all: run

run: hello
	./hello

hello: hello.sml 
	$(MLTON) $<
