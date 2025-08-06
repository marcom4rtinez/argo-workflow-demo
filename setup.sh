#!/bin/bash


echo "################### Installing ArgoCD and Argo Workflows ########################"


kind create cluster
kubectl create namespace argo
kubectl apply -n argo -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl apply -n argo -f https://github.com/argoproj/argo-workflows/releases/download/v3.7.0/install.yaml

# ArgoCD
kubectl port-forward svc/argocd-server -n argo 8080:443 &
kubectl get secret argocd-initial-admin-secret -n argo -o jsonpath={.data.password} | base64 -d

# Argo Workflow
kubectl -n argo port-forward service/argo-server 2746:2746