locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# ECS/ContainerInsights: RunningTaskCount < 1 => ALARM
resource "aws_cloudwatch_metric_alarm" "ecs_running_lt_1" {
  alarm_name          = "${local.name_prefix}-ecs-running-lt-1"
  alarm_description   = "ECS service running task count < 1"
  comparison_operator = "LessThanThreshold"
  threshold           = 1
  evaluation_periods  = var.evaluation_periods
  period              = var.period_seconds
  statistic           = "Average"
  namespace           = "ECS/ContainerInsights"
  metric_name         = "RunningTaskCount"

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = var.alarm_actions_sns_topic_arn != "" ? [var.alarm_actions_sns_topic_arn] : []

  # metrics henüz yoksa INSUFFICIENT_DATA olmasını istiyoruz; o yüzden treat_missing_data belirtmiyoruz.
  tags = {
    Project = var.project_name
    Env     = var.environment
  }
}

# (Opsiyonel) ALB 5XX alarmı
resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  count               = var.enable_alb_5xx ? 1 : 0
  alarm_name          = "${local.name_prefix}-alb-5xx"
  alarm_description   = "ALB target 5xx count high"
  comparison_operator = "GreaterThanThreshold"
  threshold           = 10
  evaluation_periods  = var.evaluation_periods
  period              = 300
  statistic           = "Sum"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_Target_5XX_Count"

  dimensions = {
    LoadBalancer = var.alb_load_balancer_full_name
  }

  alarm_actions = var.alarm_actions_sns_topic_arn != "" ? [var.alarm_actions_sns_topic_arn] : []
}
