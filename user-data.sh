#!/bin/bash

# Update packages
apt update -y

# Install required tools
apt install -y git curl wget unzip docker.io

# Start Docker
systemctl enable docker
systemctl start docker

# Add ubuntu user to docker group
usermod -aG docker ubuntu

# Install kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

chmod +x kubectl
mv kubectl /usr/local/bin/

# Install Minikube
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64

install minikube-linux-amd64 /usr/local/bin/minikube

# Wait for Docker
sleep 30

# Start Minikube
su - ubuntu -c "minikube start --driver=docker"

# Wait for Kubernetes
sleep 60

# Clone repository
su - ubuntu -c "git clone https://github.com/chennaiahjogi88/sre-academy.git"

# Deploy application
su - ubuntu -c 'cd /home/ubuntu/sre-academy/app/k8s && sh ./minikube.sh deploy'