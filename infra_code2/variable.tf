variable "ami"{
	default = " "
	description = "provide ami id"
	type = string
}
variable "instance_type" {
	description = "you can provide configurable instance_type"
	type = string
	validation {
	condition = contain (["t3.micro","t3.small","t3.medium"],var.instance_type)
	error_message = "allowed only "t3.micro", "t3.small","t3.medium" instances for DEV & SIT QA, PRE-PROD Environemnt "
	}
	}
	
variable "sg_id"{
	default = " "
	description = "Security group rules controlled through variables"
	type = string
}
variable "volume_size"{
	default = 20
	description = "provide volume size as per UPS_EPC requirement"
	type = number
	validation {
	condition = (var.volume_size  <= 100 && var.volume_size >= 20 )
	error_message = "please provide volume_size more than 20Gib and less than 100Gib"
	}
	}
	
variable "volumen_type" {
	default = " "
	description = "Select appropriate volumen_type"
	type = string
	}
	
variable "enable_public_ip" {
	description = "you can enable public ip as per project requirement"
	type = boolean
}
	
variable "ec2_tags" {
	default = {
	project = "ups_epc"
	environment = "development"
	Name = "UPS_EPC_dev_env"
	Managed_by = "Terraform"
	Owner = "Devops"
	description "keep all the tags in a structured format"
	type = map(string)
	}
	}
	
variable "sg_tags" {
	default = {
	project = "ups_epc"
	environment = "development"
	Name = "UPS_EPC_dev_env"
	Managed_by = "Terraform"
	Owner = "Devops
	description "keep all the tags in a structured format"
	type = map(string)
	}
}

variable "unique_ports" {
	default = 
	description = "Do not use these values to open inbound ports."
	type = set(string)
}
