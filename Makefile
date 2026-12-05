.DEFAULT_GOAL := help

.PHONY: help install build watch clean format example

help:
	@printf "Available targets:\n"
	@printf "  make install  Install dependencies\n"
	@printf "  make build    Compile the ReScript library\n"
	@printf "  make watch    Compile in watch mode\n"
	@printf "  make clean    Remove ReScript build artifacts\n"
	@printf "  make format   Format ReScript source files\n"
	@printf "  make example  Build and serve the showcase with Bun watch mode\n"

install:
	npm install

build:
	npm run res:build

watch:
	npm run res:dev

clean:
	npm run res:clean
	find example -name '*.dist.mjs' -delete
	find example -type d -name dist -exec rm -rf {} +
	rm -rf dist

format:
	npm run res:format

example:
	npm run example:build
	bun --watch example/server.mjs
