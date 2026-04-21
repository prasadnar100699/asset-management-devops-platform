# Global variables for all environments
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "asset-app"
}

variable "environment" {
  description = "Environment (dev/staging/prod)"
  type        = string
}