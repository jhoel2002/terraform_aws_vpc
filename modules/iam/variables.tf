variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "common_tags" {
  description = "Etiquetas comunes para los recursos"
  type        = map(string)
}