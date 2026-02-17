## Django CRUD (Docker)

A simple Django + Postgres setup for learning and experimentation.

### Prerequisites

- Docker and Docker Compose

### Quick start

1. Build and start containers:

```bash
make up
```

2. Open the app:

```text
http://localhost:8000/
```

The app runs migrations automatically on container start. If you change models,
use the commands below to generate and apply migrations.

### Common commands

```bash
make migrate
make makemigrations
make createsuperuser
make shell
make test
make logs
make down
```

### API test (curl)

```bash
curl http://localhost:8000/api/tasks/
```

Example create request (adjust fields to match your model):

```bash
curl -X POST http://localhost:8000/api/tasks/ \
	-H "Content-Type: application/json" \
	-d '{"title": "Learn Django", "completed": false}'
```
