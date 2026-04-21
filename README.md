# Django API Starter

![Python](https://img.shields.io/badge/Python-3.12-3776AB?style=flat&logo=python&logoColor=white)
![Django](https://img.shields.io/badge/Django-5.0-092E20?style=flat&logo=django&logoColor=white)
![DRF](https://img.shields.io/badge/DRF-3.15-red?style=flat)
![JWT](https://img.shields.io/badge/Auth-JWT-orange?style=flat)
![Docker](https://img.shields.io/badge/Docker-ready-2496ED?style=flat&logo=docker&logoColor=white)
![CI](https://img.shields.io/badge/CI-GitHub_Actions-2088FF?style=flat&logo=github-actions&logoColor=white)

Production-ready Django REST API boilerplate. Custom User model con login via email, JWT auth, OpenAPI 3.0 con Swagger UI, multi-environment settings, Docker e CI/CD GitHub Actions — pronto per essere clonato e personalizzato.

## Features

- ✅ **Custom User Model** — login tramite email (non username), estendibile
- ✅ **JWT Authentication** — access token 1h, refresh token 7gg, rotazione automatica
- ✅ **OpenAPI 3.0 + Swagger UI** — documentazione interattiva su `/api/docs/`
- ✅ **Multi-environment settings** — base / development / production separati
- ✅ **Docker & Docker Compose** — PostgreSQL + backend in un comando
- ✅ **GitHub Actions CI** — test e lint automatici su ogni push
- ✅ **Makefile** — comandi pronti: `make run`, `make test`, `make lint`
- ✅ **Black + Ruff** — code quality configurati

## Quick Start

### Con Docker

```bash
git clone https://github.com/emanuele-garofolo/django-api-starter
cd django-api-starter
cp .env.example .env
docker-compose up --build
docker-compose exec web python manage.py migrate
docker-compose exec web python manage.py createsuperuser
```

### Manuale

```bash
pip install -r requirements/development.txt
cp .env.example .env
make migrate
make superuser
make run
```

## API Endpoints

| Metodo | Endpoint | Descrizione | Auth |
|--------|----------|-------------|------|
| POST | `/api/auth/token/` | Login — ottieni JWT | No |
| POST | `/api/auth/token/refresh/` | Rinnova access token | No |
| POST | `/api/auth/token/verify/` | Verifica token | No |
| POST | `/api/users/register/` | Registra nuovo utente | No |
| GET/PUT | `/api/users/me/` | Profilo utente corrente | JWT |
| PUT | `/api/users/change-password/` | Cambia password | JWT |
| GET | `/api/docs/` | Swagger UI | No |
| GET | `/api/redoc/` | ReDoc | No |

## Come Aggiungere una Nuova App

```bash
# 1. Crea l'app nella directory apps/
python manage.py startapp myapp apps/myapp

# 2. Aggiungi 'apps.myapp' a LOCAL_APPS in config/settings/base.py

# 3. Crea modelli, serializers, views, urls

# 4. Includi le URL in config/urls.py
path('api/myapp/', include('apps.myapp.urls')),

# 5. Migrazioni
make makemigrations
make migrate
```

## Struttura

```
django-api-starter/
├── config/
│   ├── settings/
│   │   ├── base.py         # Settings condivisi
│   │   ├── development.py  # Dev overrides
│   │   └── production.py   # Prod overrides
│   ├── urls.py
│   └── wsgi.py
├── apps/
│   └── users/              # Custom User model
├── requirements/
│   ├── base.txt
│   ├── development.txt
│   └── production.txt
├── .github/workflows/ci.yml
├── Dockerfile
├── docker-compose.yml
└── Makefile
```

## Stack

Django 5.0 · DRF 3.15 · SimpleJWT · drf-spectacular · PostgreSQL 16 · Docker · GitHub Actions

---

Sviluppato da [Emanuele Garofolo](mailto:garofoloemanuele70@gmail.com) — clona, personalizza, shippa.
