# lee

Microservices application with React frontend and Python backend, deployable to Kubernetes using kind.

## Architecture

```
lee/
├── frontend/           # React + Turborepo monorepo
│   ├── apps/web/       # Main Vite + React application
│   └── packages/ui/    # Shared UI component library
├── backend/            # Python monorepo with uv
│   ├── services/api/   # FastAPI REST API service
│   └── services/worker/# Celery background worker
├── infra/              # Kubernetes configuration
│   ├── base/           # Base K8s resources
│   └── kind/           # Kind cluster config
└── scripts/            # Deployment scripts
```

## Quick Start

### Prerequisites

- [kind](https://kind.sigs.k8s.io/) (Kubernetes in Docker)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Docker](https://www.docker.com/)
- [Node.js](https://nodejs.org/) 20+
- [Python](https://www.python.org/) 3.11+
- [uv](https://github.com/astral-sh/uv) (Python package manager)

### Deploy to Kubernetes

```bash
./scripts/deploy.sh
```

This will:
1. Build Docker images for frontend and backend
2. Create a kind cluster
3. Deploy all services with NGINX ingress

Add to `/etc/hosts`:
```
127.0.0.1 frontend.local api.local
```

Access:
- Frontend: http://frontend.local
- Backend API: http://api.local

### Local Development

**Frontend:**
```bash
cd frontend
npm install
npm run dev
```

**Backend:**
```bash
cd backend/services/api
uv pip install -e .
uv run uvicorn main:app --reload
```

## Testing

```bash
# Frontend tests
cd frontend && npm test

# Backend tests
cd backend && pytest
```

## Cleanup

```bash
./scripts/destroy.sh
```