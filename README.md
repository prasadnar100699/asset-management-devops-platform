# 🚀 Asset Management Application (Cloud-Native DevOps Project)

A production-style fullstack application built with **Laravel + React**, deployed using **Docker, Terraform, and CI/CD pipelines**.

This project demonstrates how modern applications are built, containerized, and prepared for cloud deployment using AWS architecture.

---

# 🧠 🏗️ Architecture Overview

```plaintext
Frontend (React + Vite)
        ↓
   S3 (Static Hosting)
        ↓
 CloudFront (CDN)
        ↓
User Requests
        ↓
Application Load Balancer (ALB)
        ↓
ECS Fargate (Laravel API)
        ↓
MySQL Database (RDS)
```

---

# ⚙️ Tech Stack

## 🖥️ Backend

* Laravel 10 (PHP 8.2)
* REST API
* MySQL

## 🌐 Frontend

* React 18 + TypeScript
* Vite
* TanStack Query
* MUI Joy UI

## 🐳 DevOps & Cloud

* Docker (multi-stage builds)
* AWS ECS (Fargate)
* AWS ECR (container registry)
* AWS S3 + CloudFront (frontend hosting)
* AWS ALB (load balancing)
* Terraform (Infrastructure as Code)
* GitHub Actions (CI/CD)

---

# 🔁 CI/CD Pipeline (GitHub Actions)

This project includes production-style CI/CD pipelines:

### 🟦 Backend Pipeline

* Build Docker image
* Tag image using commit SHA
* Simulate push to AWS ECR
* Simulate ECS deployment

### 🟨 Frontend Pipeline

* Install dependencies
* Build React app
* Simulate S3 upload
* Simulate CloudFront cache invalidation

### 🟩 Terraform Pipeline

* terraform init
* terraform validate
* terraform plan (dry run)

---

# 🧱 Infrastructure (Terraform)

Modular Terraform structure:

```plaintext
terraform/
├── environments/
│   ├── dev/
│   ├── staging/
│   └── prod/
├── modules/
│   ├── vpc
│   ├── ecs
│   ├── ecr
│   ├── alb
│   ├── iam
│   ├── rds
│   ├── s3
│   └── cloudfront
```

Features:

* VPC with public/private subnets
* ECS Fargate for backend
* ALB for traffic routing
* IAM roles & security groups
* RDS (MySQL)
* Secrets Manager (for DB credentials)

---

# 🐳 Docker Setup

### Backend

* PHP-FPM + Nginx
* Multi-stage optimized build

### Frontend

* Build using Node
* Served via Nginx

---

# 🧪 Run Locally

## Backend

```bash
cd api
docker compose up -d
```

---

## Frontend

```bash
cd web-client
npm install
npm run dev
```

---

# 📦 Project Structure

```plaintext
api/           → Laravel backend
web-client/    → React frontend
terraform/     → Infrastructure as Code
.github/       → CI/CD pipelines
```

---

# 💬 Key DevOps Concepts Demonstrated

* Infrastructure as Code (Terraform)
* Containerization (Docker)
* CI/CD pipelines (GitHub Actions)
* Rolling deployments (ECS)
* Load balancing (ALB)
* Environment-based configuration
* Modular infrastructure design

---