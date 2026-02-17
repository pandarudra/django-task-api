COMPOSE ?= docker compose
SERVICE ?= web

.PHONY: help up down build restart logs ps migrate makemigrations shell createsuperuser test

help:
	@echo "Targets:"
	@echo "  make up               Build and start containers"
	@echo "  make down             Stop and remove containers"
	@echo "  make build            Build images"
	@echo "  make restart          Restart containers"
	@echo "  make logs             Follow container logs"
	@echo "  make ps               List running containers"
	@echo "  make migrate          Run Django migrations"
	@echo "  make makemigrations   Create new migrations"
	@echo "  make shell            Open Django shell"
	@echo "  make createsuperuser  Create Django admin user"
	@echo "  make test             Run Django tests"

up:
	$(COMPOSE) up --build

down:
	$(COMPOSE) down

build:
	$(COMPOSE) build

restart:
	$(COMPOSE) restart

logs:
	$(COMPOSE) logs -f

ps:
	$(COMPOSE) ps

migrate:
	$(COMPOSE) exec $(SERVICE) python manage.py migrate

makemigrations:
	$(COMPOSE) exec $(SERVICE) python manage.py makemigrations

shell:
	$(COMPOSE) exec $(SERVICE) python manage.py shell

createsuperuser:
	$(COMPOSE) exec $(SERVICE) python manage.py createsuperuser

test:
	$(COMPOSE) exec $(SERVICE) python manage.py test
