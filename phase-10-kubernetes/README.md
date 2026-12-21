# Phase 10 - Kubernetes Deployment using K3s

## Objective
Deploy and manage the Enterprise DevOps Flask application using
K3s Kubernetes with health checks, persistent storage, autoscaling,
and deployment rollback.

## Environment
- Kubernetes: K3s
- Container Runtime: containerd
- Cluster: Single-node EC2
- Namespace: enterprise-devops
- Application Image: rakesh62041/enterprise-devops-app:10

## Kubernetes Components

### 1. Namespace
Created an isolated namespace:
enterprise-devops

### 2. ConfigMap and Secret
- ConfigMap: enterprise-app-config
- Secret: enterprise-app-secret
- Application configuration is managed separately from deployment YAML.
- Secret contains demonstration data only, not production credentials.

### 3. Deployment
Deployment: enterprise-app

- Replicas: 2
- Container Port: 5000
- CPU Request: 100m
- CPU Limit: 500m
- Memory Request: 128Mi
- Memory Limit: 256Mi
- Readiness Probe: /health
- Liveness Probe: /health

### 4. Service
Service: enterprise-app-service

- Type: NodePort
- Container Port: 5000
- NodePort: 30080

Health verification:
curl http://localhost:30080/health

### 5. Persistent Storage
- PVC: enterprise-app-pvc
- Storage Class: local-path
- Requested Storage: 1Gi
- Access Mode: ReadWriteOnce

Persistence was verified by writing test data through a temporary
pod, deleting and recreating that pod, and reading the same data again.

### 6. Horizontal Pod Autoscaler
HPA: enterprise-app-hpa

- Minimum Replicas: 2
- Maximum Replicas: 3
- CPU Target: 50%

Metrics Server API was available and CPU metrics were successfully
reported for application pods.

HPA reported:
- ScalingActive: True
- ValidMetricFound
- Current CPU utilization: 1%
- Target CPU utilization: 50%

No load-generation test was performed.

### 7. Rolling Updates and Rollback
Verified:
- Deployment rollout history
- Application environment update
- Successful rollout
- Rollback using kubectl rollout undo

## Important Commands

Check cluster:
kubectl get nodes

Check application:
kubectl get pods -n enterprise-devops

Check services:
kubectl get svc -n enterprise-devops

Check deployment:
kubectl get deployment -n enterprise-devops

Check HPA:
kubectl get hpa -n enterprise-devops

Check storage:
kubectl get pvc -n enterprise-devops

Check application logs:
kubectl logs deployment/enterprise-app -n enterprise-devops

Check rollout history:
kubectl rollout history deployment/enterprise-app -n enterprise-devops

Rollback:
kubectl rollout undo deployment/enterprise-app -n enterprise-devops

## Result
Successfully deployed the Flask application on K3s with two replicas,
NodePort networking, health probes, ConfigMap, Secret, persistent
storage, CPU-based HPA configuration, rolling updates, and rollback.

Application health endpoint returned HTTP 200.

## Practical Screenshots

### 1. Kubernetes Application Deployment
Running application pods, deployment replicas, NodePort service and health check.

![Kubernetes Deployment](../screenshots/phase-10-02-kubernetes-deployment.png)

### 2. HPA and Persistent Storage
CPU utilization, pod resource metrics and Persistent Volume Claim status.

![HPA and Persistent Storage](../screenshots/phase-10-01-hpa-persistent-storage.png)

