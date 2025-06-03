# Project defaults
PROJECT_NAME=klaro-custom
SERVICE_NAME=klaro
BUILD_DIR=public

.DEFAULT_GOAL := help

## Show help
help:
	@echo ""
	@echo "$(PROJECT_NAME) – docker-compose Make commands:"
	@echo ""
	@echo "make up            – Start container (npm run dev)"
	@echo "make down          – Stop containers"
	@echo "make build         – Build project (npm run build in container)"
	@echo "make install       – npm install in the container"
	@echo "make shell         – Interactive shell in the container"
	@echo "make clean         – Delete build directory"
	@echo "make rebuild       – Rebuild Docker image"
	@echo ""

## Start container (vite dev)
up:
	docker compose up

## Stop containers
down:
	docker compose down

## Build Klaro (vite build)
build:
	docker compose run --rm $(SERVICE_NAME) npm run build

## npm install in the container
install:
	docker compose run --rm $(SERVICE_NAME) npm install

## Interactive shell in the container
shell:
	docker compose run --rm $(SERVICE_NAME) sh

## Rebuild Docker image
rebuild:
	docker compose build --no-cache

## Delete build directory
clean:
	rm -rf $(BUILD_DIR)