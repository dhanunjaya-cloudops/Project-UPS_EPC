output "ec2_info" {
	value = var.ec2_tags["environment","Managed_by"]
	value = aws_instance.ups_epc_ec2.ami.id
	value = aws_instance.ups_epc_ec2.instance_type
	value = aws_instance.ups_epc_ec2.private_ip
	value = aws_instance.ups_epc_ec2.public_ip
	value = aws_instance.ups_epc_ec2.volume_size
	
}
