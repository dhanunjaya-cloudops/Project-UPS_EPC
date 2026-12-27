resource "aws_instance" "main" {
    
  for_each                    = {for environment, v in var.ec2_config : environment => v if environment  == var.environment}
  ami                         = var.ami
  instance_type               = each.value.Instance_type
  vpc_security_group_ids      = [aws_security_group.main.id]
  associate_public_ip_address = var.public_ip
  root_block_device {
    volume_size = each.value.ebs_volume
    volume_type = var.volume_type
    encrypted   = var.encryption
  }
  tags = merge(
    local.common_tags,
    {
        costcenter = each.key
    })
}

resource "aws_security_group" "main" {
  description = "security group"
  name        = "secuirty group"
  vpc_id      = "vpc-0eb05d99e2e5ea941"

  tags = local.sg_tags

}
