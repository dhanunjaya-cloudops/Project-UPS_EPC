resource "aws_instance" "main" {
  count = var.enable_ec2 ? local.selected_env.ec2_count : 0
  ami                         = var.ami
  instance_type               = local.selected_env.Instance_type
  subnet_id                   = "subnet-0c1068fa68fda35b4"
  vpc_security_group_ids      = [aws_security_group.main[0].id]
  associate_public_ip_address = var.public_ip
  root_block_device {
    volume_size = local.selected_env.ebs_volume
    volume_type = var.volume_type
    encrypted   = var.encryption
  }
  tags = merge(
    local.common_tags,
    {
        costcenter = local.selected_env.costcenter
        monitoring = local.selected_env.Monitoring
        Name        = "UPS_EPC-${var.environment}-${count.index +1}"
    })
}

resource "aws_security_group" "main" {
    count = var.enable_ec2 ? 1 : 0
  description = "security group"
  name_prefix        = "UPS-EPC-${var.environment}-"
  vpc_id      = "vpc-0eb05d99e2e5ea941"

  tags = local.sg_tags

}
