output "ec2_info" {
  description = " "
  value = {
    public_ip     = aws_instance.ups_epc_ec2.public_ip
    volume_size   = aws_instance.ups_epc_ec2.root_block_device[0].volume_size
    instance_type = aws_instance.ups_epc_ec2.instance_type
    private_ip    = aws_instance.ups_epc_ec2.private_ip
    # ec2_tags      = aws_instance.ups_epc_ec2.tags.ec2_tags{*}
    ami_id        = aws_instance.ups_epc_ec2.ami
  }
}