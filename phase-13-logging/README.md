# Phase 13 - Centralized Logging

## Technologies
- Grafana Loki
- Grafana Alloy
- Kubernetes
- K3s
- LogQL

## Architecture

Kubernetes Pods
      |
      v
Grafana Alloy (DaemonSet)
      |
      v
Loki (Log Storage)
      |
      v
Grafana Explore (Visualization)

## Implementation

1. Created logging namespace.
2. Deployed Loki using Kubernetes Deployment.
3. Configured Loki service on port 3100.
4. Deployed Grafana Alloy as DaemonSet.
5. Configured Alloy to collect Kubernetes pod logs.
6. Forwarded logs to Loki.
7. Connected Loki with Grafana.
8. Verified logs using LogQL.

## Verification

- Loki readiness endpoint verified.
- Alloy DaemonSet running.
- Kubernetes pod logs visible in Grafana.
- LogQL queries tested.

## Benefits

- Centralized application logs.
- Kubernetes troubleshooting.
- Error investigation.
- Container-level log monitoring.
