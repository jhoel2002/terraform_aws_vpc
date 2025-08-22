output "ip_ec2_bastion" {
  value = aws_instance.bastion.private_ip
}