output "ec2_info" {
  description = " "
  value = {
    public_ip     = aws_instance.ups_epc_ec2.public_ip
    volume_size   = aws_instance.ups_epc_ec2.root_block_device[0].volume_size
    instance_type = aws_instance.ups_epc_ec2.instance_type
    private_ip    = aws_instance.ups_epc_ec2.private_ip
    # ec2_tags      = aws_instance.ups_epc_ec2.tags.ec2_tags{*}
    ami_id = aws_instance.ups_epc_ec2.ami
  }
}

output "application_ports" {
  value = var.application_ports
}
output "first_application_ports" {
  value = var.application_ports[0]
}

output "application_metadata" {
  value = {
    application_name       = var.application_tags[1]
    application_user_count = var.application_tags[2]
    Monitoring             = var.application_tags[0]
  }

}