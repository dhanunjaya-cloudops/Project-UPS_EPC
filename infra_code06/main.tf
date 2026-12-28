resource "aws_instance" "main"{
	for_each = {[for k, v in var.servers_config : k=>v if k.enabled = true ] ?  1 : {}
	ami = ""
	instance_type = ""
	subnet_id  = ""
	vpc_security_group_ids = []
	assignment_of_public_ip = false
	root_block_devices {
		volume_size = ""
		volume_type = ""
		encryprtion = true
	}
	tags = {
		
	}

}

resource "aws_security_group" "main"{
	description = ""
	name = ""
	vpc_id = 
}
