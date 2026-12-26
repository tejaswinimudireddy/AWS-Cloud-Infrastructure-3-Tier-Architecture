
# AWS Three-Tier Application Deployment on Kubernetes

## Project Overview
Designed and deployed a cloud-native three-tier application architecture on AWS using Amazon EKS and Kubernetes. The project separates the application into presentation, application logic, and database layers for better scalability, availability, and maintainability.

## Technologies Used
AWS EC2, IAM, Amazon EKS, Amazon ECR, Docker, Kubernetes, Helm, AWS Application Load Balancer, Ingress.

## Key Implementation
- Set up AWS infrastructure and configured IAM permissions.
- Created an Amazon EKS cluster to manage Kubernetes workloads.
- Built and containerized frontend and backend application images using Docker.
- Pushed container images to Amazon ECR.
- Deployed application components using Kubernetes Deployments and Services.
- Configured AWS Load Balancer Controller and Ingress for external application access.

## Project Outcome
Implemented a cloud-native deployment architecture using AWS and Kubernetes, demonstrating containerization, orchestration, and cloud infrastructure management.
# AWS Three-Tier Application Deployment on Kubernetes

## Project Overview

This project demonstrates a three-tier application deployment architecture on AWS using Amazon EKS, Docker, Kubernetes, Amazon ECR, and AWS Application Load Balancer.

The application is organized into three layers:

- **Presentation Layer:** React frontend application.
- **Logic Layer:** Python backend application.
- **Data Layer:** Database layer for application data.

## Architecture

```text
                 Users
                   |
                   v
        AWS Application Load Balancer
                   |
                   v
          Kubernetes Ingress
                   |
          +--------+--------+
          |                 |
          v                 v
       Frontend           Backend
       (React)            (Python)
          |                 |
          +--------+--------+
                   |
                   v
                Database
```

## Technologies Used

| Category | Technologies |
|---|---|
| Cloud | AWS EC2, IAM, Amazon EKS |
| Containers | Docker |
| Container Registry | Amazon ECR |
| Orchestration | Kubernetes |
| Frontend | React, Node.js |
| Backend | Python |
| Traffic Management | AWS ALB, Ingress |
| Package Management | Helm |

## Repository Structure

```text
aws-three-tier-application-kubernetes/
│
├── README.md
├── architecture/
│   └── three-tier-architecture.md
├── frontend/
│   └── Dockerfile
├── backend/
│   └── Dockerfile
├── kubernetes/
│   ├── namespace.yaml
│   ├── frontend-deployment.yaml
│   ├── frontend-service.yaml
│   ├── backend-deployment.yaml
│   ├── backend-service.yaml
│   └── ingress.yaml
├── aws/
│   ├── eks-setup.md
│   ├── ecr-setup.md
│   └── load-balancer-setup.md
└── scripts/
    ├── build-images.sh
    ├── push-images.sh
    └── deploy.sh
```

## Implementation Steps

1. Configure AWS CLI and IAM permissions.
2. Create an Amazon EKS cluster.
3. Build frontend and backend Docker images.
4. Create Amazon ECR repositories.
5. Push Docker images to ECR.
6. Deploy frontend and backend using Kubernetes.
7. Configure Kubernetes Services.
8. Install AWS Load Balancer Controller.
9. Configure Ingress to route application traffic.

## Key Features

- Three-tier application architecture.
- Containerized frontend and backend.
- Kubernetes-based application deployment.
- Amazon ECR image management.
- AWS Application Load Balancer integration.
- Automated build, push, and deployment scripts.

## Learning Outcomes

- AWS cloud infrastructure fundamentals.
- Docker image creation and management.
- Kubernetes Deployments, Services, and Ingress.
- Amazon EKS and ECR integration.
- Application traffic routing through AWS ALB.

## Important Note

This repository provides configuration files and deployment instructions. Actual deployment requires application source code, database configuration, valid ECR image URIs, AWS permissions, and a configured EKS environment.
