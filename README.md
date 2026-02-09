# Phase IV: Todo App - Kubernetes Deployment

Cloud-native deployment of Todo application on local Kubernetes cluster using Minikube and Helm.

## 🚀 Quick Start

```bash
# One-command deployment
./deploy.sh
```

## 📋 Prerequisites

- Docker Desktop (with Kubernetes enabled) or Minikube
- kubectl CLI
- Helm 3.x
- (Optional) Docker AI (Gordon), kubectl-ai, Kagent

## 🏗️ Architecture

- **Frontend**: Nginx serving static HTML with API proxy
- **Backend**: FastAPI with SQLite database
- **Orchestration**: Kubernetes (Minikube)
- **Package Manager**: Helm Charts
- **AI DevOps**: Gordon, kubectl-ai, Kagent

## 📦 Project Structure

```
phase4/
├── backend/
│   ├── Dockerfile
│   ├── .dockerignore
│   ├── main.py
│   ├── auth.py
│   ├── models.py
│   └── requirements.txt
├── frontend/
│   ├── Dockerfile
│   ├── nginx.conf
│   └── index.html
├── k8s/
│   ├── backend-deployment.yaml
│   ├── backend-service.yaml
│   ├── frontend-deployment.yaml
│   ├── frontend-service.yaml
│   ├── configmap.yaml
│   └── secret.yaml
├── helm/
│   └── todo-app/
│       ├── Chart.yaml
│       ├── values.yaml
│       └── templates/
├── specs/
│   └── phase4-deployment.md
├── DEPLOYMENT.md
├── AIOPS.md
└── deploy.sh
```

## 🎯 Manual Deployment

### 1. Start Minikube

```bash
minikube start --cpus=4 --memory=8192
eval $(minikube docker-env)
```

### 2. Build Images

```bash
docker build -t todo-backend:latest ./backend
docker build -t todo-frontend:latest ./frontend
```

### 3. Deploy with Helm

```bash
helm install todo-app ./helm/todo-app
```

### 4. Access Application

```bash
minikube service todo-frontend --url
# Or
kubectl port-forward service/todo-frontend 8080:80
```

## 🤖 AI DevOps Commands

### Docker AI (Gordon)

```bash
docker ai "build optimized images for a Python FastAPI app"
docker ai "analyze todo-backend:latest for security issues"
```

### kubectl-ai

```bash
kubectl-ai "deploy the todo frontend with 2 replicas"
kubectl-ai "scale the backend to handle more load"
kubectl-ai "check why the pods are failing"
```

### Kagent

```bash
kagent "analyze the cluster health"
kagent "optimize resource allocation"
kagent "troubleshoot pod failures"
```

## 📊 Monitoring

```bash
# Check status
kubectl get all

# View logs
kubectl logs -l app=todo-backend

# Resource usage
kubectl top pods

# Watch pods
kubectl get pods -w
```

## 🔧 Configuration

### Scaling

```bash
kubectl scale deployment todo-backend --replicas=3
# Or with Helm
helm upgrade todo-app ./helm/todo-app --set backend.replicas=3
```

### Update Secret

```bash
kubectl create secret generic todo-secret \
  --from-literal=JWT_SECRET='new-secret' \
  --dry-run=client -o yaml | kubectl apply -f -
```

## 🧹 Cleanup

```bash
helm uninstall todo-app
minikube stop
minikube delete
```

## 📚 Documentation

- [DEPLOYMENT.md](DEPLOYMENT.md) - Comprehensive deployment guide
- [AIOPS.md](AIOPS.md) - AI DevOps tools guide
- [specs/phase4-deployment.md](specs/phase4-deployment.md) - Technical specification

## 🔐 Security

- JWT authentication on all API endpoints
- Kubernetes Secrets for sensitive data
- Resource limits and health checks
- Network policies (optional)

## 🎓 Learning Resources

- Spec-driven development with SpecKit
- Kubernetes fundamentals
- Helm chart development
- AI-assisted DevOps workflows

## API Endpoints

All endpoints require `Authorization: Bearer <JWT>` header.

- `GET /api/{user_id}/tasks` - List all tasks
- `POST /api/{user_id}/tasks` - Create task
- `PUT /api/{user_id}/tasks/{id}` - Update task
- `DELETE /api/{user_id}/tasks/{id}` - Delete task
- `PATCH /api/{user_id}/tasks/{id}/complete` - Mark complete
