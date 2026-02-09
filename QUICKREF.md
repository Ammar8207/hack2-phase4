# Phase IV Quick Reference

## 🚀 One-Command Deploy
```bash
./deploy.sh
```

## 📋 Essential Commands

### Minikube
```bash
minikube start --cpus=4 --memory=8192    # Start cluster
minikube stop                             # Stop cluster
minikube delete                           # Delete cluster
minikube service todo-frontend --url     # Get app URL
minikube dashboard                        # Open dashboard
eval $(minikube docker-env)              # Use Minikube Docker
```

### Docker
```bash
docker build -t todo-backend:latest ./backend    # Build backend
docker build -t todo-frontend:latest ./frontend  # Build frontend
docker images | grep todo                        # List images
docker rmi todo-backend:latest                   # Remove image
```

### Helm
```bash
helm install todo-app ./helm/todo-app           # Install
helm upgrade todo-app ./helm/todo-app           # Upgrade
helm uninstall todo-app                         # Uninstall
helm status todo-app                            # Check status
helm list                                       # List releases
```

### kubectl - Deployment
```bash
kubectl apply -f k8s/                           # Deploy all
kubectl delete -f k8s/                          # Delete all
kubectl get all                                 # List all resources
kubectl get pods                                # List pods
kubectl get services                            # List services
kubectl get deployments                         # List deployments
```

### kubectl - Monitoring
```bash
kubectl logs -l app=todo-backend                # Backend logs
kubectl logs -l app=todo-frontend               # Frontend logs
kubectl logs -f <pod-name>                      # Stream logs
kubectl describe pod <pod-name>                 # Pod details
kubectl get events                              # Cluster events
kubectl top pods                                # Resource usage
kubectl top nodes                               # Node usage
```

### kubectl - Scaling
```bash
kubectl scale deployment todo-backend --replicas=3    # Scale up
kubectl scale deployment todo-backend --replicas=1    # Scale down
kubectl autoscale deployment todo-backend --min=2 --max=5 --cpu-percent=80
```

### kubectl - Updates
```bash
kubectl rollout restart deployment todo-backend       # Restart
kubectl rollout status deployment todo-backend        # Check status
kubectl rollout history deployment todo-backend       # View history
kubectl rollout undo deployment todo-backend          # Rollback
```

### kubectl - Port Forwarding
```bash
kubectl port-forward service/todo-frontend 8080:80    # Frontend
kubectl port-forward service/todo-backend 8000:8000   # Backend
kubectl port-forward pod/<pod-name> 8080:80           # Specific pod
```

### kubectl - Configuration
```bash
kubectl edit configmap todo-config              # Edit ConfigMap
kubectl edit secret todo-secret                 # Edit Secret
kubectl create secret generic todo-secret --from-literal=JWT_SECRET='key'
kubectl get configmap todo-config -o yaml       # View ConfigMap
```

### kubectl - Troubleshooting
```bash
kubectl describe pod <pod-name>                 # Detailed info
kubectl logs <pod-name> --previous              # Previous logs
kubectl exec -it <pod-name> -- /bin/sh          # Shell access
kubectl get events --sort-by=.metadata.creationTimestamp
```

## 🤖 AI DevOps Commands

### Docker AI (Gordon)
```bash
docker ai "What can you do?"
docker ai "build optimized images for FastAPI"
docker ai "analyze todo-backend:latest for security"
docker ai "how can I reduce image size?"
```

### kubectl-ai
```bash
kubectl-ai "deploy todo frontend with 2 replicas"
kubectl-ai "scale backend to 3 replicas"
kubectl-ai "check why pods are failing"
kubectl-ai "show me all resources"
```

### Kagent
```bash
kagent "analyze cluster health"
kagent "optimize resource allocation"
kagent "troubleshoot pod failures"
kagent "suggest best practices"
```

## 📊 Status Checks

### Quick Health Check
```bash
kubectl get pods                                # All pods running?
kubectl get services                            # Services created?
kubectl top pods                                # Resource usage OK?
kubectl logs -l app=todo-backend --tail=20      # Recent logs
```

### Full Status
```bash
kubectl get all                                 # All resources
kubectl describe deployment todo-backend        # Backend details
kubectl describe deployment todo-frontend       # Frontend details
kubectl get events --sort-by=.metadata.creationTimestamp
```

## 🔧 Common Tasks

### Rebuild and Redeploy
```bash
eval $(minikube docker-env)
docker build -t todo-backend:latest ./backend
kubectl rollout restart deployment todo-backend
```

### Update Configuration
```bash
kubectl edit configmap todo-config
kubectl rollout restart deployment todo-backend
```

### Update Secret
```bash
kubectl create secret generic todo-secret \
  --from-literal=JWT_SECRET='new-key' \
  --dry-run=client -o yaml | kubectl apply -f -
kubectl rollout restart deployment todo-backend
```

### Scale Application
```bash
kubectl scale deployment todo-backend --replicas=3
kubectl scale deployment todo-frontend --replicas=3
```

## 🐛 Troubleshooting

### Pods Not Starting
```bash
kubectl get pods                                # Check status
kubectl describe pod <pod-name>                 # Get details
kubectl logs <pod-name>                         # Check logs
```

### ImagePullBackOff
```bash
eval $(minikube docker-env)                     # Reset Docker env
docker build -t todo-backend:latest ./backend   # Rebuild
kubectl delete pod <pod-name>                   # Force recreate
```

### Service Not Accessible
```bash
kubectl get endpoints                           # Check endpoints
kubectl port-forward service/todo-frontend 8080:80  # Test directly
minikube service todo-frontend --url            # Get URL
```

### Backend Connection Issues
```bash
kubectl logs -l app=todo-backend                # Check backend logs
kubectl logs -l app=todo-frontend               # Check frontend logs
kubectl get service todo-backend                # Verify service
kubectl port-forward service/todo-backend 8000:8000  # Test backend
```

## 📁 File Locations

```
backend/Dockerfile              # Backend container
frontend/Dockerfile             # Frontend container
k8s/*.yaml                      # Kubernetes manifests
helm/todo-app/                  # Helm chart
DEPLOYMENT.md                   # Full deployment guide
AIOPS.md                        # AI tools guide
CHECKLIST.md                    # Deployment checklist
```

## 🌐 Access URLs

```bash
# Get frontend URL
minikube service todo-frontend --url

# Or use port forwarding
kubectl port-forward service/todo-frontend 8080:80
# Then access: http://localhost:8080

# Backend API (for testing)
kubectl port-forward service/todo-backend 8000:8000
# Then access: http://localhost:8000
```

## 🧹 Cleanup

```bash
# Quick cleanup
helm uninstall todo-app
minikube stop

# Full cleanup
helm uninstall todo-app
minikube delete
docker rmi todo-backend:latest todo-frontend:latest
```

## 📚 Documentation

- `README.md` - Overview and quick start
- `DEPLOYMENT.md` - Comprehensive deployment guide
- `AIOPS.md` - AI DevOps tools guide
- `CHECKLIST.md` - Deployment checklist
- `IMPLEMENTATION.md` - Implementation summary
- `specs/phase4-deployment.md` - Technical specification

## 💡 Tips

1. Always run `eval $(minikube docker-env)` before building images
2. Use `kubectl get events` to see what's happening
3. Use `kubectl describe` for detailed resource information
4. Use `-w` flag to watch resources: `kubectl get pods -w`
5. Use `-f` flag to stream logs: `kubectl logs -f <pod-name>`
6. Use labels for bulk operations: `kubectl logs -l app=todo-backend`
7. Use `--dry-run=client -o yaml` to preview changes
8. Use `minikube dashboard` for visual cluster management

## 🎯 Quick Tests

```bash
# Test backend health
kubectl port-forward service/todo-backend 8000:8000 &
curl http://localhost:8000

# Test frontend
kubectl port-forward service/todo-frontend 8080:80 &
curl http://localhost:8080

# Test scaling
kubectl scale deployment todo-backend --replicas=3
kubectl get pods -l app=todo-backend

# Test updates
kubectl set image deployment/todo-backend backend=todo-backend:v2
kubectl rollout status deployment/todo-backend
```

## ⚡ Performance

```bash
# Monitor resources
kubectl top pods
kubectl top nodes

# Adjust Minikube resources
minikube stop
minikube start --cpus=6 --memory=12288

# Enable metrics
minikube addons enable metrics-server
```

---

**Need help?** Check DEPLOYMENT.md for detailed instructions or CHECKLIST.md for step-by-step guide.
