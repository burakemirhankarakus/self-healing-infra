variable "project_name"  { type = string }
variable "environment"   { type = string }

# SSM runbook bilgileri
variable "ssm_document_name" { type = string }
variable "ssm_document_arn"  { type = string }

# SSM'in assume edeceği rol (Adım 2'de yaptık)
variable "automation_assume_role_arn" { type = string }

# EventBridge'in kullanacağı rol (Adım 2'de yaptık)
variable "events_invoke_role_arn" { type = string }

# Hangi ECS servisini iyileştireceğiz?
variable "ecs_cluster_name" { type = string }
variable "ecs_service_name" { type = string }

variable "tags" {
  type    = map(string)
  default = {}
}

variable "alarm_arn" {
  type        = string
  description = "CloudWatch alarm ARN (event pattern 'resources' için)"
}
