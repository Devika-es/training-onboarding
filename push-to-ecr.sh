#!/bin/bash

set -e

# Navigate to application directory
# echo "Navigating to Training-Onboarding..."
# cd Training-Onboarding

# AWS Configuration
ACCOUNT_ID="871469328841"
REGION="us-east-1"
REPOSITORY_NAME="training-app"
IMAGE_TAG="1.0"

ECR_URL="$ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com"

echo "=================================="
echo "Creating AWS ECR Repository..."
echo "=================================="

# Create ECR repository if it doesn't exist
aws ecr describe-repositories \
    --repository-names $REPOSITORY_NAME \
    --region $REGION > /dev/null 2>&1 || \
aws ecr create-repository \
    --repository-name $REPOSITORY_NAME \
    --region $REGION

echo "=================================="
echo "Logging into AWS ECR..."
echo "=================================="

# Authenticate Docker with ECR
aws ecr get-login-password --region $REGION | \
docker login --username AWS --password-stdin $ECR_URL

echo "=================================="
echo "Building Docker Image..."
echo "=================================="

# Build Docker image
docker build -t $REPOSITORY_NAME:$IMAGE_TAG .

echo "=================================="
echo "Tagging Docker Image..."
echo "=================================="

# Tag Docker image
docker tag $REPOSITORY_NAME:$IMAGE_TAG \
$ECR_URL/$REPOSITORY_NAME:$IMAGE_TAG

echo "=================================="
echo "Pushing Docker Image to ECR..."
echo "=================================="

# Push image to ECR
docker push $ECR_URL/$REPOSITORY_NAME:$IMAGE_TAG

echo "=================================="
echo "Docker Image Pushed Successfully!"
echo "=================================="

echo "Image URL:"
echo "$ECR_URL/$REPOSITORY_NAME:$IMAGE_TAG"