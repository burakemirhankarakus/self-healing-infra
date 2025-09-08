variable "project_name" {
  type        = string
  description = "Kısa proje adı"
}

variable "environment" {
  type        = string
  description = "Ortam adı"
}

# Alarm üretilecek ECS servis
variable "ecs_cluster_name" {
  type        = string
  description = "ECS Cluster adı"
}

variable "ecs_service_name" {
  type        = string
  description = "ECS Service adı"
}

# Alarm action: e-posta için SNS topic ARN (Adım 4'ten)
variable "alarm_actions_sns_topic_arn" {
  type        = string
  default     = ""
  description = "SNS topic ARN (boşsa alarm action eklenmez)"
}

# Ayarları istersen değiştir
variable "period_seconds" {
  type        = number
  default     = 60
  description = "Alarm değerlendirme periyodu (saniye)"
}

variable "evaluation_periods" {
  type        = number
  default     = 1
  description = "Eşik aşımının kaç dönem ardışık olması gerekir"
}

# (Opsiyonel) ALB 5XX alarmı için
variable "enable_alb_5xx" {
  type        = bool
  default     = false
  description = "ALB 5XX alarmını da oluştur"
}

variable "alb_load_balancer_full_name" {
  type        = string
  default     = ""
  description = "ALB 'LoadBalancer' dimension tam adı (örn: app/my-alb/1234567890abcdef)"
}
