#!/bin/bash

# Este script despliega una aplicación en Kubernetes con persistencia a nivel del nodo para la base de datos MongoDB.

echo "Nota: No olvides descomentar las lineas que vienen indicadas en el archivo deployment-mogo.yaml y comentar las relacionadas de persistentVolume (
      # estas son las lineas para el Persistent a nivel nodo
        - name: storage
          hostPath:
            path: /data/mongo # ruta para el nodo de Kubernetes 
            type: DirectoryOrCreate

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
echo "Desplegando MongoDB Deployment..."
kubectl apply -f deployment-mongo.yaml

echo "Desplegando MongoDB Service..."
kubectl apply -f service-mongodb.yaml

echo "Desplegando aplicación AppNode Deployment..."
kubectl apply -f deployment-appnode.yaml

echo "Desplegando aplicación AppNode Service..."
kubectl apply -f service-appnode.yaml

echo "Despliegue completo con persistencia a nivel del nodo."
