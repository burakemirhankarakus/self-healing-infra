output "ssm_document_name" {
  value       = aws_ssm_document.self_heal_ecs.name
  description = "Oluşturulan Automation runbook'un adı"
}

output "ssm_document_arn" {
  value       = aws_ssm_document.self_heal_ecs.arn
  description = "Oluşturulan Automation runbook'un ARN'i"
}
