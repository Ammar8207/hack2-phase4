# AI DevOps Guide: Gordon, kubectl-ai, and Kagent

## Overview

This guide covers AI-assisted DevOps tools for Docker and Kubernetes operations.

## Docker AI Agent (Gordon)

### Setup

1. Install Docker Desktop 4.53 or later
2. Go to Settings → Beta features
3. Enable "Docker AI Agent (Gordon)"

### Capabilities

```bash
# Ask what Gordon can do
docker ai "What can you do?"

# Get help with Docker commands
docker ai "How do I build a multi-stage Docker image?"
```

### Building Images

```bash
# Get optimization suggestions
docker ai "build an optimized image for a Python FastAPI application"

# Analyze existing Dockerfile
docker ai "review my Dockerfile for best practices" --file backend/Dockerfile

# Security scanning
docker ai "scan todo-backend:latest for vulnerabilities"
```

### Container Management

```bash
# Run containers with AI assistance
docker ai "run the todo-backend container with proper networking"

# Troubleshoot containers
docker ai "why is my container exiting immediately?"

# Optimize resource usage
docker ai "what resources should I allocate for a FastAPI app?"
```

### Image Analysis

```bash
# Analyze image size
docker ai "how can I reduce the size of todo-backend:latest?"

# Check image layers
docker ai "explain the layers in todo-frontend:latest"

# Compare images
docker ai "compare todo-backend:latest with todo-backend:v1"
```

### Example Workflow

```bash
# 1. Get build recommendations
docker ai "best practices for building a Python 3.11 FastAPI image"

# 2. Build with Gordon's suggestions
cd backend
docker build -t todo-backend:latest .

# 3. Analyze the built image
docker ai "analyze todo-backend:latest for optimization opportunities"

# 4. Security check
docker ai "check todo-backend:latest for security issues"
```

## kubectl-ai

### Installation

```bash
# Using Homebrew (macOS/Linux)
brew install kubectl-ai

# Using pip
pip install kubectl-ai

# Configure with your AI provider (OpenAI, Anthropic, etc.)
kubectl-ai config set-api-key <your-api-key>
```

### Basic Usage

```bash
# Deploy applications
kubectl-ai "deploy the todo frontend with 2 replicas"

# Scale deployments
kubectl-ai "scale the backend to 3 replicas"

# Check status
kubectl-ai "show me all pods in the default namespace"
```

### Deployment Operations

```bash
# Create deployment
kubectl-ai "create a deployment for todo-backend using image todo-backend:latest with 2 replicas"

# Update deployment
kubectl-ai "update todo-backend deployment to use 3 replicas"

# Rollback
kubectl-ai "rollback todo-backend to previous version"

# Check rollout status
kubectl-ai "check the rollout status of todo-frontend"
```

### Service Management

```bash
# Create service
kubectl-ai "expose todo-backend on port 8000 as a ClusterIP service"

# Create NodePort service
kubectl-ai "expose todo-frontend on port 80 as NodePort"

# Check service endpoints
kubectl-ai "show me the endpoints for todo-backend service"
```

### Troubleshooting

```bash
# Debug pod issues
kubectl-ai "why are my todo-backend pods failing?"

# Check logs
kubectl-ai "show me the logs from todo-backend pods"

# Describe resources
kubectl-ai "describe the todo-frontend deployment"

# Check events
kubectl-ai "show me recent events in the cluster"
```

### Resource Management

```bash
# Check resource usage
kubectl-ai "show me CPU and memory usage for all pods"

# Set resource limits
kubectl-ai "set CPU limit to 500m and memory limit to 512Mi for todo-backend"

# Optimize resources
kubectl-ai "suggest optimal resource limits for my deployments"
```

### Configuration

```bash
# Create ConfigMap
kubectl-ai "create a configmap named todo-config with DATABASE_URL=sqlite:///./tasks.db"

# Create Secret
kubectl-ai "create a secret named todo-secret with JWT_SECRET"

# Update environment variables
kubectl-ai "add environment variable PORT=8000 to todo-backend"
```

## Kagent

### Installation

```bash
# Using pip
pip install kagent

# Or using Homebrew
brew install kagent

# Configure
kagent config init
```

### Cluster Analysis

```bash
# Overall cluster health
kagent "analyze the cluster health"

# Resource utilization
kagent "show me resource utilization across all nodes"

# Cost analysis
kagent "analyze cost optimization opportunities"
```

### Performance Optimization

```bash
# Optimize deployments
kagent "optimize resource allocation for my deployments"

# Identify bottlenecks
kagent "identify performance bottlenecks in the cluster"

# Scaling recommendations
kagent "recommend scaling strategy for todo-app"
```

### Security Analysis

```bash
# Security audit
kagent "perform a security audit of my cluster"

# Check RBAC
kagent "analyze RBAC permissions"

# Network policies
kagent "suggest network policies for todo-app"
```

### Troubleshooting

```bash
# Diagnose issues
kagent "diagnose why pods are in CrashLoopBackOff"

# Analyze logs
kagent "analyze logs from all todo-backend pods"

# Root cause analysis
kagent "what's causing high memory usage in my cluster?"
```

### Best Practices

```bash
# Get recommendations
kagent "suggest best practices for my deployments"

# Compliance check
kagent "check if my cluster follows Kubernetes best practices"

# Configuration review
kagent "review my deployment configurations"
```

## Combined Workflow Example

### Initial Deployment

```bash
# 1. Build with Gordon
docker ai "build optimized images for a FastAPI backend and nginx frontend"
cd backend && docker build -t todo-backend:latest .
cd ../frontend && docker build -t todo-frontend:latest .

# 2. Deploy with kubectl-ai
kubectl-ai "deploy todo-backend with 2 replicas using image todo-backend:latest"
kubectl-ai "deploy todo-frontend with 2 replicas using image todo-frontend:latest"
kubectl-ai "expose todo-backend on port 8000 as ClusterIP"
kubectl-ai "expose todo-frontend on port 80 as NodePort"

# 3. Analyze with Kagent
kagent "analyze the health of my todo-app deployment"
kagent "suggest optimizations for resource usage"
```

### Troubleshooting Workflow

```bash
# 1. Identify issue
kubectl-ai "check why todo-backend pods are failing"

# 2. Analyze with Kagent
kagent "diagnose the root cause of pod failures"

# 3. Check Docker image with Gordon
docker ai "analyze todo-backend:latest for issues"

# 4. Fix and redeploy
docker build -t todo-backend:latest ./backend
kubectl-ai "restart todo-backend deployment"
```

### Optimization Workflow

```bash
# 1. Analyze current state
kagent "analyze resource utilization for todo-app"

# 2. Get recommendations
kubectl-ai "suggest optimal resource limits for todo-backend"
kagent "recommend scaling strategy"

# 3. Optimize images
docker ai "how can I reduce the size of todo-backend:latest?"

# 4. Apply optimizations
kubectl-ai "update todo-backend with new resource limits"
```

## Tips and Best Practices

### Gordon (Docker AI)

- Start with simple queries and refine based on responses
- Use Gordon for Dockerfile reviews before building
- Always scan images for security issues
- Ask for optimization suggestions after building

### kubectl-ai

- Use natural language - be specific but conversational
- Start with read-only operations to understand the tool
- Review generated commands before applying
- Use for quick deployments and troubleshooting

### Kagent

- Run regular cluster health checks
- Use for complex analysis and optimization
- Leverage for security audits
- Great for learning Kubernetes best practices

## Limitations

### Gordon
- Requires Docker Desktop 4.53+
- May not be available in all regions
- Beta feature - functionality may change

### kubectl-ai
- Requires API key for AI provider
- May generate incorrect commands - always review
- Limited by AI model's knowledge cutoff

### Kagent
- Requires cluster access and permissions
- Analysis quality depends on cluster metrics
- May need additional monitoring tools

## Fallback: Traditional Commands

If AI tools are unavailable:

```bash
# Docker
docker build -t todo-backend:latest ./backend
docker run -p 8000:8000 todo-backend:latest

# Kubernetes
kubectl apply -f k8s/
kubectl get pods
kubectl logs <pod-name>
kubectl describe pod <pod-name>

# Helm
helm install todo-app ./helm/todo-app
helm status todo-app
```

## Resources

- [Docker AI Documentation](https://docs.docker.com/ai/)
- [kubectl-ai GitHub](https://github.com/sozercan/kubectl-ai)
- [Kagent Documentation](https://kagent.ai/docs)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
