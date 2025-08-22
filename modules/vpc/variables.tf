variable "vpc_cidr" {
  description = "CIDR Virginia"
  type = string
  default = "10.0.0.0/16"
}

variable "region" {
  description = "Región donde se desplegará la VPC"
  type        = string
}

variable "common_tags" {
  description = "Etiquetas comunes para los recursos"
  type        = map(string)
}