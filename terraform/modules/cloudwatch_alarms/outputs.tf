output "ecs_running_alarm_name" {
  value       = aws_cloudwatch_metric_alarm.ecs_running_lt_1.alarm_name
  description = "ECS RunningTaskCount < 1 alarmı"
}

output "alb_5xx_alarm_name" {
  value       = try(aws_cloudwatch_metric_alarm.alb_5xx[0].alarm_name, null)
  description = "ALB 5XX alarm adı (varsa)"
}

output "ecs_running_alarm_arn" {
  value       = aws_cloudwatch_metric_alarm.ecs_running_lt_1.arn
  description = "ECS RunningTaskCount < 1 alarmının ARN'i"
}
