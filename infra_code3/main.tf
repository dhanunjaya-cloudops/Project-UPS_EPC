resource "aws_ec2_instance" "main"{
	enable_ec2 = True ? count = length(var.Instance_Unique_names) : count = 0	
	ami = ""
	subnet = ""
	aws_vpc_security_groups = [""]
	instance_type = ""
	associate_public_ip_address = false
	volume_root_block_device {
		volume_size = ""
		volume_type = ""
		encrypted = true
	}
	tags = {
		Name = count.index
}
