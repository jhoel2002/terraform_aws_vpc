resource "aws_security_group" "bastion_sg" {
    name        = "${var.common_tags["Project"]}-bastion-sg-${var.common_tags["Environment"]}"
    description = "Grupo de seguridad para el Bastion"
    vpc_id      = var.vpc_id

    ingress {
        description = "Permitir SSH desde cualquier IP (o IPs restringidas)"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]  # Cambiar a IPs seguras
    }

    ingress {
        description = "Permitir HTTP desde cualquier IP"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ] # Cambiar si se desea restringir
    }

    ingress {
        description = "Permitir HTTPS desde cualquier IP"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ] # Cambiar si se desea restringir
    }

    tags = merge(var.common_tags, {
        Name = "${var.common_tags["Project"]}-bastion-sg-${var.common_tags["Environment"]}"
    })
}

resource "aws_security_group" "private_ec2_sg" {
    name        = "${var.common_tags["Project"]}-private-ec2-${var.common_tags["Environment"]}"
    description = "Grupo de seguridad para instancias EC2 privadas"
    vpc_id      = var.vpc_id

    ingress {
        description      = "Permitir SSH desde el grupo de seguridad del Bastion"
        from_port        = 22
        to_port          = 22
        protocol         = "tcp"
        cidr_blocks      = ["${var.ip_ec2_bastion}/32"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }

    tags = merge(var.common_tags, {
        Name = "${var.common_tags["Project"]}-private-ec2-sg-${var.common_tags["Environment"]}"
    })
}
