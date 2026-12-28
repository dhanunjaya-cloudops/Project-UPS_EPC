resource "aws_instance" "main" {
  for_each                    = { for k, v in var.servers_config : k => v if k.enabled == true }
  ami                         = var.ami
  instance_type               = each.value.instance_type
  subnet_id                   = "subnet-0c1068fa68fda35b4"
  vpc_security_group_ids      = [aws_security_group.main.id]
  associate_public_ip_address = each.value.public_ip
  root_block_device {
    volume_size = each.value.volume_size
    volume_type = each.value.volume_type
    encrypted   = each.value.encryption
  }
  tags = merge(var.tags,
    {
      Name = var.project
      Name = "${var.project}-each.key"
  })
}


resource "aws_security_group" "main" {
  description = "security group id"
  name        = var.project
  vpc_id      = "vpc-0eb05d99e2e5ea941"

  tags = merge(var.tags,
    {
      Name = "${var.project}"
  })
}
