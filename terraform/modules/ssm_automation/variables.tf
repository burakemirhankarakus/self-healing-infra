variable "project_name" {
  type        = string
  description = "Kısa proje adı"
}

variable "environment" {
  type        = string
  description = "Ortam adı"
}

variable "automation_assume_role_arn" {
  type        = string
  description = "SSM Automation'in eylemleri çalıştırırken assume edeceği rol (IAM modülünden gelir)"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Genel tagler"
}
