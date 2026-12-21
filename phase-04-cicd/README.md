# Phase 04 — CI Pipeline with Jenkins

The Jenkins pipeline checks out the repository, runs Python unit tests with pip/pytest, scans the filesystem and image with Trivy, checks Dockerfiles with Checkov, runs SonarQube analysis and Quality Gate, builds a Docker image, pushes it to Docker Hub and AWS ECR, and deploys it to the EC2 Docker host on port 5002.

**Scope:** This Jenkins deployment is separate from the Phase 10 K3s workload. It does not apply Kubernetes manifests or deploy enterprise-app to K3s.

Health check: curl -f http://localhost:5002/health
