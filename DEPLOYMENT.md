# Phase IV: Kubernetes Deployment Guide

## Prerequisites

- Docker Desktop installed with Kubernetes enabled
- Minikube installed (alternative to Docker Desktop K8s)
- kubectl CLI installed
- Helm 3.x installed
- (Optional) kubectl-ai installed
- (Optional) Kagent installed
- (Optional) Docker AI (Gordon) enabled in Docker Desktop 4.53+

## Quick Start

### 1. Start Minikube

```bash
# Start Minikube with adequate resources
minikube start --cpus=4 --memory=8192

# Enable required addons
minikube addons enable ingress
minikube addons enable metrics-server

# Configure Docker to use Minikube's Docker daemon
eval $(minikube docker-env)
```

### 2. Build Docker Images

```bash
# Build backend image
cd backend
docker build -t todo-backend:latest .

# Build frontend image
cd ../frontend
docker build -t todo-frontend:latest .

# Verify images
docker images | grep todo
```

### 3. Deploy with Kubernetes Manifests

```bash
# Apply all manifests
kubectl apply -f k8s/

# Check deployment status
kubectl get all

# Wait for pods to be ready
kubectl wait --for=condition=ready pod -l app=todo-backend --timeout=60s
kubectl wait --for=condition=ready pod -l app=todo-frontend --timeout=60s
```

### 4. Deploy with Helm (Alternative)

```bash
# Install the Helm chart
helm install todo-app ./helm/todo-app

# Check release status
helm status todo-app

# List all resources
kubectl get all -l app.kubernetes.io/instance=todo-app
```

### 5. Access the Application

```bash
# Get the Minikube service URL
minikube service todo-frontend --url

# Or use port forwarding
kubectl port-forward service/todo-frontend 8080:80

# Access at http://localhost:8080
```

## Detailed Steps

### Building Images

#### Backend
```bash
cd backend
docker build -t todo-backend:latest .
```

The backend Dockerfile:
- Uses Python 3.11 slim image
- Installs dependencies from requirements.txt
- Exposes port 8000
- Runs uvicorn server

#### Frontend
```bash
cd frontend
docker build -t todo-frontend:latest .
```

The frontend Dockerfile:
- Uses nginx:alpine image
- Copies static HTML and nginx config
- Exposes port 80
- Proxies API requests to backend

### Kubernetes Deployment

#### Using kubectl

```bash
# Create namespace (optional)
kubectl create namespace todo-app
kubectl config set-context --current --namespace=todo-app

# Apply resources in order
kubectl apply -f k8s/secret.yaml
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/backend-service.yaml
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/frontend-service.yaml

# Or apply all at once
kubectl apply -f k8s/
```

#### Using Helm

```bash
# Install
helm install todo-app ./helm/todo-app

# Upgrade
helm upgrade todo-app ./helm/todo-app

# Uninstall
helm uninstall todo-app

# Customize values
helm install todo-app ./helm/todo-app \
  --set backend.replicas=3 \
  --set frontend.replicas=3 \
  --set secret.jwtSecret="my-custom-secret"
```

### Verification

```bash
# Check pods
kubectl get pods

# Check services
kubectl get services

# Check deployments
kubectl get deployments

# View logs
kubectl logs -l app=todo-backend
kubectl logs -l app=todo-frontend

# Describe pod for troubleshooting
kubectl describe pod <pod-name>

# Check events
kubectl get events --sort-by=.metadata.creationTimestamp
```

### Scaling

```bash
# Scale backend
kubectl scale deployment todo-backend --replicas=3

# Scale frontend
kubectl scale deployment todo-frontend --replicas=3

# With Helm
helm upgrade todo-app ./helm/todo-app \
  --set backend.replicas=3 \
  --set frontend.replicas=3
```

### Updating

```bash
# Rebuild images
docker build -t todo-backend:latest ./backend
docker build -t todo-frontend:latest ./frontend

# Restart deployments to use new images
kubectl rollout restart deployment todo-backend
kubectl rollout restart deployment todo-frontend

# Check rollout status
kubectl rollout status deployment todo-backend
kubectl rollout status deployment todo-frontend
```

### Cleanup

```bash
# Delete all resources
kubectl delete -f k8s/

# Or with Helm
helm uninstall todo-app

# Stop Minikube
minikube stop

# Delete Minikube cluster
minikube delete
```

## Troubleshooting

### Pods not starting

```bash
# Check pod status
kubectl get pods

# View pod logs
kubectl logs <pod-name>

# Describe pod for events
kubectl describe pod <pod-name>

# Check if images are available
docker images | grep todo
```

### ImagePullBackOff error

This happens when Kubernetes can't find the image. Solutions:

```bash
# Ensure you're using Minikube's Docker daemon
eval $(minikube docker-env)

# Rebuild images
docker build -t todo-backend:latest ./backend
docker build -t todo-frontend:latest ./frontend

# Verify imagePullPolicy is set to Never in manifests
```

### Service not accessible

```bash
# Check service endpoints
kubectl get endpoints

# Check if pods are ready
kubectl get pods

# Use port-forward for testing
kubectl port-forward service/todo-frontend 8080:80

# Get Minikube service URL
minikube service todo-frontend --url
```

### Backend connection issues

```bash
# Check backend service
kubectl get service todo-backend

# Test backend from within cluster
kubectl run -it --rm debug --image=curlimages/curl --restart=Never -- \
  curl http://todo-backend:8000

# Check backend logs
kubectl logs -l app=todo-backend
```

## Configuration

### Environment Variables

Edit `k8s/configmap.yaml` or `helm/todo-app/values.yaml`:

```yaml
config:
  databaseUrl: "sqlite:///./tasks.db"
  port: "8000"
```

### Secrets

Edit `k8s/secret.yaml` or use Helm values:

```bash
# Create secret from command line
kubectl create secret generic todo-secret \
  --from-literal=JWT_SECRET='your-secret-key'

# Or use Helm
helm install todo-app ./helm/todo-app \
  --set secret.jwtSecret='your-secret-key'
```

### Resource Limits

Adjust in `values.yaml`:

```yaml
backend:
  resources:
    requests:
      cpu: 100m
      memory: 128Mi
    limits:
      cpu: 500m
      memory: 512Mi
```

## Monitoring

```bash
# Watch pod status
kubectl get pods -w

# View resource usage
kubectl top pods
kubectl top nodes

# Stream logs
kubectl logs -f -l app=todo-backend
```

## Advanced: Using Docker Desktop Kubernetes

If using Docker Desktop instead of Minikube:

```bash
# Enable Kubernetes in Docker Desktop settings

# Build images (no need for eval)
docker build -t todo-backend:latest ./backend
docker build -t todo-frontend:latest ./frontend

# Deploy
kubectl apply -f k8s/

# Access via localhost
kubectl port-forward service/todo-frontend 8080:80
```

## Next Steps

- Add persistent volumes for database
- Implement Ingress for better routing
- Add monitoring with Prometheus/Grafana
- Set up CI/CD pipeline
- Deploy to cloud (EKS, GKE, AKS)
