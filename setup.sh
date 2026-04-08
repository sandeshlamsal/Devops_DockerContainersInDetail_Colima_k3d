#!/usr/bin/env bash
set -e

echo "==> Installing dependencies..."
brew install colima docker k3d kubectl

echo "==> Starting Colima..."
colima start --cpu 2 --memory 4 --disk 20

echo "==> Creating k3d cluster..."
k3d cluster create local-cluster \
  --agents 2 \
  --port "8080:80@loadbalancer"

echo "==> Verifying cluster..."
kubectl cluster-info
kubectl get nodes

echo "==> Deploying multi-container pod..."
kubectl apply -f multi-container-pod.yaml

echo "==> Waiting for pod to be ready..."
kubectl wait --for=condition=Ready pod/my-pod --timeout=60s

echo "==> Pod status:"
kubectl get pods

echo ""
echo "Done! Useful commands:"
echo "  kubectl logs my-pod -c main-app"
echo "  kubectl logs my-pod -c sidecar"
echo "  kubectl exec -it my-pod -c main-app -- sh"
