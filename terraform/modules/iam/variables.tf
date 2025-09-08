variable "project_name" {
  type        = string
  description = "Kısa proje adı"
}

variable "environment" {
  type        = string
  description = "Ortam adı"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Genel tagler"
}
