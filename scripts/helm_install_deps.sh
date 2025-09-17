#!/usr/bin/env bash
set -euo pipefail
NS=retail
kubectl apply -f k8s/namespaces.yaml
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update
helm upgrade --install redis bitnami/redis -n $NS
helm upgrade --install rabbitmq bitnami/rabbitmq -n $NS
helm upgrade --install mysql bitnami/mysql -n $NS
helm upgrade --install postgres bitnami/postgresql -n $NS
kubectl apply -n $NS -f k8s/deps/dynamodb-local.yaml