#!/bin/bash

# Este script despliega una aplicación en Kubernetes con un PersistentVolume.

echo "Nota: No olvides descomentar las lineas que vienen indicadas en el archivo deployment-mongo.yaml y comentar las de persistent tipo node (
    # estas son las lineas para el PersistentVolumeClaim
        - name: storage
           persistentVolumeClaim:
             claimName: mongo-pvc

)"

# Apuntar al clúster de EKS
echo "apuntando a  el clúster de EKS..."
aws eks update-kubeconfig --name actividad-grupal --region us-east-1

# Crear el namespace
echo "Creando namespace 'actividad-grupal'..."
kubectl create namespace actividad-grupal

# Configurar el contexto para usar el namespace
echo "Configurando el contexto para usar el namespace 'actividad-grupal'..."
kubectl config set-context --current --namespace=actividad-grupal

## instalar los drivers para la creacion del PVC
kubectl apply -k "github.com/kubernetes-sigs/aws-ebs-csi-driver/deploy/kubernetes/overlays/stable/?ref=release-1.29"

# Desplegar los recursos de Kubernetes
echo "Desplegando StorageClass..."
kubectl apply -f storageclass.yaml

echo "Desplegando PersistentVolumeClaim para MongoDB..."
kubectl apply -f mongo-pvc.yaml

echo "Desplegando MongoDB Deployment..."
kubectl apply -f deployment-mongo.yaml

echo "Desplegando MongoDB Service..."
kubectl apply -f service-mongodb.yaml

echo "Desplegando aplicación AppNode Deployment..."
kubectl apply -f deployment-appnode.yaml

echo "Desplegando aplicación AppNode Service..."
kubectl apply -f service-appnode.yaml

echo "Despliegue completo."
