# Phase IV Deployment Workflow

## 🔄 Deployment Flow

```
┌─────────────────────────────────────────────────────────────────────┐
│                        PHASE IV WORKFLOW                            │
└─────────────────────────────────────────────────────────────────────┘

1️⃣  PREREQUISITES CHECK
    │
    ├─ Docker Desktop ✓
    ├─ kubectl ✓
    ├─ Minikube ✓
    ├─ Helm 3.x ✓
    └─ (Optional) AI Tools ✓
    │
    └─▶ Run: ./verify.sh

2️⃣  START MINIKUBE
    │
    ├─ minikube start --cpus=4 --memory=8192
    ├─ minikube addons enable metrics-server
    └─ eval $(minikube docker-env)
    │
    └─▶ Cluster Ready ✓

3️⃣  BUILD DOCKER IMAGES
    │
    ├─ Backend:  docker build -t todo-backend:latest ./backend
    └─ Frontend: docker build -t todo-frontend:latest ./frontend
    │
    └─▶ Images Built ✓

4️⃣  DEPLOY TO KUBERNETES
    │
    ├─ Option A: Helm
    │   └─ helm install todo-app ./helm/todo-app
    │
    └─ Option B: kubectl
        └─ kubectl apply -f k8s/
    │
    └─▶ Resources Created ✓

5️⃣  WAIT FOR PODS
    │
    ├─ kubectl wait --for=condition=ready pod -l app=todo-backend
    └─ kubectl wait --for=condition=ready pod -l app=todo-frontend
    │
    └─▶ Pods Running ✓

6️⃣  ACCESS APPLICATION
    │
    ├─ minikube service todo-frontend --url
    └─ kubectl port-forward service/todo-frontend 8080:80
    │
    └─▶ Application Accessible ✓

7️⃣  VERIFY & TEST
    │
    ├─ kubectl get all
    ├─ kubectl logs -l app=todo-backend
    └─ Test CRUD operations
    │
    └─▶ All Tests Pass ✓

8️⃣  MONITOR & SCALE (Optional)
    │
    ├─ kubectl top pods
    ├─ kubectl scale deployment todo-backend --replicas=3
    └─ kubectl logs -f -l app=todo-backend
    │
    └─▶ Production Ready ✓
```

## 🎯 Quick Deployment Paths

### Path 1: Automated (Fastest)
```
./deploy.sh
  ↓
Application Running
```

### Path 2: Helm (Recommended)
```
minikube start
  ↓
eval $(minikube docker-env)
  ↓
Build Images
  ↓
helm install todo-app ./helm/todo-app
  ↓
Application Running
```

### Path 3: kubectl (Manual)
```
minikube start
  ↓
eval $(minikube docker-env)
  ↓
Build Images
  ↓
kubectl apply -f k8s/
  ↓
Application Running
```

## 🔧 Component Relationships

```
┌─────────────────────────────────────────────────────────────┐
│                      KUBERNETES CLUSTER                     │
│                                                             │
│  ┌────────────────────────────────────────────────────┐    │
│  │              FRONTEND DEPLOYMENT                   │    │
│  │  ┌──────────┐  ┌──────────┐                       │    │
│  │  │  Pod 1   │  │  Pod 2   │                       │    │
│  │  │  Nginx   │  │  Nginx   │                       │    │
│  │  └────┬─────┘  └────┬─────┘                       │    │
│  │       └─────────────┴──────────┐                  │    │
│  └────────────────────────────────┼──────────────────┘    │
│                                    │                       │
│  ┌────────────────────────────────▼──────────────────┐    │
│  │         FRONTEND SERVICE (NodePort)               │    │
│  │              Port: 30080 → 80                     │    │
│  └────────────────────────────────┬──────────────────┘    │
│                                    │                       │
│                                    │ (Proxy /api/)         │
│                                    │                       │
│  ┌────────────────────────────────▼──────────────────┐    │
│  │         BACKEND SERVICE (ClusterIP)               │    │
│  │              Port: 8000                           │    │
│  └────────────────────────────────┬──────────────────┘    │
│                                    │                       │
│  ┌────────────────────────────────▼──────────────────┐    │
│  │              BACKEND DEPLOYMENT                   │    │
│  │  ┌──────────┐  ┌──────────┐                       │    │
│  │  │  Pod 1   │  │  Pod 2   │                       │    │
│  │  │ FastAPI  │  │ FastAPI  │                       │    │
│  │  └────┬─────┘  └────┬─────┘                       │    │
│  │       └─────────────┴──────────┐                  │    │
│  └────────────────────────────────┼──────────────────┘    │
│                                    │                       │
│  ┌────────────────────────────────▼──────────────────┐    │
│  │              CONFIGURATION                        │    │
│  │  ┌──────────────┐  ┌──────────────┐              │    │
│  │  │  ConfigMap   │  │   Secret     │              │    │
│  │  │  (DB, Port)  │  │ (JWT_SECRET) │              │    │
│  │  └──────────────┘  └──────────────┘              │    │
│  └───────────────────────────────────────────────────┘    │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## 🔄 Update Workflow

```
Code Change
    │
    ├─ Backend Change
    │   ├─ docker build -t todo-backend:latest ./backend
    │   └─ kubectl rollout restart deployment todo-backend
    │
    └─ Frontend Change
        ├─ docker build -t todo-frontend:latest ./frontend
        └─ kubectl rollout restart deployment todo-frontend
    │
    └─▶ Updated Application Running ✓
```

## 🎛️ Configuration Update Workflow

```
Configuration Change
    │
    ├─ ConfigMap Update
    │   ├─ kubectl edit configmap todo-config
    │   └─ kubectl rollout restart deployment todo-backend
    │
    └─ Secret Update
        ├─ kubectl create secret generic todo-secret \
        │    --from-literal=JWT_SECRET='new-key' \
        │    --dry-run=client -o yaml | kubectl apply -f -
        └─ kubectl rollout restart deployment todo-backend
    │
    └─▶ Configuration Applied ✓
```

## 📊 Scaling Workflow

```
Load Increase Detected
    │
    ├─ Manual Scaling
    │   └─ kubectl scale deployment todo-backend --replicas=5
    │
    ├─ Helm Scaling
    │   └─ helm upgrade todo-app ./helm/todo-app \
    │        --set backend.replicas=5
    │
    └─ Auto Scaling (Future)
        └─ kubectl autoscale deployment todo-backend \
             --min=2 --max=10 --cpu-percent=80
    │
    └─▶ Scaled Application ✓
```

## 🐛 Troubleshooting Workflow

```
Issue Detected
    │
    ├─ Check Pod Status
    │   └─ kubectl get pods
    │       │
    │       ├─ Pending → Check Resources
    │       ├─ CrashLoopBackOff → Check Logs
    │       ├─ ImagePullBackOff → Check Images
    │       └─ Error → Describe Pod
    │
    ├─ Check Logs
    │   └─ kubectl logs <pod-name>
    │       └─ Identify Error
    │
    ├─ Check Events
    │   └─ kubectl get events
    │       └─ Find Root Cause
    │
    └─ Use AI Tools
        ├─ kubectl-ai "diagnose the issue"
        └─ kagent "troubleshoot pod failures"
    │
    └─▶ Issue Resolved ✓
```

## 🤖 AI DevOps Workflow

```
Development Task
    │
    ├─ Docker Operations
    │   └─ docker ai "optimize my Dockerfile"
    │       └─ Apply Suggestions
    │
    ├─ Kubernetes Operations
    │   └─ kubectl-ai "deploy with best practices"
    │       └─ Review & Apply
    │
    └─ Cluster Analysis
        └─ kagent "analyze and optimize cluster"
            └─ Implement Recommendations
    │
    └─▶ Optimized Deployment ✓
```

## 🧹 Cleanup Workflow

```
Cleanup Required
    │
    ├─ Uninstall Application
    │   ├─ Helm: helm uninstall todo-app
    │   └─ kubectl: kubectl delete -f k8s/
    │
    ├─ Stop Minikube
    │   └─ minikube stop
    │
    ├─ Delete Cluster (Optional)
    │   └─ minikube delete
    │
    └─ Clean Images (Optional)
        └─ docker rmi todo-backend:latest todo-frontend:latest
    │
    └─▶ Clean Environment ✓
```

## 📈 Monitoring Workflow

```
Application Running
    │
    ├─ Resource Monitoring
    │   ├─ kubectl top pods
    │   └─ kubectl top nodes
    │
    ├─ Log Monitoring
    │   ├─ kubectl logs -f -l app=todo-backend
    │   └─ kubectl logs -f -l app=todo-frontend
    │
    ├─ Health Monitoring
    │   ├─ kubectl get pods -w
    │   └─ kubectl get events -w
    │
    └─ AI-Assisted Monitoring
        └─ kagent "monitor cluster health"
    │
    └─▶ Healthy Application ✓
```

## 🎯 Decision Tree

```
                    Start Deployment
                          │
                          ▼
              Have Prerequisites? ──No──▶ Install Prerequisites
                          │                      │
                         Yes                     │
                          │◀────────────────────┘
                          ▼
              Minikube Running? ──No──▶ minikube start
                          │                      │
                         Yes                     │
                          │◀────────────────────┘
                          ▼
              Images Built? ──No──▶ Build Images
                          │                │
                         Yes               │
                          │◀──────────────┘
                          ▼
              Use Helm or kubectl?
                    │         │
                  Helm     kubectl
                    │         │
                    ▼         ▼
            helm install  kubectl apply
                    │         │
                    └────┬────┘
                         │
                         ▼
                  Wait for Pods
                         │
                         ▼
                  Pods Ready? ──No──▶ Troubleshoot
                         │                  │
                        Yes                 │
                         │◀────────────────┘
                         ▼
                  Access Application
                         │
                         ▼
                  Test & Verify
                         │
                         ▼
                    Success! ✓
```

## 📝 Notes

- Always run `eval $(minikube docker-env)` before building images
- Use `kubectl get events` to see what's happening in the cluster
- Use `kubectl describe` for detailed resource information
- Use AI tools for intelligent assistance and optimization
- Monitor resources with `kubectl top` commands
- Use labels for bulk operations: `-l app=todo-backend`

## 🚀 Ready to Deploy?

```bash
./deploy.sh
```

Or follow the detailed guide in `DEPLOYMENT.md`
