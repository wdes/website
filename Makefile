IMAGE="ghcr.io/gohugoio/hugo:v0.170.1"

CONTAINER_NAME="wdes.fr"
PROJECT_NAME="wdes.fr"
PORT ?= 8111

version:
	docker run --name ${CONTAINER_NAME} --rm -it ${IMAGE} --version

init:
	docker run --name ${CONTAINER_NAME} --rm -it -v $(PWD):/app --workdir /app ${IMAGE} new site ${PROJECT_NAME}

build:
	docker run --name ${CONTAINER_NAME} --rm -v $(PWD):/app --workdir /app/${PROJECT_NAME} ${IMAGE} build

serve:
	docker run --name ${CONTAINER_NAME} --rm -v $(PWD):/app -p $(PORT):$(PORT) --workdir /app/${PROJECT_NAME} ${IMAGE} serve --bind 0.0.0.0 --port $(PORT) --baseURL localhost

fix-perms:
	find ./ -type d -exec chmod 0777 {} \;
	find ./ -type f -exec chmod 0666 {} \;

date:
	date +'%Y-%m-%dT%H:%M:%SZ' --utc
