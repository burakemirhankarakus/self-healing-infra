locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# SNS Topic
resource "aws_sns_topic" "self_heal" {
  name = "${local.name_prefix}-self-heal-events"
  tags = var.tags
}

# Opsiyonel e-posta aboneliği (notification_email boş değilse)
resource "aws_sns_topic_subscription" "email" {
  count     = var.notification_email != "" ? 1 : 0
  topic_arn = aws_sns_topic.self_heal.arn
  protocol  = "email"
  endpoint  = var.notification_email
}
