variable "ami_bastion" {
  description = "ID de la AMI que se usará para el bastion host en la subnet pública"
  type        = string
  default     = "value"
}

variable "ami_private" {
  description = "ID de la AMI que se usará para la instancia EC2 privada"
  type        = string
  default     = "value"
}

variable "region" {
  description = "Región de AWS donde se desplegarán los recursos"
  type        = string
  default     = "us-east-1"
}

variable "common_tags" {
  description = "Mapa de etiquetas comunes (tags) que se aplicarán a todos los recursos"
  type        = map(string)
}

variable "iam_instance_profile" {
  description = "Nombre del perfil de instancia IAM que se asociará a las instancias EC2"
  type        = string
}

variable "public_subnets_ids" {
  description = "Mapa de subnets públicas donde se desplegarán instancias públicas como el bastion host"
  type        = map(string)
}

variable "private_subnets_ids" {
  description = "Mapa de subnets privadas donde se desplegarán instancias privadas"
  type        = map(string)
}

variable "bastion_sg_id" {
  description = "ID del Security Group que se aplicará al bastion host"
  type        = string
}

variable "private_ec2_sg_id" {
  description = "ID del Security Group que se aplicará a las instancias EC2 privadas"
  type        = string
}