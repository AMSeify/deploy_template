SHELL := /bin/sh

COMPOSE := docker compose
ENV_FILE := .env
TIMESTAMP := $(shell date +%Y%m%d_%H%M%S)
BACKUP_DIR := backups

.PHONY: help env build start stop restart logs ps shell-backend shell-db migrate makemigration backup restore clean

help:
	@echo "Available targets:"
	@echo "  env            - Create .env from .env.example if missing"
	@echo "  build          - Build all services"
	@echo "  start          - Start all services in detached mode"
	@echo "  stop           - Stop all services"
	@echo "  restart        - Restart all services"
	@echo "  logs           - Follow logs from all services"
	@echo "  ps             - Show running services"
	@echo "  shell-backend  - Open shell in backend container"
	@echo "  shell-db       - Open psql shell in db container"
	@echo "  migrate        - Apply Alembic migrations"
	@echo "  makemigration  - Create a new Alembic migration (usage: make makemigration MSG=\"add table\")"
	@echo "  backup         - Backup PostgreSQL database"
	@echo "  restore        - Restore PostgreSQL database (usage: make restore FILE=backups/file.sql)"
	@echo "  clean          - Stop and remove containers, volumes, and local backup artifacts"

env:
	@if [ ! -f $(ENV_FILE) ]; then cp .env.example $(ENV_FILE); echo "Created $(ENV_FILE) from .env.example"; else echo "$(ENV_FILE) already exists"; fi

build: env
	$(COMPOSE) build

start: env
	$(COMPOSE) up -d

stop:
	$(COMPOSE) down

restart: stop start

logs:
	$(COMPOSE) logs -f --tail=200

ps:
	$(COMPOSE) ps

shell-backend:
	$(COMPOSE) exec backend sh

shell-db:
	$(COMPOSE) exec db psql -U $${POSTGRES_USER:-app_user} -d $${POSTGRES_DB:-app_db}

migrate:
	$(COMPOSE) exec backend alembic upgrade head

makemigration:
	@if [ -z "$(MSG)" ]; then echo "Provide MSG, e.g. make makemigration MSG='create users table'"; exit 1; fi
	$(COMPOSE) exec backend alembic revision --autogenerate -m "$(MSG)"

backup:
	@mkdir -p $(BACKUP_DIR)
	$(COMPOSE) exec -T db pg_dump -U $${POSTGRES_USER:-app_user} -d $${POSTGRES_DB:-app_db} > $(BACKUP_DIR)/db_$(TIMESTAMP).sql
	@echo "Backup saved to $(BACKUP_DIR)/db_$(TIMESTAMP).sql"

restore:
	@if [ -z "$(FILE)" ]; then echo "Provide FILE, e.g. make restore FILE=backups/db_20260101_010101.sql"; exit 1; fi
	@if [ ! -f "$(FILE)" ]; then echo "File not found: $(FILE)"; exit 1; fi
	cat $(FILE) | $(COMPOSE) exec -T db psql -U $${POSTGRES_USER:-app_user} -d $${POSTGRES_DB:-app_db}

clean:
	$(COMPOSE) down -v --remove-orphans
	rm -rf $(BACKUP_DIR)
