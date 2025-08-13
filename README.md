# Kubernetes Deployment System
## Pre-Requirement
- brew install podman
- brew install minikube
- brew install kubectl
  
## Tech Stack
- Jenkins (CI/CD)
- Helm (Kubernetes packaging)
- OpenTofu (Infrastructure as Code)
- Spring Boot Java app with Prometheus metrics
- Prometheus + Grafana (Monitoring)
- Minikube (Local Kubernetes)

## Structure
- `setup.sh`: Bootstraps everything locally on macOS
- `main.tf`: Provisions infra using OpenTofu
- `jenkins-values.yaml`: Custom values for Jenkins install
- `app/`: Java application with Prometheus metrics
- `helm-chart/`: Helm chart for deploying the app
- `infra/tests`: Terratest infrastructure tests

## How to Run
```bash
chmod +x setup.sh
./setup.sh
```

Access services using URLs printed after setup completes.
