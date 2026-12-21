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

## 10. Project Screenshots and Implementation Evidence

### Screenshot 1: Grafana Monitoring Dashboard

![Grafana Monitoring Dashboard](../screenshots/phase-12-01-grafana-dashboard.png)

**Explanation:**

This dashboard provides centralized visibility into infrastructure and Kubernetes health.

- **EC2 CPU Usage:** Shows server CPU utilization percentage.
- **EC2 Memory Usage:** Displays memory consumption.
- **EC2 Root Disk Usage:** Tracks root filesystem utilization.
- **Kubernetes Pods by Namespace:** Shows pod distribution across namespaces.
- **Target Health:** Displays Prometheus scrape target availability.

This dashboard helps administrators identify resource bottlenecks and monitor infrastructure health.

### Screenshot 2: Grafana Alert Rules

![Grafana Alert Rules](../screenshots/phase-12-02-grafana-alert-rules.png)

**Explanation:**

Grafana alert rules monitor important infrastructure resource thresholds.

- **High CPU Alert:** Triggers when CPU utilization exceeds 80%.
- **High Memory Alert:** Triggers when memory utilization exceeds 85%.
- **High Disk Alert:** Triggers when disk utilization exceeds 85%.
- **Evaluation Interval:** Rules are evaluated every 5 minutes.
- **Pending Period:** Conditions must remain active for 5 minutes before firing.

These alerts help administrators identify resource exhaustion before it affects application availability.

### Screenshot 3: Prometheus Targets

![Prometheus Targets](../screenshots/phase-12-03-prometheus-query.png)

**Explanation:**

Prometheus Targets displays the health of configured metric collection endpoints.

- **Prometheus:** Monitors its own metrics endpoint.
- **Node Exporter:** Collects EC2 host-level metrics.
- **Kube State Metrics:** Exposes Kubernetes cluster object metrics.

All three targets were verified in UP state, confirming successful metric collection.

