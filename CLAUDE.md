# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a microservices application deployed to Kubernetes using kind (Kubernetes in Docker).

### Architecture

- **Frontend**: React monorepo managed with Turborepo
  - `frontend/apps/web`: Main Vite + React application
  - `frontend/packages/ui`: Shared UI component library
- **Backend**: Python monorepo managed with uv
  - `backend/services/api`: FastAPI REST API service
  - `backend/services/worker`: Celery background worker service
- **Infrastructure**: Kubernetes manifests for deployment
  - `infra/base/`: Base Kubernetes resources (Deployments, Services, Ingress)
  - `infra/kind/`: Kind-specific configuration with Kustomize

### Communication Flow

Frontend (Vite dev server) → Backend (FastAPI) via:
- Local development: Vite proxy at `/api` → `http://backend:8000`
- Kubernetes: Ingress routes `frontend.local` → frontend, `api.local` → backend

## Common Development Commands

### Frontend Development

```bash
# Install dependencies (from /frontend)
cd frontend
npm install

# Run development server with hot reload
npm run dev

# Build all packages
npm run build

# Run linting
npm run lint

# Run tests
npm run test

# Run specific app
cd apps/web && npm run dev
```

### Backend Development

```bash
# Install dependencies (requires uv package manager)
cd backend/services/api
uv pip install -e .

# Run FastAPI development server
uv run uvicorn main:app --reload --port 8000

# Run tests
cd ../..
pytest
```

### Kubernetes Deployment (Kind)

```bash
# Deploy everything to local kind cluster
./scripts/deploy.sh

# Destroy the kind cluster
./scripts/destroy.sh

# Check pod status
kubectl get pods -n microservices

# View logs
kubectl logs -n microservices -l app=frontend
kubectl logs -n microservices -l app=backend

# Port forward to local
kubectl port-forward -n microservices svc/frontend 3000:80
kubectl port-forward -n microservices svc/backend 8000:8000
```

## Code Organization

### Frontend Monorepo Structure

- `frontend/package.json`: Root workspace configuration
- `frontend/turbo.json`: Turborepo task orchestration
- `frontend/apps/web/`: Main React app with Vite
  - `src/App.tsx`: Main application component
  - `src/main.tsx`: Application entry point
  - `vite.config.ts`: Vite configuration with API proxy
- `frontend/packages/ui/`: Shared React components
  - `src/Button.tsx`: Example reusable button component

### Backend Monorepo Structure

- `backend/pyproject.toml`: Workspace configuration with uv
- `backend/services/api/`: FastAPI service
  - `main.py`: FastAPI application with `/api/hello` endpoint
- `backend/services/worker/`: Celery background worker
  - `worker.py`: Celery tasks and configuration

### Infrastructure Structure

- `infra/kind/cluster.yaml`: Kind cluster config with port mappings
- `infra/base/namespace.yaml`: Kubernetes namespace
- `infra/base/frontend-deployment.yaml`: Frontend deployment + service
- `infra/base/backend-deployment.yaml`: Backend deployment + service
- `infra/base/ingress.yaml`: NGINX Ingress routing configuration
- `infra/kind/kustomization.yaml`: Kustomization for deployment

## Testing

### Frontend Tests

Uses Vitest. Test files should be co-located with source files as `*.test.tsx`.

```bash
cd frontend
npm run test
```

### Backend Tests

Uses pytest with async support. Test files are in `services/*/tests/`.

```bash
cd backend
pytest
pytest -v  # verbose output
pytest services/api/tests/  # specific service tests
```

## Docker Images

Dockerfiles are located at:
- `frontend/Dockerfile`: Multi-stage build for React app
- `backend/Dockerfile`: Multi-stage build using uv for dependency management

Images are tagged as `frontend:latest` and `backend:latest` for kind deployment.
