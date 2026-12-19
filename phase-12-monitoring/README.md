# Phase 12 - Monitoring and Observability

## Objective
Implemented infrastructure and Kubernetes monitoring using Prometheus, Grafana, Node Exporter and Kube State Metrics.

## Architecture
1. Node Exporter collects EC2 host metrics.
2. Kube State Metrics exposes Kubernetes object metrics.
3. Prometheus scrapes and stores metrics.
4. Grafana visualizes metrics and evaluates alert rules.

## Components

| Component | Image | Purpose |
|---|---|---|
| Prometheus | prom/prometheus:v3.2.1 | Metrics collection |
| Grafana | grafana/grafana:11.5.2 | Dashboards and alerting |
| Node Exporter | prom/node-exporter:v1.9.1 | Host metrics |
| Kube State Metrics | v2.15.0 | Kubernetes metrics |

## Prometheus Targets
- Prometheus: localhost:9090
- Node Exporter: 172.31.21.41:9100
- Kube State Metrics: kube-state-metrics.monitoring.svc.cluster.local:8080

All three targets were verified UP.

## Grafana Dashboard Queries

EC2 CPU Usage:
100 - (avg by (instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)

EC2 Memory Usage:
100 * (1 - (node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes))

EC2 Root Disk Usage:
100 * (1 - (node_filesystem_avail_bytes{mountpoint="/",fstype!="rootfs"} / node_filesystem_size_bytes{mountpoint="/",fstype!="rootfs"}))

Kubernetes Pods by Namespace:
count by (namespace) (kube_pod_info)

Target Health:
up

## Alert Rules
- High CPU: above 80% for 5 minutes.
- High Memory: above 85% for 5 minutes.
- High Disk: above 85% for 5 minutes.
- Evaluation interval: 5 minutes.

## Verification
- All monitoring pods Running.
- Prometheus health endpoint healthy.
- All three Prometheus scrape targets UP.
- Prometheus up query returned value 1 for all targets.
- Node Exporter metrics accessible.
- Kube State Metrics pod metrics accessible.
- Grafana health API returned database OK.

## Access
Grafana: http://localhost:3000
Prometheus: http://localhost:9090

Remote access uses SSH port forwarding. Monitoring ports are not exposed publicly.

## Limitations and Future Hardening
- Prometheus currently uses ephemeral storage; persistent storage should be configured.
- SMTP email delivery has not yet been verified.
- CPU alert rule lifecycle in Grafana UI previously showed stale Creating/Deleting states; verify before production use.

## Screenshots
Monitoring dashboard and alerting evidence should be stored in screenshots/.

## Outcome
Prometheus, Grafana, Node Exporter and Kube State Metrics are deployed and operational. Infrastructure and Kubernetes metrics are successfully collected and queryable.
