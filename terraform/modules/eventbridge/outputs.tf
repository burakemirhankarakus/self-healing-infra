output "rule_name" {
  value       = aws_cloudwatch_event_rule.alarm_to_ssm.name
  description = "EventBridge kural adı"
}
