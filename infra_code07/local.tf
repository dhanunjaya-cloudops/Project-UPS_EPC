locals {
  common_tags = {
    environment = "${var.environment}"
    Environment = "UPS_EPC-${var.environment}"
    Project     = "UPS_EPC"
    ManagedBy   = "Terraform"
    # costcenter = {for costcenter, value in var.ec2_config : costcenter => value if var.ec2_config.key =="${var.environment}"}
     
  }
}


locals {
    sg_tags = {
    environment = var.environment
    # Monitoring  = var.monitoring
    Managed_by  = "Terraform"
    # costcenter  = var.costcenter
    }
}

locals {
    selected_env = var.ec2_config[var.environment]
}