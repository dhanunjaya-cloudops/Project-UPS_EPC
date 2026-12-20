variable "region" {
  default     = "us-east-1"
  description = "Selecting a region"
  type        = string
}
variable "instance_type" {
  default     = "t3.micro"
  description = "ec2 instance type selection"
  type        = string
}

variable "ami" {
  default     = "ami-0055977a6e828a4f4"
  description = "ami id selection variable"
  type        = string
}
variable "sg_id" {
  default     = "sg-04a1cf64959a54184"
  description = "security group id selection"
  type        = string
}

variable "tags" {
  default = {
    Environment = "development"
    project     = "ups_epc"
    Name : "ups_epc_development"
  }
}

variable "volume_size" {
  default     = null
  description = " provide the volume size"
  type        = number
  validation {
    condition = var.volume_size >= 20
    error_message = "select volume_size is more than 20"
  }
}
variable "volume_type" {
  default     = "gp3"
  description = "provide volume type as gp3"
  type        = string
}