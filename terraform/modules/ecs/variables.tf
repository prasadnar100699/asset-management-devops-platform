# -----------------------------
# Project & Environment
# -----------------------------
variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment (dev/staging/prod)"
  type        = string
}

# -----------------------------
# Docker Image (ECR)
# -----------------------------
variable "image_url" {
  description = "ECR image URL for the container"
  type        = string
}

# -----------------------------
# IAM Roles
# -----------------------------
variable "execution_role_arn" {
  description = "IAM role used by ECS to pull images and send logs"
  type        = string
}

variable "task_role_arn" {
  description = "IAM role used by the application inside container"
  type        = string
}

# -----------------------------
# Networking
# -----------------------------
variable "private_subnets" {
  description = "Private subnets where ECS tasks will run"
  type        = list(string)
}

variable "security_groups" {
  description = "Security groups attached to ECS tasks"
  type        = list(string)
}

# -----------------------------
# Load Balancer
# -----------------------------
variable "target_group_arn" {
  description = "ALB target group ARN to register ECS service"
  type        = string
}

# -----------------------------
# Container Config (optional but useful)
# -----------------------------
variable "container_port" {
  description = "Port exposed by container"
  type        = number
  default     = 9000
}

variable "cpu" {
  description = "CPU units for ECS task"
  type        = string
  default     = "256"
}

variable "memory" {
  description = "Memory for ECS task"
  type        = string
  default     = "512"
}

# -----------------------------
# Database Configuration
# -----------------------------
variable "db_host" {
  description = "Database host endpoint"
  type        = string
}

variable "db_port" {
  description = "Database port"
  type        = string
  default     = "3306"
}

variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_secret_arn" {
  description = "ARN of Secrets Manager secret containing DB credentials"
  type        = string
}

# -----------------------------
# AWS Region (for logging)
# -----------------------------
variable "aws_region" {
  description = "AWS region for CloudWatch logs"
  type        = string
}