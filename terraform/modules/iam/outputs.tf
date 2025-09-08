output "automation_execution_role_arn" {
  value       = aws_iam_role.automation_execution.arn
  description = "SSM Automation rolünün ARN'i"
}

output "events_invoke_role_arn" {
  value       = aws_iam_role.events_invoke.arn
  description = "EventBridge'in SSM'i çağıracağı rolün ARN'i"
}
