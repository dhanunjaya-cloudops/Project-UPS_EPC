resource "aws_instance" "ups_epc_ec2"{
	ami = var.ami
	instance_type = var.instance_type
	vpc_security_group_id = [var.sg_id]
	associate_public_ip_address = var.enable_public_ip
	root_block_storage {
		volume_size = ""
		volumen_type = ""
	tags {
		var.ec2_tags
		
	}
}


resource "aws_security_group" "sg_id" {
	Name = "security group id"
	description = "Do not open SSH or application ports to the internet. You will configure the ports as Terraform data, but no inbound security group rules are required for this exercise"
	vpc_id = ""
	ingress {
	
	}
	egress {
	
	}
	
	tags { 
	var.sg_tags
	}
}
