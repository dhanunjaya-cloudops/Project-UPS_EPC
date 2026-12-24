variable "Instance_Unique_names" {
  description = "Instance_Unique_names"
  type        = list(string)
  default     = ["Development_UPSEPC", "SIT_UPSEPC", "PRE_PROD_UPSEPC"]

  validation {
    condition = (
      length(var.Instance_Unique_names) >= 1 &&
      length(var.Instance_Unique_names) >= 3 &&
    length(distinct(var.Instance_Unique_names)) == length(var.Instance_Unique_names))
    error_message = "provide between 1 and 3 Instance unique names"
  }
}

# variable "tags" {
# 	description = "environment tags"
# 	type = map(string)
# }


variable "enable_ec2" {
  description = "Create instances only when in deployment window."
  type        = bool
  default     = false
}


variable "region" {
  default     = "us-east-1"
  description = "by default create in us-east-1"
  type        = string
}
variable "ami" {
  default     = "ami-0055977a6e828a4f4"
  description = "provide ami id"
  type        = string
}
variable "instance_type" {
  description = "you can provide configurable instance_type"
  type        = string
  default     = "t3.micro"
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "allowed only t3 micro,t3.small,t3.medium instances for DEV & SIT QA, PRE-PROD Environemnt "
  }
}

variable "sg_id" {
  default     = " "
  description = "Security group rules controlled through variables"
  type        = string
}
variable "volume_size" {
  default     = 22
  description = "provide volume size as per UPS_EPC requirement"
  type        = number
  validation {
    condition     = (var.volume_size < 100 && var.volume_size > 20)
    error_message = "please provide volume_size more than 20Gib and less than 100Gib"
  }
}

variable "volume_type" {
  default     = "gp3"
  description = "Select appropriate volume_type"
  type        = string
}

# variable "enable_public_ip" {
#   description = "you can enable public ip as per project requirement"
#   type        = bool
# }

variable "ec2_tags" {
  default = {
    project     = "ups_epc"
    environment = "development"
    Name        = "UPS_EPC_dev_env"
    Managed_by  = "Terraform"
    Owner       = "Devops"
  }
  description = "keep all the tags in a structured format"
  type        = map(string)
}


variable "sg_tags" {
  default = {
    project     = "ups_epc"
    environment = "development"
    Name        = "UPS_EPC_dev_env"
    Managed_by  = "Terraform"
    Owner       = "Devops"
  }
  description = "keep all the tags in a structured format"
  type        = map(string)
}


variable "unique_ports" {
  default     = ["8080", "8080", "443", "80"]
  description = "Do not use these values to open inbound ports"
  type        = set(string)
}

variable "application_ports" {
  description = "Application TCP ports"
  type        = list(number)
  default     = [8080, 8080, 443, 80]

  validation {
    condition     = alltrue([for port in var.application_ports : port >= 1 && port <= 65535])
    error_message = "application_ports range is :port >=1 && port <=65535"
  }
}

variable "ec2_config" {
  description = "ec2 instance configuration"
  type = object({
    public_ip   = bool
    volume_type = string
    region      = string

  })

  default = {
    public_ip   = false
    volume_type = "gp3"
    region      = "us-east-1"
  }

}

variable "application_tags" {
  description = ""
  type        = tuple([bool, string, number])
  default     = [false, "UPS_EPC", 2345]
}