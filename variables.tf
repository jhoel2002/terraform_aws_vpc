variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "reto-tecnico"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}