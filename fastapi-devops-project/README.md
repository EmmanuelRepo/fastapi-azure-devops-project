# FastAPI Azure DevOps Project

A complete FastAPI application deployed on Azure Kubernetes Service (AKS) using Terraform for infrastructure provisioning.

## Architecture
- **FastAPI**: Python web framework
- **Docker**: Containerization
- **Azure Container Registry (ACR)**: Docker image storage
- **Azure Kubernetes Service (AKS)**: Container orchestration
- **Terraform**: Infrastructure as Code

## Deployment Status
✅ **Application URL**: http://20.88.167.83
✅ **Response**: `{"message":"Hello AZURE DEVOPS World"}`

## Infrastructure Components
- Resource Group: `fastapi-rg`
- Container Registry: `fastapiacrs.azurecr.io`
- AKS Cluster: `fastapi-aks`
- Load Balancer: External IP configured

## Local Development
```bash
# Activate virtual environment
source venv/bin/activate

# Run locally
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

## Deployment Commands
```bash
# Build and push Docker image
docker build -t fastapiacrs.azurecr.io/fastapi-app:latest .
docker push fastapiacrs.azurecr.io/fastapi-app:latest

# Deploy to Kubernetes
kubectl apply -f k8s/deployment.yaml
```
