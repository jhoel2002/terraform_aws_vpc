resource "aws_instance" "bastion" {
  ami           = data.aws_ami.bastion.id
  instance_type = "t3.micro"
  subnet_id     = var.public_subnets_ids["${var.region}b"]
  vpc_security_group_ids = [var.bastion_sg_id]
  key_name      = aws_key_pair.bastion_key.key_name
  associate_public_ip_address = true

  tags = merge(var.common_tags, {
    Name = "${var.common_tags["Project"]}-bastion-${var.common_tags["Environment"]}"
  })
}

resource "aws_instance" "private_ec2" {
  ami           = data.aws_ami.private.id
  instance_type = "t3.micro"
  subnet_id     = var.private_subnets_ids["${var.region}a"]
  vpc_security_group_ids = [var.private_ec2_sg_id]
  key_name      = aws_key_pair.bastion_key.key_name
  iam_instance_profile = var.iam_instance_profile

  tags = merge(var.common_tags, {
    Name = "${var.common_tags["Project"]}-private-ec2-${var.common_tags["Environment"]}"
  })
}

resource "aws_key_pair" "bastion_key" {
  key_name   = "acme-bastion-key"
  public_key = file("~/.ssh/acme-bastion-key.pub")
}