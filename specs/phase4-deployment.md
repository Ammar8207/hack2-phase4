# Phase IV: Local Kubernetes Deployment Spec

## Phase
Phase IV – Cloud-Native Deployment with Kubernetes

## Objective
Deploy the Todo Chatbot on a local Kubernetes cluster using Minikube and Helm Charts with AI-assisted DevOps tools.

## Technology Stack
- **Containerization**: Docker (Docker Desktop)
- **Docker AI**: Gordon (Docker AI Agent)
- **Orchestration**: Kubernetes (Minikube)
- **Package Manager**: Helm Charts
- **AI DevOps**: kubectl-ai, Kagent
- **Application**: Phase III Todo Chatbot (FastAPI backend + Frontend)

## Requirements

### 1. Containerization
- Dockerize frontend application (nginx-based static serving)
- Dockerize backend application (FastAPI with SQLite)
- Create .dockerignore files for both services
- Use multi-stage builds where applicable
- Optimize image sizes

### 2. Kubernetes Resources
- Deployment manifests for frontend and backend
- Service manifests (ClusterIP for backend, NodePort/LoadBalancer for frontend)
- ConfigMap for environment variables
- Secret for JWT_SECRET
- Resource limits and requests
- Health checks (liveness and readiness probes)

### 3. Helm Charts
- Create Helm chart structure for the application
- Parameterize all configurable values
- Support multiple environments (dev, staging, prod)
- Include proper labels and annotations
- Version management

### 4. Minikube Setup
- Local cluster configuration
- Enable necessary addons (ingress, metrics-server)
- Resource allocation guidelines

### 5. AI DevOps Integration
- Use Gordon for Docker operations where available
- Use kubectl-ai for Kubernetes operations
- Use Kagent for cluster analysis and optimization

## Deliverables

### Docker Files
- `frontend/Dockerfile`
- `backend/Dockerfile`
- `frontend/.dockerignore`
- `backend/.dockerignore`

### Kubernetes Manifests (k8s/)
- `backend-deployment.yaml`
- `backend-service.yaml`
- `frontend-deployment.yaml`
- `frontend-service.yaml`
- `configmap.yaml`
- `secret.yaml`

### Helm Chart (helm/todo-app/)
- `Chart.yaml`
- `values.yaml`
- `templates/backend-deployment.yaml`
- `templates/backend-service.yaml`
- `templates/frontend-deployment.yaml`
- `templates/frontend-service.yaml`
- `templates/configmap.yaml`
- `templates/secret.yaml`
- `templates/_helpers.tpl`

### Documentation
- `DEPLOYMENT.md` - Complete deployment guide
- `AIOPS.md` - AI DevOps commands and workflows

## Configuration

### Backend Environment
- `JWT_SECRET`: Stored in Kubernetes Secret
- `DATABASE_URL`: SQLite file path (or upgrade to PostgreSQL)
- `PORT`: 8000

### Frontend Configuration
- Backend API URL: Service discovery via Kubernetes DNS
- Port: 80

### Resource Allocation
**Backend:**
- Replicas: 2
- CPU Request: 100m
- CPU Limit: 500m
- Memory Request: 128Mi
- Memory Limit: 512Mi

**Frontend:**
- Replicas: 2
- CPU Request: 50m
- CPU Limit: 200m
- Memory Request: 64Mi
- Memory Limit: 256Mi

## Health Checks

### Backend
- Liveness: `GET /health`
- Readiness: `GET /health`
- Initial Delay: 10s
- Period: 10s

### Frontend
- Liveness: `GET /`
- Readiness: `GET /`
- Initial Delay: 5s
- Period: 10s

## Deployment Workflow

1. **Build Docker Images**
   ```bash
   docker build -t todo-backend:latest ./backend
   docker build -t todo-frontend:latest ./frontend
   ```

2. **Start Minikube**
   ```bash
   minikube start --cpus=4 --memory=8192
   eval $(minikube docker-env)
   ```

3. **Deploy with Helm**
   ```bash
   helm install todo-app ./helm/todo-app
   ```

4. **Access Application**
   ```bash
   minikube service todo-frontend
   ```

## AI DevOps Commands

### Gordon (Docker AI)
```bash
docker ai "build optimized images for a Python FastAPI app"
docker ai "analyze the todo-backend image for security issues"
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

## Success Criteria
- Both frontend and backend containers build successfully
- Helm chart deploys without errors
- All pods reach Running state
- Services are accessible via Minikube
- Health checks pass
- Application functions correctly in Kubernetes environment

## Out of Scope
- Production cloud deployment (AWS/GCP/Azure)
- CI/CD pipelines
- Monitoring and logging stack (Prometheus/Grafana)
- Service mesh (Istio/Linkerd)
- Database persistence volumes (using ephemeral SQLite)
