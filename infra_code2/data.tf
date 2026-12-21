data "aws_vpc" "default" {
    region = var.region
    
    filter {
        name = "isDefault"
        values = ["true"]

    }
}

