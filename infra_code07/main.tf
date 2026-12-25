resource "aws_instance" "main" {
  for_each                    = var.ec2_count
  ami                         = var.ami
  instance_type               = each.value
  vpc_security_group_ids      = ["aws_security_group.main.id"]
  associate_public_ip_address = var.public_ip
  root_block_device {
    volume_size = each.value
    volume_type = var.volume_type
    encrypted   = var.encryption
  }
  tags = merge(
    local.common_tags,
    {
      Managed_by = "Terraform"
      costcenter = each.value
  })
}

resource "aws_security_group" "main" {
  description = "security group"
  name        = "secuirty group"

  tags = local.sg_tags

}
