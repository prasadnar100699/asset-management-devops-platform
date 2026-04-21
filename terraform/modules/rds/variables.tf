# RDS module variables
variable "project_name" {
  type        = string
  description = "Name of the project"
}

variable "environment" {
  type        = string
  description = "Environment name (dev, staging, prod)"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where RDS will be deployed"
}

variable "private_subnets" {
  type        = list(string)
  description = "List of private subnet IDs for RDS"
}

variable "ecs_sg_id" {
  type        = string
  description = "ECS security group ID to allow DB access"
}

variable "db_name" {
  type        = string
  description = "Name of the database"
  default     = "assetapp"
}

variable "db_username" {
  type        = string
  description = "Database username"
  default     = "admin"
}