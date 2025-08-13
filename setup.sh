#!/bin/bash

set -e

# Start Minikube
minikube start --driver=podman

# Set kube context
kubectl config use-context minikube

# Create namespaces
kubectl apply -f namespaces.yaml

# Install Prometheus Stack
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install prom prometheus-community/kube-prometheus-stack -n infra

# Install Grafana
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm install grafana grafana/grafana -n infra

# Install Jenkins
helm repo add jenkins https://charts.jenkins.io
helm repo update
helm install jenkins jenkins/jenkins -n infra

# Print URLs
echo "Grafana: $(minikube service grafana -n infra --url)"
echo "Prometheus: $(minikube service prom-kube-prometheus-stack-prometheus -n infra --url)"
echo "Jenkins: $(minikube service jenkins -n infra --url)"
