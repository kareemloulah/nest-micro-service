#!/bin/bash
set -e
kubectl create namespace blog-app
kubectl apply -f configs/ -n blog-app
kubectl apply -f deployments/ -n blog-app
kubectl apply -f services/ -n blog-app
kubectl apply -f statefullsets/ -n blog-app