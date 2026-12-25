
variable "environment"{
	description = ""
	type = strings
	default = "dev"
	
	validation {
		condition = contains("dev","sit","prod")
		error_message = "environment must contain any of these inputs dev, sit, prod"
	}
}

variable "ami"{
    description = "ami input"
    type = string
    default = "ami-0055977a6e828a4f4"

}
variable "Instance_type" {
	description = "Different instances used for each environment"
	type = map(string)
	default = {
	dev = "t3.micro"
	sit = "t3.small"
	prod = "t3.medium"
	}
}

variable "ec2_count" {
	description = "Each environment have different ec2 count"
	type = map(number)
	default = {
	dev = 1
	sit = 1
	prod = 2
	}
}
variable "ebs_volume" {
	description = "Each environment created with different volumes sizes"
	type = map(number)
	default = {
	dev = 20
	sit = 30
	prod = 50
	}
}

variable "volume_type" {
	description = "ebs type is gp3"
	type = string
	default = "gp3"
}
variable "ebs_encryption" {
	description = "ebs encryption"
	type = bool
	default = true
}

variable "monitoring"{
	description = "detailed monitoring of all the environments"
	type = 
	default = {
	dev = "disabled"
	sit = "disabled"
	prod = "enabled"
	}
}

variable "public_ip"{
	description = "public_ip assignment of all the environments"
	type = map(bool)
	default = {
	dev = true
	sit = true
	prod = false
	}
}

variable "ec2_tags" {
	description = ""
	type = 
	default = {
		Name = ""
		Environment = " "
		Project = ""
		ManagedBy = ""
		CostCenter = ""
	}
}
