#!/bin/bash

set -e

NAMESPACE="workshop"

echo "Creating Kubernetes namespace..."
kubectl apply -f kubernetes/namespace.yaml

echo "Deploying Frontend..."
kubectl apply -f kubernetes/frontend-deployment.yaml
kubectl apply -f kubernetes/frontend-service.yaml

echo "Deploying Backend..."
kubectl apply -f kubernetes/backend-deployment.yaml
kubectl apply -f kubernetes/backend-service.yaml

echo "Deploying Ingress..."
kubectl apply -f kubernetes/ingress.yaml

echo "Waiting for deployments..."
kubectl rollout status deployment/frontend-deployment -n "$NAMESPACE"
kubectl rollout status deployment/backend-deployment -n "$NAMESPACE"

echo "Deployment completed!"

echo "Application Resources:"
kubectl get all -n "$NAMESPACE"

echo "Ingress Details:"
kubectl get ingress -n "$NAMESPACE"
