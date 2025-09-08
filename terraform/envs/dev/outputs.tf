output "automation_execution_role_arn" {
  value = module.iam.automation_execution_role_arn
}

output "events_invoke_role_arn" {
  value = module.iam.events_invoke_role_arn
}

output "ssm_document_name" {
  value = module.ssm_automation.ssm_document_name
}

output "ssm_document_arn" {
  value = module.ssm_automation.ssm_document_arn
}

output "sns_topic_arn" {
  value = module.notifications.sns_topic_arn
}
output "sns_topic_name" {
  value = module.notifications.sns_topic_name
}

output "eventbridge_rule_name" {
  value = module.events.rule_name
}
output "ecs_running_alarm_name" {
  value = module.alarms.ecs_running_alarm_name
}
output "alb_5xx_alarm_name" {
  value = module.alarms.alb_5xx_alarm_name
}

output "alb_dns_name" {
  value = module.ecs.alb_dns_name
}

output "alb_full_name" {
  value = module.ecs.alb_full_name
}
