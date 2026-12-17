# Phase 3 – CI/CD Automation with Jenkins

## Objective
Implemented an automated CI/CD pipeline using Jenkins,
GitHub, Docker and Docker Hub.

## Architecture
Developer → GitHub → Jenkins → Docker Build → Docker Hub
→ EC2 Deployment → Health Check

## Tools
- Jenkins LTS
- Java 21
- Git and GitHub
- Docker
- Docker Hub
- Amazon Linux 2023
- Bash

## Pipeline Stages
1. Checkout source code from GitHub.
2. Build Docker image.
3. Push versioned image to Docker Hub.
4. Deploy application on EC2.
5. Verify application health using curl.

## Deployment
Container: enterprise-cicd-app
Image: rakeshsharma620/enterprise-devops-app
Port: 5002:5000

## Health Check
curl http://localhost:5002/health

Expected response:
{"status":"healthy"}

## Security
Docker Hub credentials are stored in Jenkins Credentials.
Secrets are not hardcoded in the Jenkinsfile.
