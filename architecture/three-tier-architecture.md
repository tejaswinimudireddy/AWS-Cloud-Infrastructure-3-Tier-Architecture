# AWS Three-Tier Application Architecture

This project follows a three-tier architecture:

## 1. Presentation Layer (Frontend)
- Provides the user interface.
- Allows users to interact with the application.
- Runs as a container deployed on Kubernetes.

## 2. Logic Layer (Backend)
- Processes user requests.
- Handles application logic.
- Communicates with the data layer.

## 3. Data Layer (Database)
- Stores and retrieves application data.
- Manages the information required by the application.

## Architecture Flow

```mermaid
flowchart TD
    A[User] --> B[AWS Application Load Balancer]
    B --> C[Frontend - Presentation Layer]
    C --> D[Backend - Logic Layer]
    D --> E[Database - Data Layer]
