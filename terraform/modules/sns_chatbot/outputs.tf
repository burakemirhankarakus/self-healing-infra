output "sns_topic_arn" {
  value       = aws_sns_topic.self_heal.arn
  description = "SNS topic ARN'i"
}

output "sns_topic_name" {
  value       = aws_sns_topic.self_heal.name
  description = "SNS topic adı"
}
