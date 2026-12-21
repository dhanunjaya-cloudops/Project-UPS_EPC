terraform apply -auto-ap
prove
data.aws_vpc.default: Reading...
data.aws_vpc.default: Read complete after 2s [id=vpc-0eb05d99e2e5ea941]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated
with the following symbols:
  + create

Terraform will perform the following actions:

  # aws_instance.ups_epc_ec2 will be created
  + resource "aws_instance" "ups_epc_ec2" {
      + ami                                  = "ami-0055977a6e828a4f4"
      + arn                                  = (known after apply)
      + associate_public_ip_address          = false
      + availability_zone                    = (known after apply)
      + disable_api_stop                     = (known after apply)
      + disable_api_termination              = (known after apply)
      + ebs_optimized                        = (known after apply)
      + enable_primary_ipv6                  = (known after apply)
      + force_destroy                        = false
      + get_password_data                    = false
      + host_id                              = (known after apply)
      + host_resource_group_arn              = (known after apply)
      + iam_instance_profile                 = (known after apply)
      + id                                   = (known after apply)
      + instance_initiated_shutdown_behavior = (known after apply)
      + instance_lifecycle                   = (known after apply)
      + instance_state                       = (known after apply)
      + instance_type                        = "t3.micro"
      + ipv6_address_count                   = (known after apply)
      + ipv6_addresses                       = (known after apply)
      + key_name                             = (known after apply)
      + monitoring                           = (known after apply)
      + outpost_arn                          = (known after apply)
      + password_data                        = (known after apply)
      + placement_group                      = (known after apply)
      + placement_group_id                   = (known after apply)
      + placement_partition_number           = (known after apply)
      + primary_network_interface_id         = (known after apply)
      + private_dns                          = (known after apply)
      + private_ip                           = (known after apply)
      + public_dns                           = (known after apply)
      + public_ip                            = (known after apply)
      + region                               = "us-east-1"
      + secondary_private_ips                = (known after apply)
      + security_groups                      = (known after apply)
      + source_dest_check                    = true
      + spot_instance_request_id             = (known after apply)
      + subnet_id                            = (known after apply)
      + tags                                 = {
          + "Managed_by"  = "Terraform"
          + "Name"        = "UPS_EPC_dev_env"
          + "Owner"       = "Devops"
          + "environment" = "development"
          + "project"     = "ups_epc"
        }
      + tags_all                             = {
          + "Managed_by"  = "Terraform"
          + "Name"        = "UPS_EPC_dev_env"
          + "Owner"       = "Devops"
          + "environment" = "development"
          + "project"     = "ups_epc"
        }
      + tenancy                              = (known after apply)
      + user_data_base64                     = (known after apply)
      + user_data_replace_on_change          = false
      + vpc_security_group_ids               = (known after apply)

      + capacity_reservation_specification (known after apply)

      + cpu_options (known after apply)

      + ebs_block_device (known after apply)

      + enclave_options (known after apply)

      + ephemeral_block_device (known after apply)

      + instance_market_options (known after apply)

      + maintenance_options (known after apply)

      + metadata_options (known after apply)

      + network_interface (known after apply)

      + primary_network_interface (known after apply)

      + private_dns_name_options (known after apply)

      + root_block_device {
          + delete_on_termination = true
          + device_name           = (known after apply)
          + encrypted             = (known after apply)
          + iops                  = (known after apply)
          + kms_key_id            = (known after apply)
          + tags_all              = (known after apply)
          + throughput            = (known after apply)
          + volume_id             = (known after apply)
          + volume_size           = 22
          + volume_type           = "gp3"
        }

      + secondary_network_interface (known after apply)
    }

  # aws_security_group.sg_id will be created
  + resource "aws_security_group" "sg_id" {
      + arn                    = (known after apply)
      + description            = "Do not open SSH or application ports to the internet. You will configure the ports as Terraform data, but no inbound security group rules are required for this exercise"
      + egress                 = (known after apply)
      + id                     = (known after apply)
      + ingress                = (known after apply)
      + name                   = "security group id"
      + name_prefix            = (known after apply)
      + owner_id               = (known after apply)
      + region                 = "us-east-1"
      + revoke_rules_on_delete = false
      + tags                   = {
          + "Managed_by"  = "Terraform"
          + "Name"        = "UPS_EPC_dev_env"
          + "Owner"       = "Devops"
          + "environment" = "development"
          + "project"     = "ups_epc"
        }
      + tags_all               = {
          + "Managed_by"  = "Terraform"
          + "Name"        = "UPS_EPC_dev_env"
          + "Owner"       = "Devops"
          + "environment" = "development"
          + "project"     = "ups_epc"
        }
      + vpc_id                 = "vpc-0eb05d99e2e5ea941"
    }

  # aws_vpc_security_group_ingress_rule.ingress_rule["443"] will be created
  + resource "aws_vpc_security_group_ingress_rule" "ingress_rule" {
      + arn                    = (known after apply)
      + cidr_ipv4              = "10.0.0.0/8"
      + from_port              = 443
      + id                     = (known after apply)
      + ip_protocol            = "tcp"
      + region                 = "us-east-1"
      + security_group_id      = (known after apply)
      + security_group_rule_id = (known after apply)
      + tags_all               = {}
      + to_port                = 443
    }

  # aws_vpc_security_group_ingress_rule.ingress_rule["80"] will be created
  + resource "aws_vpc_security_group_ingress_rule" "ingress_rule" {
      + arn                    = (known after apply)
      + cidr_ipv4              = "10.0.0.0/8"
      + from_port              = 80
      + id                     = (known after apply)
      + ip_protocol            = "tcp"
      + region                 = "us-east-1"
      + security_group_id      = (known after apply)
      + security_group_rule_id = (known after apply)
      + tags_all               = {}
      + to_port                = 80
    }

  # aws_vpc_security_group_ingress_rule.ingress_rule["8080"] will be created
  + resource "aws_vpc_security_group_ingress_rule" "ingress_rule" {
      + arn                    = (known after apply)
      + cidr_ipv4              = "10.0.0.0/8"
      + from_port              = 8080
      + id                     = (known after apply)
      + ip_protocol            = "tcp"
      + region                 = "us-east-1"
      + security_group_id      = (known after apply)
      + security_group_rule_id = (known after apply)
      + tags_all               = {}
      + to_port                = 8080
    }

Plan: 5 to add, 0 to change, 0 to destroy.

Changes to Outputs:
  + application_metadata    = {
      + Monitoring             = false
      + application_name       = "UPS_EPC"
      + application_user_count = 2345
    }
  + application_ports       = [
      + 8080,
      + 8080,
      + 443,
      + 80,
    ]
  + ec2_info                = {
      + ami_id        = "ami-0055977a6e828a4f4"
      + instance_type = "t3.micro"
      + private_ip    = (known after apply)
      + public_ip     = (known after apply)
      + volume_size   = 22
    }
  + first_application_ports = 8080
aws_security_group.sg_id: Creating...
aws_security_group.sg_id: Creation complete after 5s [id=sg-068033be9b0d55c94]
aws_instance.ups_epc_ec2: Creating...
aws_vpc_security_group_ingress_rule.ingress_rule["80"]: Creating...
aws_vpc_security_group_ingress_rule.ingress_rule["8080"]: Creating...
aws_vpc_security_group_ingress_rule.ingress_rule["443"]: Creating...
aws_vpc_security_group_ingress_rule.ingress_rule["443"]: Creation complete after 1s [id=sgr-0aba6853d55134bd9]
aws_vpc_security_group_ingress_rule.ingress_rule["80"]: Creation complete after 1s [id=sgr-0120842041c63733b]
aws_vpc_security_group_ingress_rule.ingress_rule["8080"]: Creation complete after 1s [id=sgr-06651e7ce40b8a0d9]
aws_instance.ups_epc_ec2: Still creating... [00m10s elapsed]
aws_instance.ups_epc_ec2: Creation complete after 16s [id=i-09c58b8abf29cf567]

Apply complete! Resources: 5 added, 0 changed, 0 destroyed.

Outputs:

application_metadata = {
  "Monitoring" = false
  "application_name" = "UPS_EPC"
  "application_user_count" = 2345
}
application_ports = tolist([
  8080,
  8080,
  443,
  80,
])
ec2_info = {
  "ami_id" = "ami-0055977a6e828a4f4"
  "instance_type" = "t3.micro"
  "private_ip" = "172.31.18.236"
  "public_ip" = "54.145.197.181"
  "volume_size" = 22
}
first_application_ports = 8080