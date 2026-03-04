.PHONY: up down logs build migrate health

up:
	docker-compose up --build

down:
	docker-compose down

logs:
	docker-compose logs -f

build:
	docker-compose build

migrate:
	docker-compose exec backend alembic upgrade head

health:
	curl -s http://localhost:8000/ping