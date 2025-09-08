variable "aws_region" {
  type        = string
  default     = "eu-central-1"
  description = "AWS Region"
}

variable "project_name" {
  type        = string
  default     = "self-heal"
  description = "Kısa proje adı"
}

variable "environment" {
  type        = string
  default     = "dev"
  description = "Ortam adı"
}

variable "tags" {
  type = map(string)
  default = {
    Project = "SelfHealing"
    Env     = "Dev"
    Owner   = "Burak"
  }
}

variable "notification_email" {
  type        = string
  default     = ""   
  description = "Bildirim e-posta adresi"
}

variable "ecs_cluster_name" {
  type        = string
  default     = "self-heal-dev-cluster"
  description = "ECS Cluster adı"
}

variable "ecs_service_name" {
  type        = string
  default     = "self-heal-dev-service"
  description = "ECS Service adı"
}
