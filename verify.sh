#!/bin/bash

echo "🔍 Phase IV: Pre-Deployment Verification"
echo "========================================"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check function
check_command() {
    if command -v $1 &> /dev/null; then
        echo -e "${GREEN}✅ $1 is installed${NC}"
        if [ "$2" != "" ]; then
            echo "   Version: $($2)"
        fi
        return 0
    else
        echo -e "${RED}❌ $1 is NOT installed${NC}"
        return 1
    fi
}

# Check prerequisites
echo ""
echo "📋 Checking Prerequisites..."
echo ""

check_command "docker" "docker --version"
check_command "kubectl" "kubectl version --client --short 2>/dev/null"
check_command "minikube" "minikube version --short"
check_command "helm" "helm version --short"

echo ""
echo "🔧 Checking Optional AI Tools..."
echo ""

if command -v docker &> /dev/null; then
    if docker ai "test" &> /dev/null 2>&1; then
        echo -e "${GREEN}✅ Docker AI (Gordon) is available${NC}"
    else
        echo -e "${YELLOW}⚠️  Docker AI (Gordon) is NOT available (optional)${NC}"
    fi
else
    echo -e "${YELLOW}⚠️  Docker AI (Gordon) - Docker not installed${NC}"
fi

if command -v kubectl-ai &> /dev/null; then
    echo -e "${GREEN}✅ kubectl-ai is installed${NC}"
else
    echo -e "${YELLOW}⚠️  kubectl-ai is NOT installed (optional)${NC}"
fi

if command -v kagent &> /dev/null; then
    echo -e "${GREEN}✅ Kagent is installed${NC}"
else
    echo -e "${YELLOW}⚠️  Kagent is NOT installed (optional)${NC}"
fi

# Check files
echo ""
echo "📁 Checking Project Files..."
echo ""

files=(
    "backend/Dockerfile"
    "backend/.dockerignore"
    "frontend/Dockerfile"
    "frontend/nginx.conf"
    "frontend/index.html"
    "k8s/backend-deployment.yaml"
    "k8s/backend-service.yaml"
    "k8s/frontend-deployment.yaml"
    "k8s/frontend-service.yaml"
    "k8s/configmap.yaml"
    "k8s/secret.yaml"
    "helm/todo-app/Chart.yaml"
    "helm/todo-app/values.yaml"
    "helm/todo-app/templates/_helpers.tpl"
    "helm/todo-app/templates/backend-deployment.yaml"
    "helm/todo-app/templates/backend-service.yaml"
    "helm/todo-app/templates/frontend-deployment.yaml"
    "helm/todo-app/templates/frontend-service.yaml"
    "helm/todo-app/templates/configmap.yaml"
    "helm/todo-app/templates/secret.yaml"
)

all_files_exist=true
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}✅ $file${NC}"
    else
        echo -e "${RED}❌ $file NOT FOUND${NC}"
        all_files_exist=false
    fi
done

# Check Minikube status
echo ""
echo "🎯 Checking Minikube Status..."
echo ""

if minikube status &> /dev/null; then
    echo -e "${GREEN}✅ Minikube is running${NC}"
    minikube status
else
    echo -e "${YELLOW}⚠️  Minikube is not running${NC}"
    echo "   Run: minikube start --cpus=4 --memory=8192"
fi

# Summary
echo ""
echo "📊 Summary"
echo "=========="

if $all_files_exist; then
    echo -e "${GREEN}✅ All required files are present${NC}"
else
    echo -e "${RED}❌ Some files are missing${NC}"
fi

echo ""
echo "🚀 Next Steps:"
echo "   1. If Minikube is not running: minikube start --cpus=4 --memory=8192"
echo "   2. Run deployment: ./deploy.sh"
echo "   3. Or deploy manually: see DEPLOYMENT.md"
echo ""
