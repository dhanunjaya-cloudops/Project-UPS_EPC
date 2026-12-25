resource "aws_instance" "main" {
	var.ec2_enabled == true ? 1 : 0
	for_each = var.ec2_count
	ami = var.ami
	instance_type = each.value.instance_type
	vpc_security_group_ids = ["aws_security_group.main.id"]
	associate_public_ip_address = each.value.public_ip
	root_block_device {
		volume_size = each.value.volume_size
		volume_type = var.volume_type
		encrypted = each.volume.encrypted
		}
	tags = {
		var.environment
		var.monitoring
	}
}

resource "aws_security_group" "main"{
	description = ""
	name = ""

}
