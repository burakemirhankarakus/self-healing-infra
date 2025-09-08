output "cluster_name" {
  value       = aws_ecs_cluster.this.name
  description = "ECS Cluster adı"
}

output "service_name" {
  value       = aws_ecs_service.this.name
  description = "ECS Service adı"
}

output "alb_dns_name" {
  value       = aws_lb.this.dns_name
  description = "ALB DNS ismi (tarayıcıdan bu adrese gidin)"
}

# ALB 5XX alarmı için gerekli dimension (LoadBalancer: app/xxx/yyy)
output "alb_full_name" {
  value       = aws_lb.this.arn_suffix
  description = "ALB LoadBalancer dimension (örn: app/name/hash)"
}

