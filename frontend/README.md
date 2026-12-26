# Frontend – React Application

## Overview

The frontend layer provides the user interface for the AWS Three-Tier Application.

It is developed using React and packaged as a Docker container for deployment on Amazon EKS.

## Technologies Used

- React.js
- Node.js
- Docker
- Nginx
- Kubernetes
- Amazon ECR

## Docker Configuration

The `Dockerfile` uses a multi-stage build:

1. Uses Node.js to install dependencies and build the React application.
2. Uses Nginx to serve the production build.
3. Exposes port 80 for incoming traffic.

## Build Docker Image

```bash
docker build -t three-tier-frontend:latest .
```

## Run Docker Container

```bash
docker run -d -p 8080:80 three-tier-frontend:latest
```

Open `http://localhost:8080` in your browser.

## Kubernetes Deployment

The frontend is deployed using:

- `frontend-deployment.yaml`
- `frontend-service.yaml`

The Kubernetes Service exposes the frontend internally on port 80.

## Note

Add your actual React source code, `package.json`, and dependencies before building the Docker image.
