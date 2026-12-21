data "aws_vpc" "default" {
    region = var.ec2_config.region
    
    filter {
        name = "isDefault"
        values = ["true"]

    }
}

