resource "aws_instance" "main" {
  #   count                       = var.enable_ec2 ? length(var.Instance_Unique_names) : 0
  count                       = 3
  ami                         = var.ami
  subnet_id                   = "subnet-0c1068fa68fda35b4"
  vpc_security_group_ids      = [aws_security_group.ups_epc_security.id]
  instance_type               = var.instance_type
  associate_public_ip_address = false
  root_block_device {
    volume_size = var.volume_size
    volume_type = var.volume_type
    encrypted   = true
  }
  tags = {
    Name    = var.Instance_Unique_names[count.index]
    Project = local.project
  }
}


resource "aws_security_group" "ups_epc_security" {
  description = "secuirty group"
  name        = local.project
  vpc_id      = "vpc-0eb05d99e2e5ea941"

  tags = {
    Name = local.project
  }
}

# resource "aws_subnet" "public" {
#   vpc_id     = "vpc-0eb05d99e2e5ea941"
#   cidr_block = "10.0.0.0/16"
#   tags = {
#     Name = "main-subnet"
#   }
# }

# resource "aws_vpc_security_group_ingress_rule" "inward_rules" {
#   security_group_id = aws_security_group.ups_epc_security.id
#   cidr_ipv4         = "10.0.1.0/24"
#   from_port         = 80
#   to_port           = 80
#   ip_protocol       = "tcp"
# }

