.PHONY: setup dev build lint format check

setup:
	@echo "Setting up project dependencies..."
	cd frontend && npm install
	cd backend && uv sync
	cd agent && uv pip install -e .

dev:
	@echo "Starting development environment..."
	docker-compose up --build

build:
	@echo "Building docker images..."
	docker-compose build

lint:
	@echo "Linting frontend..."
	cd frontend && npm run lint
	@echo "Linting backend..."
	cd backend && uv run ruff check .
	@echo "Linting agent..."
	cd agent && uv run ruff check .

format:
	@echo "Formatting frontend..."
	cd frontend && npm run format
	@echo "Formatting backend..."
	cd backend && uv run ruff format .
	@echo "Formatting agent..."
	cd agent && uv run ruff format .

check: lint
	@echo "Running type checks..."
	cd backend && uv run mypy .
	cd agent && uv run mypy .
