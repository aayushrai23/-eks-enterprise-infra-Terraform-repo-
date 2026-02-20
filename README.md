# -eks-enterprise-infra-Terraform-repo-

.

🚀 EKS Enterprise Infrastructure (Terraform)

Production-grade Amazon EKS infrastructure built using Terraform with an enterprise modular architecture.

This repository represents the Day-1 infrastructure layer of the platform.

🏗 Architecture Overview
AWS (ap-south-1)
│
├── VPC (10.0.0.0/16)
│   ├── Public Subnets
│   │    ├── Internet Gateway
│   │    └── NAT Gateways
│   │
│   └── Private Subnets
│        └── EKS Worker Nodes
│
└── Amazon EKS Cluster
     ├── Managed Node Group
     ├── OIDC Provider
     └── IRSA Support
📂 Repository Structure
ex-duck
│
├── modules/                  # Reusable Terraform modules
│   ├── vpc/
│   └── eks/
│
├── live/
│   └── prod/                 # Environment-specific configuration
│       ├── networking/
│       └── eks/
│
├── .gitignore
└── README.md
🧱 Infrastructure Components
✅ Networking

Custom VPC

Public & Private Subnets

Internet Gateway

NAT Gateways

Route Tables

Kubernetes subnet tagging

High availability across AZs

✅ Amazon EKS

Kubernetes v1.29

Managed Node Group

Auto Scaling configuration

Private worker nodes

Secure cluster endpoint

✅ IAM & Security

IAM Access Entry for cluster authentication

OIDC Provider enabled

IRSA (IAM Roles for Service Accounts)

Least-privilege IAM policies

No static AWS credentials in cluster

✅ Remote State

S3 backend

State locking enabled

Environment isolation supported

🚀 Deployment Instructions
1️⃣ Deploy Networking
cd live/prod/networking
terraform init
terraform apply

This provisions:

VPC

Subnets

NAT Gateways

Internet Gateway

2️⃣ Deploy EKS
cd ../ex 
terraform init 
terraform apply

This provisions:

EKS Cluster

Managed Node Group

OIDC Provider

IAM access configuration

3️⃣ Configure kubectl
aws eks update-kubeconfig \
  --region ap-south-1 \
  --name prod-eks

Verify:

kubectl get nodes
🔐 Security Model
Layer	Security Approach
Cluster Access	IAM Access Entry
AWS Permissions	IRSA
Worker Nodes	Private Subnets
State Management	Remote S3 backend
Credentials	No hardcoded secrets
🧠 Design Principles

Infrastructure as Code (IaC)

Modular Terraform architecture

Environment separation

Least privilege IAM

Production-ready networking

Separation of infrastructure and platform layers

📊 Features Implemented
Feature	Status
Custom VPC	✅
Public & Private Subnets	✅
NAT Gateway	✅
EKS Cluster	✅
Managed Node Group	✅
OIDC	✅
IRSA	✅
Remote Backend	✅
📈 Future Enhancements

Multi-environment support (dev/stage/prod)

Private EKS endpoints

KMS encryption customization

Cluster Autoscaler

Terraform Cloud integration

VPC Flow Logs

🎯 What This Project Demonstrates

Enterprise Terraform structure

Amazon EKS provisioning

AWS networking architecture

IAM best practices

IRSA implementation

Production debugging experience


