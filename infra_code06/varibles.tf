variable "region" {
  description = "region"
  type        = string
  default     = "us-east-1"
}
variable "ami" {
  description = "ami input"
  type        = string
  default     = "ami-0055977a6e828a4f4"

}

variable "servers_config" {
  description = "server configuartion of frontend backend batch server"
  type = map(object({
    Instance_type = string
    volume_size   = number
    volume_type   = string
    encryption    = bool
    public_ip     = bool
    monitoring    = string
    enabled       = bool
  }))
  default = {
    web = {
      Instance_type = "t3.micro"
      volume_size   = 20
      volume_type   = "gp3"
      encryption    = true
      public_ip     = false
      monitoring    = "disabled"
      enabled       = true
    },
    app = {
      Instance_type = "t3.micro"
      volume_size   = 30
      volume_type   = "gp3"
      encryption    = true
      public_ip     = false
      monitoring    = "enabled"
      enabled       = true
    },
    batch = {
      Instance_type = "t3.micro"
      volume_size   = 20
      volume_type   = "gp3"
      encryption    = true
      public_ip     = false
      monitoring    = "disabled"
      enabled       = true
    }

  }
}

variable "server_type" {
  description = ""
  type        = list(any)
  default     = ["web", "app", "batch"]
}

variable "project" {
  description = "project name"
  type        = string
  default     = "UPS-EPC"
}
variable "tags" {
  description = "tags"
  type        = map(any)
  default = {
    Project     = "UPS_EPC"
    Environment = "dev"
    Role        = "web"
    ManagedBy   = "Terraform"
  }
}
