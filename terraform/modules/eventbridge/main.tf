locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# CloudWatch Alarm 'ALARM' olduğunda tetiklenecek kural
resource "aws_cloudwatch_event_rule" "alarm_to_ssm" {
  name        = "${local.name_prefix}-alarm-to-ssm"
  description = "CloudWatch Alarm = ALARM olduğunda SSM Automation çalıştır"
  event_pattern = jsonencode({
    "source":      ["aws.cloudwatch"],
    "detail-type": ["CloudWatch Alarm State Change"],
    "resources":   [ var.alarm_arn ],           // ← yalnızca bizim alarm
    "detail": {
      "state": { "value": ["ALARM"] }
    }
  })
  tags = var.tags
}




# Hedef: SSM Automation (Runbook)
# Parametreleri 'input' ile veriyoruz (Automation parametreleri array olmalı)
resource "aws_cloudwatch_event_target" "run_automation" {
  rule      = aws_cloudwatch_event_rule.alarm_to_ssm.name
  target_id = "ssm-automation"
  arn       = "${var.ssm_document_arn}:$DEFAULT"   # SSM Document + versiyon
  role_arn  = var.events_invoke_role_arn

  input = jsonencode({
    DocumentName    : var.ssm_document_name,
    DocumentVersion : "$DEFAULT",
    Parameters : {
      AutomationAssumeRole : [ var.automation_assume_role_arn ],
      ClusterName          : [ var.ecs_cluster_name ],
      ServiceName          : [ var.ecs_service_name ]
    }
  })

  # <-- Hata burada: maksimum_event_age_in_seconds ekleyelim
  retry_policy {
    maximum_event_age_in_seconds = 3600  # 1 saat (min 60)
    maximum_retry_attempts       = 2
  }
}


