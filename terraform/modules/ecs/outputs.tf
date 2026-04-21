# -----------------------------
# ECS Cluster ID
# -----------------------------
output "cluster_id" {
  description = "ECS Cluster ID"
  value       = aws_ecs_cluster.main.id
}

# -----------------------------
# ECS Service Name
# -----------------------------
output "service_name" {
  description = "ECS Service Name"
  value       = aws_ecs_service.app.name
}

# -----------------------------
# ECS Task Definition ARN
# -----------------------------
output "task_definition_arn" {
  description = "Task definition ARN"
  value       = aws_ecs_task_definition.app.arn
}

# -----------------------------
# ECS Cluster Name (useful for CI/CD)
# -----------------------------
output "cluster_name" {
  description = "ECS Cluster Name"
  value       = aws_ecs_cluster.main.name
}