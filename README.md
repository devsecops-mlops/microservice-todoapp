# microservice-todoapp
📝 Microservice Todo Application (AKS + Terraform)
📌 Overview

This project is a Microservice-based Todo Application built using a cloud-native architecture and deployed on Azure Kubernetes Service (AKS).

The application consists of a JavaScript-based UI and multiple Python-based backend microservices, each responsible for a single Todo operation.
All Azure infrastructure is provisioned using Terraform.

🏗️ Architecture
Application Components
🖥️ Frontend

MicroTodoUI

Technology: JavaScript

Provides a user interface to manage Todo tasks

Communicates with backend microservices via REST APIs

⚙️ Backend Microservices (Python)
Microservice	Responsibility
AddTaskTodoMicroservice	Add new Todo tasks
GetTasksTodoMicroservice	Retrieve Todo tasks
DeleteTaskTodoMicroservice	Delete Todo tasks

Each microservice:

Is independently deployable

Runs in its own Docker container

Exposes RESTful APIs

Is deployed as a Kubernetes service in AKS

☁️ Cloud Infrastructure (Terraform)

All infrastructure is managed using Terraform (Infrastructure as Code).

Azure Resources

Azure Resource Group

Azure Kubernetes Service (AKS)

Azure Container Registry (ACR)

Networking & Role Assignments

Terraform enables:

Automated infrastructure provisioning

Consistent environments

Easy scaling and teardown

📂 Project Structure
microservice-todo-app/
│
├── ui/
│   └── MicroTodoUI/
│       ├── src/
│       ├── Dockerfile
│       └── package.json
│
├── microservices/
│   ├── AddTaskTodoMicroservice/
│   │   ├── app.py
│   │   └── Dockerfile
│   │
│   ├── GetTasksTodoMicroservice/
│   │   ├── app.py
│   │   └── Dockerfile
│   │
│   └── DeleteTaskTodoMicroservice/
│       ├── app.py
│       └── Dockerfile
│
├── k8s/
│   ├── ui-deployment.yaml
│   ├── add-task-deployment.yaml
│   ├── get-task-deployment.yaml
│   └── delete-task-deployment.yaml
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── providers.tf
│
├── README.md
└── .gitignore

🚀 Deployment Workflow

Provision Azure Infrastructure

Create Resource Group

Create AKS Cluster

Create Azure Container Registry

Attach ACR to AKS

Build & Push Docker Images

Build images for UI and each microservice

Push images to ACR

Deploy to AKS

Apply Kubernetes manifests

Expose services using LoadBalancer or Ingress

🛠️ Technologies Used
Frontend

JavaScript

HTML / CSS

REST API integration

Backend

Python (Flask / FastAPI)

REST APIs

DevOps & Cloud

Docker

Kubernetes (AKS)

Terraform

Azure Container Registry (ACR)

📦 Prerequisites

Ensure the following tools are installed:

Azure CLI

Terraform

Docker

kubectl

Git

🔧 Terraform Usage
terraform init
terraform plan
terraform apply


To destroy the infrastructure:

terraform destroy

🌐 API Endpoints (Example)
Add Task
POST /todo/add

Get Tasks
GET /todo/get

Delete Task
DELETE /todo/delete/{taskId}

🔄 Communication Flow

User interacts with MicroTodoUI

UI sends HTTP requests to backend services

Each microservice processes the request independently

Response is returned to the UI

📈 Future Improvements

Update Task Microservice

Centralized API Gateway / Ingress

Persistent database (Azure SQL / Cosmos DB)

Authentication & Authorization

CI/CD using GitHub Actions or Azure DevOps

Monitoring with Prometheus & Grafana



📄 License

This project is licensed under the MIT License.
