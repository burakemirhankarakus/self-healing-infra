locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

resource "aws_ssm_document" "self_heal_ecs" {
  name            = "${local.name_prefix}-ecs-self-heal"
  document_type   = "Automation"
  document_format = "YAML"
  content         = file("${path.module}/runbook.yaml")

  tags = var.tags
}

# Bu modül sadece runbook'u oluşturur.
# Çalıştırma zamanı parametreleri (ClusterName, ServiceName, AutomationAssumeRole)
# EventBridge kuralı tarafından iletilecek.
