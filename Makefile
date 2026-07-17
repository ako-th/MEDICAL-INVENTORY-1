.PHONY: help build up down logs test lint clean

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

build: ## Build Docker images
	docker-compose build

up: ## Start all services
	docker-compose up -d

down: ## Stop all services
	docker-compose down

logs: ## Show logs
	docker-compose logs -f

test: ## Run tests
	docker-compose exec api python -m pytest tests/ -v

test-local: ## Run tests locally (requires local Python setup)
	python -m pytest tests/ -v

lint: ## Run linting
	docker-compose exec api python -m flake8 . --max-line-length=120 --ignore=E203,W503

clean: ## Clean up containers and volumes
	docker-compose down -v
	docker system prune -f

init: ## Initialize project (first time setup)
	cp .env.example .env
	make build
	make up
	@echo "Waiting for services to be ready..."
	sleep 10
	@echo "System is ready! Visit http://localhost:8000/docs for API documentation"

demo: ## Run demo import and forecast
	@echo "Importing example data..."
	curl -X POST "http://localhost:8000/admin/import-csv" \
		-H "X-ADMIN-TOKEN: changeme" \
		-F "file=@./data/example_usage.csv"
	@echo "\nTraining models..."
	curl -X POST "http://localhost:8000/admin/train" \
		-H "X-ADMIN-TOKEN: changeme"
	@echo "\nWaiting for training to complete..."
	sleep 5
	@echo "\nGetting forecast for drug 1..."
	curl "http://localhost:8000/forecast/1?days=7"

check-health: ## Check service health
	curl -f http://localhost:8000/health || exit 1

backup-db: ## Backup database
	docker-compose exec db pg_dump -U postgres medical_inventory > backup_$(shell date +%Y%m%d_%H%M%S).sql

restore-db: ## Restore database (usage: make restore-db FILE=backup.sql)
	docker-compose exec -T db psql -U postgres medical_inventory < $(FILE)