variable "region" {
  description = "provide the region"
  type        = string
  default     = "us-east-1"
}


variable "enable_ec2" {
  description = "to get ec2 instance provision"
  type        = bool

  validation {
    condition     = var.enable_ec2 == true ? true : false
    error_message = "No instances will be provisioned for any environment"
  }

}


variable "environment" {
  description = ""
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "sit", "prod"], var.environment)
    error_message = "environment must contain any of these inputs dev, sit, prod"
  }
}




variable "ami" {
  description = "ami input"
  type        = string
  default     = "ami-0055977a6e828a4f4"

}

variable "ec2_config" {
    description = "ec2 configuration for each environemnt"
    type = map(object({
        ec2_count = number
        Instance_type = string
        ebs_volume = number
        costcenter = string
        Monitoring = bool
        }))
    default = {
        "dev" = {
            ec2_count = 1
            Instance_type = "t3.micro"
            ebs_volume = 20
            costcenter = "DEV-001"
            Monitoring = false
   
        }
        "sit" = {
            ec2_count = 1
            Instance_type = "t3.small"
            ebs_volume = 20
            costcenter = "SIT-001"
            Monitoring = false
        }
        "prod" = {
            ec2_count = 1
            Instance_type = "t3.medium"
            ebs_volume = 20
            costcenter = "PROD-001"
            Monitoring = true
        }
    }  
}

# variable "ec2_count" {
#   description = "Each environment have different ec2 count"
#   type        = map(number)
#   default = {
#     dev  = 1
#     sit  = 1
#     prod = 2
#   }
#   # validation {
#   #     condition = var.ec2_count <=1 && var.ec2_count >=2
#   #     error_message = "No instances will be provisioned"
#   # }
# }
# variable "Instance_type" {
#   description = "Different instances used for each environment"
#   type        = map(string)
#   default = {
#     dev  = "t3.micro"
#     sit  = "t3.small"
#     prod = "t3.medium"
#   }
# }



# variable "ebs_volume" {
#   description = "Each environment created with different volumes sizes"
#   type        = map(number)
#   default = {
#     dev  = 20
#     sit  = 30
#     prod = 50
#   }
# }

variable "volume_type" {
  description = "ebs type is gp3"
  type        = string
  default     = "gp3"
}
variable "encryption" {
  description = "ebs encryption"
  type        = bool
  default     = true
}

variable "public_ip" {
  description = "public_ip assignment of all the environments"
  type        = bool
  default = false
}
