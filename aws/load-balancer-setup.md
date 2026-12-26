# AWS Load Balancer Controller Setup

The AWS Load Balancer Controller manages AWS Elastic Load Balancers for Kubernetes applications running on Amazon EKS.

## 1. Update Kubeconfig

```bash
aws eks update-kubeconfig \
  --region us-east-1 \
  --name three-tier-cluster
