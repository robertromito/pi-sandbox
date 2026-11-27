.PHONY: build rebuild

build:
	docker build -t pi-sandbox .

rebuild:
	docker build -t pi-sandbox . --no-cache
