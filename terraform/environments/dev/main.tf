# VPC module - Creates network infrastructure
module "vpc" {
  source = "../../modules/vpc"

  project_name = "asset-app"
  environment  = "dev"

  cidr_block = "10.0.0.0/16"

  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]
}

# ECR module - Container image registry
module "ecr" {
  source = "../../modules/ecr"

  project_name = "asset-app"
  environment  = "dev"
}

# ALB module - Application Load Balancer
module "alb" {
  source = "../../modules/alb"

  project_name  = "asset-app"
  environment   = "dev"
  vpc_id        = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  security_groups = [module.vpc.alb_sg_id]
}

# ECS module - Container orchestration service
module "ecs" {
  source = "../../modules/ecs"

  project_name       = "asset-app"
  environment        = "dev"
  image_url          = module.ecr.repository_url
  execution_role_arn = module.iam.execution_role_arn
  task_role_arn      = module.iam.task_role_arn

  private_subnets = module.vpc.private_subnets
  security_groups = [module.vpc.ecs_sg_id]
  target_group_arn = module.alb.target_group_arn

  # Database configuration
  db_host       = module.rds.db_endpoint
  db_port       = module.rds.db_port
  db_name       = module.rds.db_name
  db_secret_arn = module.rds.db_secret_arn

  # AWS region for logging
  aws_region = "ap-south-1"
}

# IAM module - Roles and permissions
module "iam" {
  source = "../../modules/iam"

  project_name = "asset-app"
  environment  = "dev"
}

# RDS module - MySQL database
module "rds" {
  source = "../../modules/rds"

  project_name   = "asset-app"
  environment    = "dev"
  vpc_id         = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
  ecs_sg_id      = module.vpc.ecs_sg_id
}