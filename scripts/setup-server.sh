#!/bin/bash

echo "Updating Server"

sudo apt update -y

echo "Installing Git"

sudo apt install git -y

echo "Installing Docker"

sudo apt install docker.io -y

sudo systemctl start docker
sudo systemctl enable docker

sudo usermod -aG docker ubuntu

echo "Installing Kubectl"

curl -LO "https://dl.k8s.io/release/$(curl -L -s \
https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

chmod +x kubectl

sudo mv kubectl /usr/local/bin/

echo "Installing Minikube"

curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64

sudo install minikube-linux-amd64 \
/usr/local/bin/minikube

echo "Starting Minikube"

minikube start --driver=docker

echo "Completed"