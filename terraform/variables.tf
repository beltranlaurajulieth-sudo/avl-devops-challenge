
variable "aws_region" {
  description = "Region de AWS para el laboratorio"
  type        = string
  default     = "us-east-1"
}

variable "s3_endpoint" {
  description = "Endpoint del emulador de AWS"
  type        = string
  default     = "http://localhost:4566"
}

variable "environment" {
  description = "Ambiente de despliegue"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "uat", "prod"], var.environment)
    error_message = "El ambiente debe ser dev, uat o prod."
  }
}
