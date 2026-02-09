#!/bin/bash

set -e

echo "🚀 Phase IV: Kubernetes Deployment Script"
echo "=========================================="

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker not found. Please install Docker Desktop."
    exit 1
fi

if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl not found. Please install kubectl."
    exit 1
fi

if ! command -v minikube &> /dev/null; then
    echo "❌ Minikube not found. Please install Minikube."
    exit 1
fi

if ! command -v helm &> /dev/null; then
    echo "❌ Helm not found. Please install Helm."
    exit 1
fi

echo "✅ All prerequisites met!"

# Start Minikube
echo ""
echo "🎯 Starting Minikube..."
minikube start --cpus=4 --memory=8192

# Enable addons
echo ""
echo "🔧 Enabling Minikube addons..."
minikube addons enable metrics-server

# Configure Docker to use Minikube's daemon
echo ""
echo "🐳 Configuring Docker environment..."
eval $(minikube docker-env)

# Build images
echo ""
echo "🏗️  Building Docker images..."
echo "Building backend..."
docker build -t todo-backend:latest ./backend

echo "Building frontend..."
docker build -t todo-frontend:latest ./frontend

# Verify images
echo ""
echo "📦 Verifying images..."
docker images | grep todo

# Deploy with Helm
echo ""
echo "☸️  Deploying with Helm..."
helm install todo-app ./helm/todo-app

# Wait for deployments
echo ""
echo "⏳ Waiting for pods to be ready..."
kubectl wait --for=condition=ready pod -l app=todo-backend --timeout=120s
kubectl wait --for=condition=ready pod -l app=todo-frontend --timeout=120s

# Show status
echo ""
echo "📊 Deployment Status:"
kubectl get all

# Get service URL
echo ""
echo "🌐 Application URL:"
minikube service todo-frontend --url

echo ""
echo "✅ Deployment complete!"
echo ""
echo "📝 Next steps:"
echo "  - Access the app: minikube service todo-frontend"
echo "  - View logs: kubectl logs -l app=todo-backend"
echo "  - Scale: kubectl scale deployment todo-backend --replicas=3"
echo "  - Cleanup: helm uninstall todo-app && minikube stop"
