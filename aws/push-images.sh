#!/bin/bash

set -e

# AWS configuration
AWS_REGION="us-east-1"
AWS_ACCOUNT_ID="YOUR_ACCOUNT_ID"

# ECR repositories
FRONTEND_REPO="three-tier-frontend"
BACKEND_REPO="three-tier-backend"

ECR_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

echo "Logging in to Amazon ECR..."

aws ecr get-login-password --region "$AWS_REGION" | \
docker login --username AWS --password-stdin "$ECR_URI"

echo "Tagging Docker images..."

docker tag three-tier-frontend:latest \
"$ECR_URI/$FRONTEND_REPO:latest"

docker tag three-tier-backend:latest \
"$ECR_URI/$BACKEND_REPO:latest"

echo "Pushing frontend image..."
docker push "$ECR_URI/$FRONTEND_REPO:latest"

echo "Pushing backend image..."
docker push "$ECR_URI/$BACKEND_REPO:latest"

echo "Images pushed successfully!"
