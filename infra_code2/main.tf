resource "aws_instance" "ups_epc_ec2" {
  ami                         = var.ami
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.sg_id.id]
  associate_public_ip_address = var.ec2_config.public_ip
  root_block_device {
    volume_size = var.volume_size
    volume_type = var.ec2_config.volume_type
  }
  tags = var.ec2_tags
}

resource "aws_security_group" "sg_id" {
  name        = "security group id"
  description = "Do not open SSH or application ports to the internet. You will configure the ports as Terraform data, but no inbound security group rules are required for this exercise"
  vpc_id      = data.aws_vpc.default.id
  #   for_each = toset(var.unique_ports)

  tags = var.sg_tags

}

resource "aws_vpc_security_group_ingress_rule" "ingress_rule" {
  security_group_id = aws_security_group.sg_id.id
  for_each          = toset(var.unique_ports)
  cidr_ipv4         = "10.0.0.0/8"
  from_port         = each.value
  to_port           = each.value
  ip_protocol       = "tcp"
}