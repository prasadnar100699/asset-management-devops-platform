# ECR repository for container images
resource "aws_ecr_repository" "app" {
  name = "${var.project_name}-${var.environment}-repo"

  image_scanning_configuration {
    scan_on_push = true
  }

  image_tag_mutability = "MUTABLE"

  tags = {
    Environment = var.environment
  }
}