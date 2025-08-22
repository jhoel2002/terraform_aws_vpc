variable "vpc_id" {
    description = "ID del VPC donde se crearán los grupos de seguridad"
    type        = string
}

variable "common_tags" {
  description = "Etiquetas comunes para los recursos"
  type        = map(string)
}

variable "ip_ec2_bastion" {
  description = "IP privada de la instancia bastion"
  type        = string
}