locals {
  common_tags = {
    environment = "${var.environment}"
    Name        = "UPS_EPC-${var.environment}"
    Environment = "UPS_EPC-${var.environment}"
    Project     = "UPS_EPC"
    ManagedBy   = "Terraform"
    costcenter  = var.costcenter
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