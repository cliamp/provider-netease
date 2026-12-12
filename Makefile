.PHONY: build test check install

build:
	cliamp plugins build .

test:
	go test ./...

check: test build
	cliamp plugins check netease.wasm
	cliamp plugins test netease.wasm

install: check
	cliamp plugins install ./netease.wasm
