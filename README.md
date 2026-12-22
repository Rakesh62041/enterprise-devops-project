# 🚀 Enterprise DevOps End-to-End Project

![DevOps](https://img.shields.io/badge/Domain-DevOps-blue)
![Cloud](https://img.shields.io/badge/Cloud-AWS-orange)
![Infrastructure](https://img.shields.io/badge/IaC-Terraform-purple)
![Containers](https://img.shields.io/badge/Containers-Docker-blue)
![Kubernetes](https://img.shields.io/badge/Orchestration-K3s%20%7C%20Kubernetes-326CE5)
![GitOps](https://img.shields.io/badge/GitOps-ArgoCD-orange)
![Monitoring](https://img.shields.io/badge/Monitoring-Prometheus%20%7C%20Grafana-red)

## 📌 Project Overview

This repository demonstrates an end-to-end enterprise-style DevOps learning implementation covering the application delivery lifecycle — from Linux server administration and source code management to CI/CD automation, infrastructure provisioning, Kubernetes deployment, GitOps, monitoring, centralized logging, backup, disaster recovery, and production operations.

The project demonstrates practical DevOps engineering skills through 15 implementation phases using industry-standard tools and technologies. It is a hands-on portfolio lab, not a claim of a production-certified platform.

### 🎯 Project Objectives

- Automate application build and deployment workflows.
- Implement CI/CD pipelines using Jenkins.
- Perform code quality analysis and security scanning.
- Provision AWS infrastructure using Terraform.
- Automate server configuration using Ansible.
- Containerize applications using Docker.
- Deploy and manage applications on Kubernetes (K3s).
- Implement GitOps using Argo CD.
- Monitor infrastructure and applications.
- Centralize application and Kubernetes logs.
- Implement MySQL backup and S3-based disaster recovery.
- Practice production troubleshooting, scaling, self-healing, and rollback.

---

# **🏗️ Architecture Diagram**

The following diagrams show the overall lab architecture. The implementation is built in phases; not every component is connected to one single automated deployment pipeline.

### Architecture Overview

<p align="center"><img src="https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/enterprise_devops_architecture.png" alt="Enterprise DevOps Architecture" width="100%"></p>

### Project Architecture

<p align="center"><img src="https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/Project-architecture.png" alt="Project Architecture" width="100%"></p>

---

# **🔄 Actual Implementation Workflow**

The implementation has separate delivery tracks. Jenkins deploys to the EC2 Docker host; Kubernetes manifests are managed separately, and Argo CD manages a dedicated GitOps demo application.

```mermaid
flowchart TB
  GH["GitHub repository"]
  subgraph CI["Jenkins to Docker host"]
    J["Jenkins CI pipeline"]
    PY["Python tests: pip + pytest"]
    SQ["SonarQube analysis and Quality Gate"]
    SEC["Trivy and Checkov scans"]
    IMG["Docker image build"]
    REG["Docker Hub and AWS ECR"]
    HOST["EC2 Docker host: port 5002"]
    J --> PY
    J --> SQ
    J --> SEC
    PY --> IMG
    SQ --> IMG
    SEC --> IMG
    IMG --> REG --> HOST
  end
  subgraph K3S["K3s manifests — separate track"]
    KM["Kubernetes manifests + kubectl"]
    APP["enterprise-devops namespace: enterprise-app"]
    KM --> APP
  end
  subgraph GITOPS["Argo CD — separate demo track"]
    ARGO["Argo CD watches phase-11-argocd/manifests"]
    DEMO["gitops-demo namespace"]
    ARGO --> DEMO
  end
  GH --> J
  GH --> KM
  GH --> ARGO
  subgraph OBS["Observability"]
    PROM["Prometheus"] --> GRAF["Grafana"]
    ALLOY["Grafana Alloy"] --> LOKI["Loki"] --> GRAF
  end
  APP --> PROM
  APP --> ALLOY
  DEMO --> PROM
  DEMO --> ALLOY
  DB["MySQL backup"] --> S3["AWS S3"]
```

### Implementation Scope and Deployment Boundaries

This repository is a collection of connected DevOps learning phases, not one single end-to-end release pipeline. The components below are intentionally operated as separate tracks:

| Track | Source / Trigger | What it does | What it does not do |
|---|---|---|---|
| **Jenkins CI/CD → EC2 Docker host** | GitHub push triggers the Jenkins job | Runs the Flask/Python pipeline checks, builds the Docker image, publishes the image to the configured registry, and runs the container on the EC2 Docker host at port **5002**. | It does **not** deploy the Phase 10 Kubernetes workload. |
| **K3s application deployment** | Kubernetes YAML manifests in `phase-10-kubernetes`, applied with `kubectl` | Deploys and operates `enterprise-app` in the `enterprise-devops` namespace, including Service, storage, probes and HPA. | This workload is not automatically released by the Jenkins job described above. |
| **Argo CD GitOps demo** | Argo CD watches `phase-11-argocd/manifests` on the GitHub main branch | Synchronizes the dedicated demo application in the `gitops-demo` namespace and demonstrates automated sync/self-healing. | Argo CD does **not** manage the `enterprise-app` workload in `enterprise-devops`. |
| **Observability** | Kubernetes workloads and cluster components | Prometheus collects metrics; Grafana displays dashboards; Grafana Alloy collects logs and sends them to Loki. | Monitoring and logging are observability layers, not deployment triggers. |
| **Backup and recovery** | Scheduled backup script / manual restore drill | Backs up the MySQL database and stores backup artifacts in Amazon S3; restore was tested separately. | This is independent of the Jenkins and Argo CD deployment tracks. |

**Important:** The architecture diagram represents the overall lab and its relationships. It should not be interpreted as a claim that Jenkins, K3s and Argo CD form one unified automated deployment chain.

---

# **🧰 Technology Stack**

| Category | Tools |
|---|---|
| Operating System | Linux, Amazon Linux 2023 |
| Remote Administration | SSH |
| Version Control | Git, GitHub |
| Containerization | Docker, Docker Compose |
| CI/CD | Jenkins |
| Python build and tests | pip, pytest |
| Code Quality | SonarQube |
| Security Scanning | Trivy, Checkov |
| Infrastructure as Code | Terraform |
| Cloud Platform | AWS |
| Configuration Management | Ansible |
| Container Registry | Docker Hub, AWS ECR |
| Container Orchestration | K3s, Kubernetes |
| GitOps | Argo CD |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Centralized Logging | Loki, Grafana Alloy |
| Database | MySQL |
| Backup Storage | AWS S3 |
| Production Operations | Kubernetes troubleshooting, HPA, rollout and rollback |

---

# **📚 Project Implementation – 15 Phases**

## **Phase 01 – Linux Server Administration**

**Tools:** Linux, SSH

Implemented Linux server administration tasks:

- Linux user and group management.
- File permissions and ACL configuration.
- SSH-based remote server administration.
- Cron job scheduling.
- Automated server monitoring scripts.
- System service management.

### Implementation Evidence

![Linux Administration](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-01-cron-monitoring-permissions-acl.png.png)

---

## **Phase 02 – Git Repository Management**

**Tools:** Git, GitHub

Implemented source code management:

- Git repository initialization.
- Git staging and commit operations.
- Branch and remote repository management.
- GitHub repository integration.
- Project version control and documentation.

### Implementation Evidence

**Git history evidence:** The uploaded terminal screenshot shows the repository commit graph. It can be reproduced with `git log --oneline --graph --decorate -15`. The full commit history is available in the [GitHub commit history](https://github.com/Rakesh62041/enterprise-devops-project/commits/main/).

![Git commit history](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-02-git-history.png.png)

---

## **Phase 03 – Application Containerization**

**Tools:** Docker, Docker Compose

Implemented application containerization:

- Docker image creation.
- Docker multi-stage builds.
- Docker container lifecycle management.
- Docker networking.
- Docker Compose application deployment.
- Application health verification.

### Implementation Evidence

![Docker Implementation](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-03-docker-images-running-containers-health.png%20.png)

---

## **Phase 04 – CI Pipeline**

**Tool:** Jenkins

Implemented Continuous Integration:

- Jenkins installation and configuration.
- Jenkins service management.
- Jenkins pipeline creation.
- GitHub repository integration.
- Automated application build.
- Docker image build through Jenkins.
- Jenkins pipeline deployment of the Dockerized application on the EC2 host (host port 5002).

**Scope note:** The Jenkins job's Docker-host deployment and the later K3s deployment are separate implementation tracks. The README does not imply that this Jenkins job deploys the Kubernetes workload.

### Implementation Evidence

![Jenkins Service](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-04-01-jenkins-service-status.png.png)

![Jenkins Pipeline](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-04-02-jenkins-build-pipeline.png.png)

---

## **Phase 05 – Code Quality**

**Tools:** SonarQube, SonarScanner, Python, pip, pytest

Implemented code quality analysis:

- Maven was installed on the EC2 host but is not used to build this Flask/Python application.
- Python dependencies use pip and tests use pytest.
- SonarQube integration.
- Static code analysis.
- Code quality dashboard.
- Quality Gate verification.

### Implementation Evidence

![Maven and SonarQube](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-05-01-maven-version-sonarqube-status.png.png)

![SonarQube Quality](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-05-02-sonarqube-quality.png.png)

---

## **Phase 06 – DevSecOps Security**

**Tools:** Trivy, SonarQube, Checkov

Implemented security scanning:

- Container image vulnerability scanning using Trivy.
- Infrastructure as Code security scanning using Checkov.
- Code quality and security analysis using SonarQube.
- Identification of security issues.
- Security validation in the DevOps workflow.

### Implementation Evidence

![DevSecOps Security Scanning](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-06-trivy-image-checkov-scan.png.png)

---

## **Phase 07 – Infrastructure Provisioning**

**State note:** Phase 07 currently uses local Terraform state. No S3 backend or use_lockfile = true configuration is present.

**Tools:** Terraform, AWS

Implemented Infrastructure as Code:

- AWS infrastructure provisioning using Terraform.
- VPC and networking configuration.
- Infrastructure resource management.
- Local Terraform state (no S3 remote backend configured).
- Terraform plan and validation.
- AWS resource verification.

### Implementation Evidence

![Terraform Infrastructure](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-07-terraform-version-plan-state.png.png)

---

## **Phase 08 – Configuration Management**

**Tool:** Ansible

Implemented configuration management automation:

- Ansible installation and configuration.
- Inventory management.
- Managed host connectivity verification.
- Ansible playbook creation.
- Automated configuration execution.
- Playbook syntax validation.

### Implementation Evidence

![Ansible Configuration Management](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-08-ansible-version-playbook-execution-inventory.png.png)

---

## **Phase 09 – Container Registry**

**Tools:** Docker Hub, AWS ECR

Implemented container image registry management:

- Docker image tagging.
- Docker Hub repository management.
- Image push and pull operations.
- AWS ECR repository configuration.
- Container image storage and verification.

### Implementation Evidence

![AWS ECR](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-09-01-aws-ecr-image-repository.png.png)

![Docker Hub](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-09-02-dockerhub-image-repo-tags.png.png)

---

## **Phase 10 – Kubernetes Deployment**

**Tools:** K3s, Kubernetes

Implemented Kubernetes application deployment:

- K3s cluster setup.
- Kubernetes Deployment and Service.
- ConfigMaps and Secrets.
- Persistent storage configuration.
- Health probes.
- Horizontal Pod Autoscaler.
- Application availability verification.

### Implementation Evidence

![Kubernetes HPA and Storage](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-10-01-hpa-persistent-storage.png.png)

![Kubernetes Deployment](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-10-02-kubernetes-deployment.png.png)

---

## **Phase 11 – GitOps**

**Tool:** Argo CD

Implemented GitOps-based deployment management:

- Argo CD installation.
- GitHub repository integration.
- Kubernetes manifest synchronization.
- Automated synchronization.
- Self-healing configuration.
- Application health and sync status verification.

**Scope note:** Argo CD manages the `gitops-demo` namespace and its GitOps demo application. The `enterprise-app` workload in the `enterprise-devops` namespace is managed separately with Kubernetes manifests and `kubectl`; it is not claimed as an Argo CD-managed application.

### Implementation Evidence

![Argo CD Infrastructure](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-11-01-argocd-infrastructure-status.png.png)

![Argo CD Dashboard](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-11-02-argocd-dashboard.png.png)

![Argo CD Application](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-11-03-argocd-gitops-deployment.png.png)

---

## **Phase 12 – Monitoring**

**Tools:** Prometheus, Grafana

Implemented infrastructure and application monitoring:

- Prometheus installation and configuration.
- Grafana dashboard setup.
- Kubernetes metrics monitoring.
- Node and application metrics.
- Prometheus query execution.
- Grafana alert rule configuration.

### Implementation Evidence

![Grafana Dashboard](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-12-01--grafana-dashboard.png.png)

![Grafana Alert Rules](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-12-02-grafana-alert-rules.png.png)

![Prometheus Query](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-12-03-prometheus-query.png.png)

---

## **Phase 13 – Centralized Logging**

**Collector note:** Grafana Alloy is used; Promtail is not part of this implementation.

**Tools:** Loki, Grafana Alloy, Grafana

Implemented centralized logging:

- Loki log aggregation.
- Kubernetes log collection using Grafana Alloy (Promtail was not the collector used in this implementation).
- Grafana Loki integration.
- Centralized application log visualization.
- Log querying and troubleshooting.
- Logging component health verification.

### Implementation Evidence

![Loki Logs](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-13-01-grafana-loki-logs.png.png)

![Loki and Alloy](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-13-02-loki-health-alloy-deployment-log-collection.png.png)

---

### Logging Architecture

![Logging Architecture](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-13-03-logging-architecture.jpg)

## **Phase 14 – Backup & Disaster Recovery**

**Tools:** MySQL, AWS S3

Implemented database backup and recovery:

- MySQL database deployment.
- Persistent database storage.
- Automated database backup script.
- Cron-based backup scheduling.
- Compressed SQL backup files.
- AWS S3 backup storage.
- Backup integrity verification.
- Database restore drill.

### Implementation Evidence

![MySQL Backup Automation](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-14-01-mysql-deploy-backup-cron-automation.png.png)

![S3 Backup Upload](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-14-02-s3-backup-upload.png%281%29.png)

---

## **Phase 15 – Production Operations**

**Focus:** Troubleshooting, Scaling, Rollback

Implemented production operations and reliability practices:

- Kubernetes pod health troubleshooting.
- Pod self-healing verification.
- Horizontal Pod Autoscaler scaling test.
- Deployment rollout monitoring.
- Application health verification.
- Deployment rollback testing.
- Recovery and final application validation.

### Implementation Evidence

![Production Scaling and Health](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-15-01-hpa-scaling-final-production-health.png%20-%20Copy.png)

![Pod Self Healing and Rollback](https://raw.githubusercontent.com/Rakesh62041/enterprise-devops-project/main/screenshots/phase-15-02-pod-self-healing-deployment-rollback.png%20.png)

---

# **☁️ AWS Infrastructure**

AWS is used as the cloud platform for infrastructure provisioning, server hosting, container registry and backup storage.

Key AWS services used in this project:

- Amazon EC2 – DevOps server hosting.
- Amazon VPC – Network infrastructure.
- AWS IAM – Identity and access management.
- Amazon ECR – Container image registry.
- Amazon S3 – Backup storage.
- Terraform – Infrastructure provisioning.

---

# **🔐 Security Practices**

Security practices implemented throughout the project:

- Linux user and permission management.
- Git-based source code version control.
- SonarQube code quality analysis.
- Trivy container image scanning.
- Checkov Infrastructure as Code scanning.
- Kubernetes Secrets.
- AWS IAM-based access management.
- Protection of sensitive configuration files.
- Git ignore rules for environment and backup files.

---

# **📊 Project Highlights**

| Area | Implementation |
|---|---|
| Project Phases | 15 |
| Source Control | Git and GitHub |
| CI Automation | Jenkins |
| Code Analysis | SonarQube |
| Security Scanning | Trivy and Checkov |
| Infrastructure | Terraform and AWS |
| Configuration | Ansible |
| Containerization | Docker |
| Registry | Docker Hub and AWS ECR |
| Orchestration | K3s / Kubernetes |
| GitOps | Argo CD |
| Monitoring | Prometheus and Grafana |
| Logging | Loki and Alloy |
| Backup | MySQL and AWS S3 |
| Operations | Troubleshooting, Scaling and Rollback |

---

# **🎓 Skills Demonstrated**

This project demonstrates practical experience in:

- Linux System Administration
- Git and GitHub
- Docker and Docker Compose
- Jenkins CI/CD
- Python, pip, pytest and SonarQube
- DevSecOps and Security Scanning
- Terraform and AWS
- Ansible Automation
- Docker Hub and AWS ECR
- Kubernetes and K3s
- Argo CD and GitOps
- Prometheus and Grafana
- Loki and Centralized Logging
- MySQL Backup and Disaster Recovery
- Production Troubleshooting and Rollback

---

# **👨‍💻 Author**

**Rakesh Sharma**

GitHub: [Rakesh62041](https://github.com/Rakesh62041)

Project Repository: [Enterprise DevOps Project](https://github.com/Rakesh62041/enterprise-devops-project)

---

⭐ If you find this project useful, feel free to explore the repository and its implementation evidence.
