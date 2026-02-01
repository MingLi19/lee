#!/bin/bash
set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

echo -e "${RED}=== Destroying Microservices Cluster ===${NC}"

# Check if kind is installed
if ! command -v kind &> /dev/null; then
    echo -e "${RED}Error: kind is not installed${NC}"
    exit 1
fi

# Delete the cluster
if kind get clusters | grep -q "^microservices$"; then
    echo "Deleting kind cluster 'microservices'..."
    kind delete cluster --name microservices
    echo -e "${GREEN}Cluster deleted successfully${NC}"
else
    echo "Kind cluster 'microservices' does not exist"
fi
