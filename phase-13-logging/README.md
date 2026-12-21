# Phase 13 - Centralized Logging with Loki and Grafana Alloy

## Overview

Implemented a centralized logging solution for Kubernetes using Grafana Loki and Grafana Alloy.

The solution collects container-level logs from Kubernetes pods, forwards them to Loki for storage, and visualizes them through Grafana Explore.

## Technologies Used

- Grafana Loki
- Grafana Alloy
- Grafana
- Kubernetes
- K3s
- LogQL
- YAML

## Architecture

The centralized logging architecture follows this flow:

```text
Kubernetes Pods
      |
      v
Grafana Alloy (DaemonSet)
      |
      v
Grafana Loki (Log Storage)
      |
      v
Grafana Explore (Visualization)
```

### Architecture Diagram

![Centralized Logging Architecture](../screenshots/phase-13-03-logging-architecture.jpg)

## Implementation Steps

1. Created a dedicated Kubernetes namespace named `logging`.
2. Deployed Grafana Loki using a Kubernetes Deployment.
3. Exposed Loki through a Kubernetes ClusterIP Service on port `3100`.
4. Created an Alloy ConfigMap for log collection configuration.
5. Deployed Grafana Alloy as a Kubernetes DaemonSet.
6. Configured Alloy to collect Kubernetes container logs from `/var/log/pods/`.
7. Configured Alloy to forward collected logs to Loki.
8. Connected Loki as a data source in Grafana.
9. Queried and analyzed Kubernetes logs using LogQL.

## Configuration Files

| File | Description |
|---|---|
| `loki/loki.yaml` | Loki configuration and deployment |
| `alloy/alloy.yaml` | Alloy log collection and forwarding configuration |

## Verification

### 1. Loki and Alloy Deployment

Verified that Loki was running and Alloy DaemonSet was ready.

### 2. Loki Health Check

Verified Loki readiness endpoint:

```bash
kubectl exec -n logging deployment/loki -- \
wget -qO- http://localhost:3100/ready
```

Expected output:

```text
ready
```

### 3. Loki Labels API

```bash
kubectl exec -n logging deployment/loki -- \
wget -qO- http://localhost:3100/loki/api/v1/labels
```

### 4. Alloy Log Collection

Checked Alloy logs to verify Kubernetes container log collection:

```bash
kubectl logs -n logging daemonset/alloy --tail=30
```

### Deployment and Health Verification

![Loki Health and Alloy Deployment](../screenshots/phase-13-02-loki-health-alloy-deployment.png)

## Grafana Log Visualization

Configured Loki as a Grafana data source and used Grafana Explore to view Kubernetes container logs.

### LogQL Queries

View all Kubernetes pod logs:

```logql
{job="kubernetes-pods"}
```

Filter error logs:

```logql
{job="kubernetes-pods"} |= "error"
```

Filter logs for a specific application:

```logql
{job="kubernetes-pods"} |= "application"
```

### Grafana Explore - Loki Logs

![Grafana Loki Logs](../screenshots/phase-13-01-grafana-loki-logs.png)

## Benefits

- Centralized Kubernetes container log management.
- Easier application troubleshooting.
- Faster error investigation.
- Log visualization through Grafana.
- Reduced dependency on manually checking individual pod logs.
- Better visibility into application and container behavior.

## Conclusion

Successfully implemented centralized logging using Grafana Loki and Grafana Alloy in a K3s Kubernetes environment.

Kubernetes pod logs are collected by Alloy, forwarded to Loki, and visualized through Grafana Explore using LogQL queries.
