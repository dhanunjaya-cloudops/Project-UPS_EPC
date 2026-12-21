resource "aws_instance" "ups_epc_ec2" {
  ami                         = var.ami
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.sg_id.id]
  associate_public_ip_address = var.enable_public_ip
  root_block_device {
    volume_size = var.volume_size
    volume_type = var.volume_type
  }
  tags = var.ec2_tags
}

resource "aws_security_group" "sg_id" {
  name        = "security group id"
  description = "Do not open SSH or application ports to the internet. You will configure the ports as Terraform data, but no inbound security group rules are required for this exercise"
  vpc_id      = ""
  for_each = toset(var.unique_ports)
  ingress {
    from_port   = each.value
    to_port     = each.value
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = each.value
    to_port     = each.value
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = var.sg_tags

}
