# End-to-End DevOps Project

![Linux](https://img.shields.io/badge/Linux-Ubuntu-E95420?logo=ubuntu&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-CI%2FCD-D24939?logo=jenkins&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?logo=ansible&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA?logo=terraform&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-Monitoring-E6522C?logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-Visualization-F46800?logo=grafana&logoColor=white)

## Project Overview

An end-to-end DevOps project demonstrating automated CI/CD, containerization, container orchestration, infrastructure automation, system monitoring, and alerting.

The project deploys an NGINX-based web application using Jenkins, Docker, Docker Hub, and Kubernetes on an Ubuntu server hosted in VMware.

It demonstrates the complete application delivery lifecycle, from source code changes to automated deployment, monitoring, and rollback.

## Project Objectives

- Automate application build, testing, and deployment.
- Containerize a web application using Docker.
- Implement Kubernetes scaling, self-healing, and rolling updates.
- Automate server configuration using Ansible.
- Provision local Docker infrastructure using Terraform.
- Automate system health checks using Bash and Cron.
- Monitor server metrics using Prometheus and Grafana.
- Configure build notifications and monitoring alerts.

## Technologies Used

| Technology | Purpose |
|---|---|
| Ubuntu Linux | Server environment |
| VMware | Virtualization |
| Git & GitHub | Version control and source code management |
| Jenkins | Automated CI/CD pipeline |
| Docker | Application containerization |
| Docker Hub | Container image registry |
| Docker Compose | Alternative container deployment |
| Kubernetes (Minikube) | Container orchestration |
| Ansible | Configuration management |
| Terraform | Infrastructure as Code |
| Bash & Cron | Automated health checks |
| Prometheus | Metrics collection |
| Node Exporter | Linux system metrics |
| Grafana | Visualization and alerting |
| NGINX, HTML & CSS | Web application |

## Project Architecture

```mermaid
flowchart TD
    DEV["Developer"] -->|Git Push| GIT["GitHub<br/>Repository"]
    GIT -->|Poll SCM and Checkout| JEN
    HUB["Docker Hub<br/>Registry"]

    subgraph VM["Ubuntu Server - VMware"]
        JEN["Jenkins<br/>CI/CD Pipeline"]
        BUILD["Docker Build"]
        TEST["Container<br/>Smoke Test"]
        PUSH["Docker Image<br/>Push"]
        DEP["Kubernetes<br/>Deployment"]
        POD["NGINX<br/>Application Pods"]
        SVC["NodePort<br/>Service"]
        VERIFY["Rollout<br/>Verification"]
        ANS["Ansible<br/>Configuration"]
        TF["Terraform<br/>Local Docker<br/>Infrastructure"]
        CRON["Bash and Cron<br/>Health Checks"]
        HOST["Ubuntu Host<br/>Metrics"]
        NE["Node Exporter"]
        PROM["Prometheus"]
        GRAF["Grafana Dashboard<br/>and Alerting"]

        JEN --> BUILD
        BUILD --> TEST
        TEST --> PUSH
        PUSH -->|After Successful Push| DEP
        DEP --> POD
        DEP --> VERIFY
        SVC --> POD
        ANS -->|Configure Server| HOST
        CRON -->|Check Application| SVC
        CRON -->|Check Server| HOST
        HOST --> NE
        NE -->|Metrics| PROM
        PROM -->|Data Source| GRAF
    end

    PUSH -->|Push Tested Image| HUB
    HUB -->|Pull Image| POD
    USER["User / Browser"] -->|Port Forwarding| SVC
    JEN -->|Build Status| EMAIL["Email<br/>Notifications"]
    GRAF -->|CPU Alert| EMAIL

    classDef source fill:#334155,color:#ffffff,stroke:#94a3b8
    classDef cicd fill:#c2410c,color:#ffffff,stroke:#fb923c
    classDef docker fill:#0369a1,color:#ffffff,stroke:#38bdf8
    classDef k8s fill:#1d4ed8,color:#ffffff,stroke:#60a5fa
    classDef automation fill:#7e22ce,color:#ffffff,stroke:#c084fc
    classDef monitoring fill:#047857,color:#ffffff,stroke:#34d399

    class DEV,GIT,USER,HOST,EMAIL source
    class JEN cicd
    class BUILD,TEST,PUSH,HUB docker
    class DEP,POD,SVC,VERIFY k8s
    class ANS,TF,CRON automation
    class NE,PROM,GRAF monitoring
```

## CI/CD Pipeline Workflow

The Jenkins pipeline automates application delivery through the following stages:

| Stage | Description |
|---|---|
| Checkout | Retrieve source code from GitHub |
| Build | Build a Docker image with a unique Jenkins build tag |
| Test | Start a temporary container and verify HTTP connectivity |
| Push | Push the tested image to Docker Hub |
| Deploy | Update the existing Kubernetes deployment |
| Verify | Check rollout status and running pods |
| Post Actions | Clean up the test container and send email notifications |

Jenkins uses Poll SCM to detect source code changes and automatically trigger the pipeline.

Docker Hub authentication is managed through Jenkins Credentials.

## Project Implementation

### 1. Linux Server and Version Control

- Configured an Ubuntu server using VMware.
- Installed and configured the required DevOps tools.
- Managed application source code and configuration files using Git and GitHub.

### 2. Docker Containerization

- Created a lightweight NGINX-based Docker image.
- Containerized the HTML and CSS web application.
- Tested the application using Docker containers.
- Published application images to Docker Hub.
- Configured Docker Compose as an alternative deployment method.

### 3. Kubernetes Deployment

- Configured a local Minikube cluster.
- Created a Kubernetes Deployment with two replicas.
- Exposed the application using a NodePort Service.
- Configured readiness and liveness probes.
- Demonstrated application scaling and pod self-healing.
- Performed rolling updates and application rollback.

### 4. Jenkins CI/CD Automation

- Configured a Jenkins pipeline using a Jenkinsfile stored in GitHub.
- Automated Docker image building and application smoke testing.
- Published build-specific Docker images to Docker Hub.
- Automated Kubernetes deployment updates.
- Configured success and failure email notifications.
- Demonstrated automatic deployment following source code changes.

### 5. Ansible Configuration Management

- Created an inventory and Ansible playbook.
- Automated required package installation.
- Configured Docker service startup and enablement.
- Verified playbook idempotency through repeated execution.

### 6. Terraform Infrastructure Automation

- Configured the Terraform Docker provider.
- Provisioned local Docker infrastructure using declarative configuration.
- Used variables and outputs to manage infrastructure configuration.
- Demonstrated infrastructure creation, modification, and destruction.

### 7. Shell Scripting and Cron

- Developed a Bash script for automated server health checks.
- Monitored system uptime, memory, disk usage, and service status.
- Checked Kubernetes application availability.
- Scheduled health checks every five minutes using Cron.
- Recorded health check results in a local log file.

### 8. Monitoring and Alerting

- Configured Prometheus and Node Exporter.
- Collected Linux host metrics.
- Integrated Prometheus with Grafana.
- Created a custom server monitoring dashboard.
- Monitored CPU, memory, disk usage, and Node Exporter availability.
- Configured CPU threshold-based alerting.
- Verified firing and resolved email notifications.

## Key Features

- Automated CI/CD pipeline
- Build-specific Docker image versioning
- Containerized web application
- Kubernetes scaling and self-healing
- Rolling updates and rollback
- Configuration management automation
- Infrastructure as Code
- Scheduled system health checks
- Server monitoring and visualization
- Build and monitoring email notifications

## Repository Structure

```text
end-to-end-devops-project/
├── app/
│   ├── index.html
│   └── style.css
├── ansible/
│   ├── inventory
│   └── setup.yml
├── kubernetes/
│   ├── deployment.yml
│   └── service.yml
├── terraform/
│   ├── provider.tf
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
├── monitoring/
│   ├── prometheus.yml
│   ├── grafana-dashboard.json
│   └── cpu-alert-rule.yml
├── scripts/
│   └── health-check.sh
├── screenshots/
├── Dockerfile
├── docker-compose.yml
├── Jenkinsfile
├── .gitignore
└── README.md
```

## Project Screenshots

### Web Application

![Web Application](screenshots/05-docker-web-application.png)

### Kubernetes Deployment

![Kubernetes Deployment](screenshots/09-kubernetes-deployment-status.png)

### Kubernetes Self-Healing

![Kubernetes Self-Healing](screenshots/13-kubernetes-self-healing.png)

### Automated Jenkins CI/CD Pipeline

![Jenkins Pipeline](screenshots/17-jenkins-automated-deployment.png)

### Kubernetes Rolling Update

![Rolling Update](screenshots/19-kubernetes-rolling-update.png)

### Kubernetes Rollback

![Rollback](screenshots/21-kubernetes-rollback.png)

### Ansible Playbook Execution

![Ansible](screenshots/27-ansible-playbook-execution.png)

### Terraform Infrastructure Provisioning

![Terraform](screenshots/30-terraform-provisioned-infrastructure.png)

### Automated Health Checks

![Health Check](screenshots/32-shell-script-health-check.png)

### Prometheus Monitoring

![Prometheus Targets](screenshots/34-prometheus-targets-up.png)

### Grafana Monitoring Dashboard

![Grafana Dashboard](screenshots/35a-grafana-custom-dashboard.png)

### Grafana Alerting

![Grafana Alert](screenshots/37-grafana-alert-firing.png)

[View all implementation screenshots](screenshots/)

## Security Practices

- Managed Docker Hub credentials using Jenkins Credentials.
- Excluded Terraform state files, local logs, and sensitive configuration files through Git ignore rules.
- Used application-specific passwords for email notifications.
- Kept authentication secrets outside the source code repository.

## Project Outcomes

This project demonstrates practical experience in:

- Linux administration and version control
- CI/CD pipeline implementation
- Docker containerization and image management
- Kubernetes application lifecycle management
- Infrastructure and configuration automation
- Monitoring, alerting, and troubleshooting

## Environment and Scope

This project was implemented in a local Ubuntu-based virtual lab using VMware and Minikube.

Terraform provisions local Docker infrastructure rather than cloud resources. Docker Compose is demonstrated separately from Kubernetes.

The Jenkins pipeline updates an existing Kubernetes deployment. Prometheus and Grafana monitor Linux host metrics.

The project demonstrates DevOps concepts in a hands-on learning environment.

## Project Links

- [GitHub Repository](https://github.com/nidhiyadav-cloud/end-to-end-devops-project)
- [Docker Hub Repository](https://hub.docker.com/r/nidjz2307/devops-app)
- [Implementation Screenshots](screenshots/)

## Author

**Nidhi Yadav**

Aspiring DevOps & Cloud Engineer

[GitHub Profile](https://github.com/nidhiyadav-cloud)

