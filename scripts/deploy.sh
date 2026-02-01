#!/bin/bash
set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Microservices Deployment Script ===${NC}"

# Check if kind is installed
if ! command -v kind &> /dev/null; then
    echo -e "${RED}Error: kind is not installed${NC}"
    echo "Please install kind from https://kind.sigs.k8s.io/"
    exit 1
fi

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null; then
    echo -e "${RED}Error: kubectl is not installed${NC}"
    echo "Please install kubectl from https://kubernetes.io/docs/tasks/tools/"
    exit 1
fi

# Check if docker is installed
if ! command -v docker &> /dev/null; then
    echo -e "${RED}Error: docker is not installed${NC}"
    exit 1
fi

# Build Docker images
echo -e "${YELLOW}Building Docker images...${NC}"
docker build -t frontend:latest -f frontend/Dockerfile frontend/
docker build -t backend:latest -f backend/Dockerfile backend/

# Create kind cluster if it doesn't exist
if kind get clusters | grep -q "^microservices$"; then
    echo -e "${YELLOW}Kind cluster 'microservices' already exists. Skipping creation.${NC}"
else
    echo -e "${YELLOW}Creating kind cluster...${NC}"
    kind create cluster --config infra/kind/cluster.yaml
fi

# Load images into kind cluster
echo -e "${YELLOW}Loading images into kind cluster...${NC}"
kind load docker-image frontend:latest --name microservices
kind load docker-image backend:latest --name microservices

# Install NGINX Ingress Controller
echo -e "${YELLOW}Ensuring NGINX Ingress Controller is installed...${NC}"
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

# Wait for ingress controller to be ready
echo -e "${YELLOW}Waiting for ingress controller to be ready...${NC}"
kubectl wait --namespace ingress-nginx \
    --for=condition=ready pod \
    --selector=app.kubernetes.io/component=controller \
    --timeout=90s

# Apply Kubernetes manifests
echo -e "${YELLOW}Applying Kubernetes manifests...${NC}"
kubectl apply -k infra/kind/

# Wait for deployments to be ready
echo -e "${YELLOW}Waiting for deployments to be ready...${NC}"
kubectl wait --namespace microservices \
    --for=condition=available deployment \
    --selector=app=frontend \
    --timeout=90s

kubectl wait --namespace microservices \
    --for=condition=available deployment \
    --selector=app=backend \
    --timeout=90s

echo -e "${GREEN}=== Deployment Complete ===${NC}"
echo ""
echo "Services are now available:"
echo "  Frontend: http://frontend.local"
echo "  Backend API: http://api.local"
echo ""
echo "Note: Add 'frontend.local' and 'api.local' to your /etc/hosts file:"
echo "  127.0.0.1 frontend.local api.local"
echo ""
echo "Useful commands:"
echo "  kubectl get pods -n microservices"
echo "  kubectl get svc -n microservices"
echo "  kubectl logs -n microservices -l app=frontend"
echo "  kubectl logs -n microservices -l app=backend"
