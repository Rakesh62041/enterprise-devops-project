# Phase 03 — Application Containerization

Python Flask application served by Gunicorn.

- Standard and multi-stage Docker builds.
- Docker networking and Docker Compose.
- Health check endpoint: /health.
- Compose host port: 5001.
- Jenkins EC2 Docker-host deployment: 5002.
- Runtime dependencies: app/requirements.txt.
- Test dependencies: requirements-dev.txt.
- Unit tests: tests/test_app.py, executed with pytest in Jenkins.
- Recorded image sizes: single-stage approximately 134 MB; multi-stage approximately 126 MB.
