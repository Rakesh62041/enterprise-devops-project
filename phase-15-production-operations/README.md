# Phase 15 – Production Operations

## Objective
Practice real-world Kubernetes production operations,
scaling, self-healing, rollback and troubleshooting.

## 1. Cluster Health
- Verified Kubernetes node status.
- Verified Deployment and Pod readiness.
- Checked application Service and endpoints.

## 2. Self-Healing
Deleted a running application Pod.
Kubernetes Deployment automatically created a replacement Pod.
Verified replacement reached Running and Ready state.

## 3. Horizontal Pod Autoscaling
- Minimum replicas: 2
- Maximum replicas: 3
- CPU target: 50%
- Tested scaling from 2 to 3 replicas.
- Restored minimum replicas to 2.
- Verified successful scale-down.

## 4. Deployment Rollback
Inspected Deployment rollout history.
Rolled back from revision 4 to revision 3.
Verified successful rollout and application health.
Restored the original revision 4 configuration.

## 5. Troubleshooting
Practiced:
- kubectl describe
- kubectl logs
- kubectl get events
- kubectl rollout history
- kubectl rollout status
- kubectl get hpa

Observed temporary CPU metrics unavailability during Pod replacement.
Metrics recovered after the rollout stabilized.

## 6. Final Validation
- Deployment: 2/2 available
- Pods: 2/2 Running
- HPA: 2 replicas
- CPU utilization: 1%
- Application health endpoint: HTTP 200
- Rollout: Successful

## Evidence
- evidence/final-validation.txt
- evidence/rollback.txt
- screenshots/ (terminal screenshots)

## Result
Production Operations practical exercises completed.
