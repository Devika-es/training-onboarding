#!/bin/bash
 
set -e
 
echo "=================================="
echo "Installing eksctl..."
echo "=================================="
 
# Download eksctl
curl -sLO https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_Linux_amd64.tar.gz
 
# Check downloaded file
ls -lh eksctl_Linux_amd64.tar.gz
 
# Extract eksctl
tar -xzf eksctl_Linux_amd64.tar.gz
 
# Install eksctl
sudo install -m 0755 eksctl /usr/local/bin/eksctl
 
# Verify installation
eksctl version
 
echo "=================================="
echo "Creating AWS EKS Cluster..."
echo "=================================="
 
# Cluster configuration
CLUSTER_NAME="training-eks"
REGION="us-east-1"
NODEGROUP_NAME="training-nodes"
NODE_TYPE="t2.medium"
NODES=2
 
# Create EKS cluster
eksctl create cluster \
    --name "$CLUSTER_NAME" \
    --region "$REGION" \
    --nodegroup-name "$NODEGROUP_NAME" \
    --node-type "$NODE_TYPE" \
    --nodes "$NODES" \
    --managed
 
echo "=================================="
echo "EKS Cluster Created Successfully!"
echo "=================================="
