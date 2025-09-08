variable "project_name"  { type = string }
variable "environment"   { type = string }
variable "aws_region"    { type = string }

# Önceki adımlarla uyumlu isimler:
variable "ecs_cluster_name" { type = string }
variable "ecs_service_name" { type = string }

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "Demo VPC CIDR bloğu"
}

variable "tags" {
  type    = map(string)
  default = {}
}
