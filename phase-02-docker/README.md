# Phase 2 - Docker & Containerization

## Application
Flask application served using Gunicorn.

## Implementation
- Docker image build and container deployment
- Docker networking and container communication
- Persistent named volumes
- Docker Compose
- Multi-stage Docker builds
- Docker Hub image publishing
- Container logs and resource monitoring

## Endpoints
- / : Application information
- /health : Health check

## Ports
- Host: 5001
- Container: 5000

## Image Optimization
- Single-stage: 134 MB
- Multi-stage: 126 MB

## Docker Hub
rakeshsharma620/enterprise-devops-app:v1

## Commands
docker compose up -d --build
docker compose ps
docker compose logs
docker compose down
