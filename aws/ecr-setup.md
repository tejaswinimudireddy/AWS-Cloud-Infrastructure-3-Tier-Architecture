# Amazon ECR Setup

Amazon Elastic Container Registry (ECR) is used to store and manage Docker images.

## 1. Create Frontend Repository

```bash
aws ecr create-repository \
  --repository-name three-tier-frontend \
  --region us-east-1
