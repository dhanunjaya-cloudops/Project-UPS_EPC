output "ec2_info" {
  description = "output information "
  value = {
    public_ip     = aws_instance.main[*].public_ip
    volume_size   = aws_instance.main[*].root_block_device[*].volume_size
    instance_type = aws_instance.main[*].instance_type
    private_ip    = aws_instance.main[*].private_ip
    # ec2_tags      = aws_instance.ups_epc_ec2.tags.ec2_tags{*}
    ami_id = aws_instance.main[*].ami
  }
}

output "ec2_information" {
  description = " ec2 output information"
  value = [
    for instance in aws_instance.main : {
      instance_id   = instance.id
      instance_name = instance.tags["Name"]
      instance_type = instance.instance_type
      private_ip    = instance.private_ip
      public_ip     = instance.public_ip
      volume_size   = instance.root_block_device[0].volume_size
    }
  ]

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