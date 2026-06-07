#!/bin/bash

# Este script elimina el namespace 'actividad-grupal' y todos los recursos asociados en Kubernetes.

# Eliminar el namespace
echo "Eliminando el namespace 'actividad-grupal' y todos sus recursos..."
kubectl delete namespace actividad-grupal

echo "El namespace 'actividad-grupal' ha sido eliminado."
