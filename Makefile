.PHONY: help install run migrate makemigrations shell test lint format superuser

help:
	@echo "Comandi disponibili:"
	@echo "  make install        Installa dipendenze development"
	@echo "  make run            Avvia server di sviluppo"
	@echo "  make migrate        Applica migrazioni"
	@echo "  make makemigrations Crea nuove migrazioni"
	@echo "  make shell          Apre Django shell"
	@echo "  make test           Esegui test con coverage"
	@echo "  make lint           Controlla codice con ruff"
	@echo "  make format         Formatta codice con black"
	@echo "  make superuser      Crea superutente admin"

install:
	pip install -r requirements/development.txt

run:
	DJANGO_SETTINGS_MODULE=config.settings.development python manage.py runserver

migrate:
	python manage.py migrate

makemigrations:
	python manage.py makemigrations

shell:
	python manage.py shell

superuser:
	python manage.py createsuperuser

test:
	coverage run -m pytest && coverage report -m

lint:
	ruff check .

format:
	black .
