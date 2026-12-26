# Backend – Python Application

## Overview

The backend layer handles application logic and processes requests received from the frontend.

It uses Python and is packaged as a Docker container for deployment on Amazon EKS.

## Technologies Used

- Python 3.11
- Flask (if used by the application)
- Docker
- Kubernetes
- Amazon ECR

## Project Files

- `Dockerfile` – Builds the Python backend image.
- `app.py` – Main backend application.
- `requirements.txt` – Python dependencies.

## Build Docker Image

```bash
docker build -t three-tier-backend:latest .
```

## Run Docker Container

```bash
docker run -d -p 5000:5000 three-tier-backend:latest
```

## Kubernetes Deployment

The backend is deployed using:

- `backend-deployment.yaml`
- `backend-service.yaml`

The backend Service uses ClusterIP to allow internal communication within Kubernetes.

## Important

The Python application must listen on port 5000 and implement the API routes expected by the frontend.

Add your actual Python source code and dependencies before building the Docker image.
