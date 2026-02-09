# Phase IV Deployment Checklist

## Pre-Deployment

### Prerequisites
- [ ] Docker Desktop installed and running
- [ ] kubectl CLI installed
- [ ] Minikube installed
- [ ] Helm 3.x installed
- [ ] (Optional) Docker AI (Gordon) enabled
- [ ] (Optional) kubectl-ai installed
- [ ] (Optional) Kagent installed

### Verification
```bash
./verify.sh
```

## Deployment Steps

### Option 1: Automated (Recommended)
- [ ] Run `./deploy.sh`
- [ ] Wait for deployment to complete
- [ ] Access application via provided URL

### Option 2: Manual with Helm
- [ ] Start Minikube: `minikube start --cpus=4 --memory=8192`
- [ ] Configure Docker: `eval $(minikube docker-env)`
- [ ] Build backend: `docker build -t todo-backend:latest ./backend`
- [ ] Build frontend: `docker build -t todo-frontend:latest ./frontend`
- [ ] Deploy: `helm install todo-app ./helm/todo-app`
- [ ] Wait for pods: `kubectl wait --for=condition=ready pod -l app=todo-backend --timeout=120s`
- [ ] Access: `minikube service todo-frontend --url`

### Option 3: Manual with kubectl
- [ ] Start Minikube: `minikube start --cpus=4 --memory=8192`
- [ ] Configure Docker: `eval $(minikube docker-env)`
- [ ] Build backend: `docker build -t todo-backend:latest ./backend`
- [ ] Build frontend: `docker build -t todo-frontend:latest ./frontend`
- [ ] Deploy: `kubectl apply -f k8s/`
- [ ] Wait for pods: `kubectl get pods -w`
- [ ] Access: `kubectl port-forward service/todo-frontend 8080:80`

## Post-Deployment Verification

### Check Deployment Status
- [ ] Verify pods are running: `kubectl get pods`
- [ ] Check services: `kubectl get services`
- [ ] View deployments: `kubectl get deployments`
- [ ] Check events: `kubectl get events --sort-by=.metadata.creationTimestamp`

### Test Application
- [ ] Access frontend URL
- [ ] Add a new task
- [ ] Mark task as complete
- [ ] Delete a task
- [ ] Verify API responses

### Check Logs
- [ ] Backend logs: `kubectl logs -l app=todo-backend`
- [ ] Frontend logs: `kubectl logs -l app=todo-frontend`
- [ ] Check for errors

### Resource Monitoring
- [ ] Check resource usage: `kubectl top pods`
- [ ] Verify resource limits: `kubectl describe pod <pod-name>`
- [ ] Monitor node resources: `kubectl top nodes`

## AI DevOps Testing (Optional)

### Docker AI (Gordon)
- [ ] Test Gordon: `docker ai "What can you do?"`
- [ ] Analyze backend: `docker ai "analyze todo-backend:latest for security issues"`
- [ ] Get optimization tips: `docker ai "how can I optimize todo-backend:latest?"`

### kubectl-ai
- [ ] Test kubectl-ai: `kubectl-ai "show me all pods"`
- [ ] Scale deployment: `kubectl-ai "scale todo-backend to 3 replicas"`
- [ ] Check status: `kubectl-ai "check the health of my deployments"`

### Kagent
- [ ] Test Kagent: `kagent "analyze cluster health"`
- [ ] Get recommendations: `kagent "suggest optimizations for my deployments"`
- [ ] Troubleshoot: `kagent "diagnose any issues in the cluster"`

## Scaling Tests

### Horizontal Scaling
- [ ] Scale backend: `kubectl scale deployment todo-backend --replicas=3`
- [ ] Verify scaling: `kubectl get pods -l app=todo-backend`
- [ ] Test load distribution
- [ ] Scale down: `kubectl scale deployment todo-backend --replicas=2`

### Resource Adjustment
- [ ] Update resource limits via Helm
- [ ] Verify changes: `kubectl describe deployment todo-backend`
- [ ] Monitor performance

## Configuration Tests

### Update ConfigMap
- [ ] Edit configmap: `kubectl edit configmap todo-config`
- [ ] Restart pods: `kubectl rollout restart deployment todo-backend`
- [ ] Verify changes

### Update Secret
- [ ] Create new secret: `kubectl create secret generic todo-secret --from-literal=JWT_SECRET='new-secret' --dry-run=client -o yaml | kubectl apply -f -`
- [ ] Restart pods: `kubectl rollout restart deployment todo-backend`
- [ ] Verify authentication still works

## Troubleshooting Checklist

### Pods Not Starting
- [ ] Check pod status: `kubectl get pods`
- [ ] Describe pod: `kubectl describe pod <pod-name>`
- [ ] Check logs: `kubectl logs <pod-name>`
- [ ] Verify images exist: `docker images | grep todo`

### ImagePullBackOff
- [ ] Verify Docker environment: `eval $(minikube docker-env)`
- [ ] Rebuild images
- [ ] Check imagePullPolicy is set to "Never"

### Service Not Accessible
- [ ] Check service: `kubectl get service todo-frontend`
- [ ] Check endpoints: `kubectl get endpoints`
- [ ] Test with port-forward: `kubectl port-forward service/todo-frontend 8080:80`
- [ ] Get Minikube URL: `minikube service todo-frontend --url`

### Backend Connection Issues
- [ ] Check backend service: `kubectl get service todo-backend`
- [ ] Test backend directly: `kubectl port-forward service/todo-backend 8000:8000`
- [ ] Check nginx config in frontend
- [ ] Verify DNS resolution

## Cleanup

### Uninstall Application
- [ ] Helm: `helm uninstall todo-app`
- [ ] Or kubectl: `kubectl delete -f k8s/`
- [ ] Verify deletion: `kubectl get all`

### Stop Minikube
- [ ] Stop cluster: `minikube stop`
- [ ] (Optional) Delete cluster: `minikube delete`

### Clean Docker Images
- [ ] Remove images: `docker rmi todo-backend:latest todo-frontend:latest`
- [ ] Clean up: `docker system prune -a`

## Documentation Review

- [ ] Read DEPLOYMENT.md for detailed instructions
- [ ] Review AIOPS.md for AI tools usage
- [ ] Check specs/phase4-deployment.md for technical details
- [ ] Review IMPLEMENTATION.md for summary

## Success Criteria

- [ ] All pods are in Running state
- [ ] All health checks are passing
- [ ] Frontend is accessible via browser
- [ ] All CRUD operations work correctly
- [ ] Backend API responds correctly
- [ ] No errors in logs
- [ ] Resource limits are respected
- [ ] Scaling works as expected
- [ ] Configuration updates work
- [ ] Documentation is complete

## Notes

### Common Issues
1. **Minikube not starting**: Check system resources, try `minikube delete` and restart
2. **Images not found**: Ensure `eval $(minikube docker-env)` is run before building
3. **Pods pending**: Check resource availability with `kubectl describe node`
4. **Service timeout**: Verify backend is running and accessible

### Tips
- Use `kubectl get events` to see recent cluster events
- Use `kubectl describe` for detailed resource information
- Check logs with `kubectl logs -f` for real-time streaming
- Use `minikube dashboard` for visual cluster management

### Performance
- Adjust Minikube resources if needed: `minikube start --cpus=6 --memory=12288`
- Monitor with: `kubectl top pods` and `kubectl top nodes`
- Scale based on load: `kubectl scale deployment <name> --replicas=<count>`

## Sign-off

- [ ] All deployment steps completed successfully
- [ ] Application tested and working
- [ ] Documentation reviewed
- [ ] Team trained on deployment process
- [ ] Cleanup procedures documented
- [ ] Ready for demonstration

---

**Deployment Date**: _______________
**Deployed By**: _______________
**Verified By**: _______________
**Notes**: _______________
