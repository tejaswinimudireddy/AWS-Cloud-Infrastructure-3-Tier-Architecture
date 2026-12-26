#!/bin/bash

set -e

echo "Building Frontend Docker Image..."
docker build -t three-tier-frontend:latest ./frontend

echo "Building Backend Docker Image..."
docker build -t three-tier-backend:latest ./backend

echo "Docker images built successfully!"

echo "Available Images:"
docker images
