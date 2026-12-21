# Phase 11: GitOps with Argo CD

## Overview

Implemented GitOps-based Continuous Deployment using Argo CD and Kubernetes (K3s).

Argo CD continuously monitors the GitHub repository and automatically synchronizes Kubernetes resources whenever changes are pushed to Git.

## Architecture

Developer → GitHub Repository → Argo CD → K3s Kubernetes Cluster → Application Deployment

## Technology Stack

- AWS EC2
- Amazon Linux 2023
- K3s Kubernetes
- Argo CD
- Git & GitHub
- Docker Hub
- Kubernetes YAML manifests

## Implementation

### 1. Argo CD Installation

- Installed Argo CD in the `argocd` namespace.
- Configured Argo CD server access through NodePort.
- Verified all Argo CD components and deployments.

### 2. GitHub Repository Integration

Repository: `Rakesh62041/enterprise-devops-project`

Manifest directory: `phase-11-argocd/manifests`

Created the following Kubernetes manifests:

- `namespace.yaml`
- `deployment.yaml`
- `service.yaml`

### 3. Argo CD Application

Application name: `enterprise-gitops-app`

Namespace: `gitops-demo`

Configured:

- Automated synchronization
- Self-healing
- Automatic pruning
- Automatic namespace creation
- Kubernetes health monitoring

### 4. GitOps Deployment

Deployed the application using Argo CD.

Verified:
- Application status: Synced
- Application health: Healthy
- Deployment: 1/1 Available
- Pod: Running
- Application health endpoint: Healthy

### 5. Self-Healing Test

Manually scaled the Kubernetes deployment to zero replicas.

Argo CD detected the configuration drift and automatically restored the desired replica count to one.

This verified that `selfHeal: true` was working.

### 6. Git-Based Update and Rollback

- Updated the deployment replica count from 1 to 2 in Git.
- Pushed the change to GitHub.
- Argo CD automatically synchronized the change.
- Reverted the Git commit.
- Argo CD restored the deployment to one replica.

This verified Git-based deployment updates and rollback.

## Screenshots

### Infrastructure Status
![Infrastructure Status](../screenshots/phase-11-01-argocd-infrastructure-status.png)

### Argo CD Dashboard
![Argo CD Dashboard](../screenshots/phase-11-02-argocd-dashboard.png)

### GitOps Deployment Validation
![GitOps Deployment Validation](../screenshots/phase-11-03-argocd-gitops-deployment.png)

## Verification Commands

```bash
kubectl get pods -n argocd
kubectl get applications -n argocd
kubectl get deployments -n gitops-demo
kubectl get pods -n gitops-demo
kubectl get services -n gitops-demo
```

## Outcome

Successfully implemented GitOps-based Continuous Deployment using Argo CD.

Verified automatic synchronization, self-healing, deployment updates, and rollback through GitHub.

**Phase 11 Status: COMPLETED**










