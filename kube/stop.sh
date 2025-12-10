#!/bin/bash
set -e
kubectl delete -f configs/ -n blog-app
kubectl delete -f deployments/ -n blog-app
kubectl delete -f services/ -n blog-app
kubectl delete -f statefullsets/ -n blog-app
kubectl delete namespace blog-app