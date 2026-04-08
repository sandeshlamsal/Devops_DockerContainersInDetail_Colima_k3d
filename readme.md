# Multi-Container Pod on Local Kubernetes Cluster

Run a Kubernetes pod with multiple containers on your local machine using **Colima** and **k3d**.

## Stack

- **Colima** — lightweight Docker daemon for macOS (no Docker Desktop needed)
- **k3d** — k3s Kubernetes cluster running inside Docker
- **kubectl** — Kubernetes CLI

## Quick Start

```bash
./setup.sh
```

## Manual Setup

### 1. Install Dependencies

```bash
brew install colima docker k3d kubectl
```

### 2. Start Colima

```bash
colima start --cpu 2 --memory 4 --disk 20
```

### 3. Create k3d Cluster

```bash
k3d cluster create local-cluster \
  --agents 2 \
  --port "8080:80@loadbalancer"
```

### 4. Deploy the Pod

```bash
kubectl apply -f multi-container-pod.yaml
```

## Pod Structure

| Container | Image | Role |
|-----------|-------|------|
| `main-app` | nginx:alpine | Serves HTTP on port 80 |
| `sidecar` | busybox | Logs a message every 5 seconds |

## Useful Commands

```bash
# Check pod status
kubectl get pods

# Logs per container
kubectl logs my-pod -c main-app
kubectl logs my-pod -c sidecar

# Shell into a container
kubectl exec -it my-pod -c main-app -- sh
```

## Teardown

```bash
k3d cluster delete local-cluster
colima stop
```
