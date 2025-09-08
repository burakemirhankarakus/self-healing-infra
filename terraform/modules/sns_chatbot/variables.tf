variable "project_name" {
  type        = string
  description = "Kısa proje adı"
}

variable "environment" {
  type        = string
  description = "Ortam adı"
}

variable "notification_email" {
  type        = string
  default     = ""            # Boşsa e-posta aboneliği oluşturulmaz
  description = "Bildirimlerin gideceği e-posta"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Genel tagler"
}
