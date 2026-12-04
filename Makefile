.PHONY: help build-tests test test-protocol test-engine test-frontend test-liveapi-mock test-remote-script clean

COMPOSE := docker compose -p mantra-test

help:
	@echo "Portable Mantra test pipeline (all component repos must be sibling directories)"
	@echo "  make test                Build clean test images and run every supported suite"
	@echo "  make test-protocol       Run the MIP tests, typecheck, lint, and build"
	@echo "  make test-engine         Run Engine tests and build"
	@echo "  make test-frontend       Run frontend tests and production build"
	@echo "  make test-liveapi-mock   Run LiveAPI-mock tests"
	@echo "  make test-remote-script  Run Remote Script tests against LiveAPI-mock"
	@echo "  make clean               Remove this Compose project's containers"

build-tests:
	$(COMPOSE) build protocol-test
	$(COMPOSE) build engine-test
	$(COMPOSE) build frontend-test
	$(COMPOSE) build liveapi-mock-test
	$(COMPOSE) build remote-script-test

test: build-tests
	$(COMPOSE) run --rm --no-deps protocol-test
	$(COMPOSE) run --rm --no-deps engine-test
	$(COMPOSE) run --rm --no-deps frontend-test
	$(COMPOSE) run --rm --no-deps liveapi-mock-test
	$(COMPOSE) run --rm --no-deps remote-script-test

test-protocol:
	$(COMPOSE) build protocol-test
	$(COMPOSE) run --rm --no-deps protocol-test

test-engine:
	$(COMPOSE) build engine-test
	$(COMPOSE) run --rm --no-deps engine-test

test-frontend:
	$(COMPOSE) build frontend-test
	$(COMPOSE) run --rm --no-deps frontend-test

test-liveapi-mock:
	$(COMPOSE) build liveapi-mock-test
	$(COMPOSE) run --rm --no-deps liveapi-mock-test

test-remote-script:
	$(COMPOSE) build remote-script-test
	$(COMPOSE) run --rm --no-deps remote-script-test

clean:
	$(COMPOSE) down --remove-orphans
