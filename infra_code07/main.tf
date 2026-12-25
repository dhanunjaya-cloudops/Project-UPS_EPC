resource "aws_instance" "main" {
	var.ec2_enabled == true ? 1 : 0
	for_each = var.ec2_count
	ami = ""
	instance_type = each.value.instance_type
	aws_vpc_security_groups = [""]
	enable_public_ip_assignment = each.value.public_ip
	root_block_devices {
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
	Name = 
	}
