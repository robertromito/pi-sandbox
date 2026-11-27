.PHONY: build config rebuild

build:
	docker build -t pi-sandbox -f Dockerfile.sandbox .
	docker build -t pi-config -f Dockerfile.config .

rebuild:
	docker build -t pi-sandbox -f Dockerfile.sandbox . --no-cache
	docker build -t pi-config -f Dockerfile.config . --no-cache
