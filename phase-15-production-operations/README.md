# Phase 15 – Production Operations

## Objective
Practice real-world Kubernetes production operations, scaling, self-healing, rollback, and troubleshooting.

## 1. Cluster Health
- Verified Kubernetes node status.
- Verified Deployment and Pod readiness.
- Checked application Service and endpoints.

## 2. Self-Healing
- Deleted a running application Pod.
- Kubernetes Deployment automatically created a replacement Pod.
- Verified the replacement reached Running and Ready state.

## 3. Horizontal Pod Autoscaling (HPA)
- Minimum replicas: 2
- Maximum replicas: 3
- CPU target: 50%
- Tested scaling from 2 to 3 replicas.
- Restored minimum replicas to 2.
- Verified successful scale-down.

## 4. Deployment Rollback
- Inspected Deployment rollout history.
- Rolled back from revision 4 to revision 3.
- Verified successful rollout and application health.
- Restored the original revision 4 configuration.

## 5. Troubleshooting
Practiced the following Kubernetes commands:
- `kubectl describe`
- `kubectl logs`
- `kubectl get events`
- `kubectl rollout history`
- `kubectl rollout status`
- `kubectl get hpa`

Observed temporary CPU metrics unavailability during Pod replacement. Metrics recovered after the rollout stabilized.

## 6. Final Validation
- Deployment: 2/2 available
- Pods: 2/2 Running
- HPA: 2 replicas
- CPU utilization: 1%
- Application health endpoint: HTTP 200
- Rollout: Successful

## 7. Practical Screenshots

### Screenshot 1 – HPA Scaling and Final Production Health

This screenshot demonstrates Kubernetes Horizontal Pod Autoscaler (HPA) scaling and final application health verification.

![HPA Scaling and Production Health](./phase%20-15-01-hpa-scaling-final-production-health.png.png)

### Screenshot 2 – Pod Self-Healing and Deployment Rollback

This screenshot demonstrates automatic Pod recreation after deletion and successful Kubernetes Deployment rollback.

![Pod Self Healing and Deployment Rollback](../screenshots/phase-15-02-pod-self-healing-deployment-rollback.png)

## 8. Evidence Files

- `evidence/final-validation.txt`
- `evidence/rollback.txt`

## Result

Production Operations practical exercises completed successfully.
