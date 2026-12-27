.PHONY: build test clean

build:
	mkdir -p bin
	blood build -o bin/try

test:
	blood test --engine native

clean:
	rm -rf bin/ dist/
