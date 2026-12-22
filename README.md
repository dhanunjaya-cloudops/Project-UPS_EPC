# Project-UPS_EPC
APPLICATION UPS_EPC

# UPS_EPC | Terraform AWS Infrastructure Practice

![Terraform](https://img.shields.io/badge/IaC-Terraform-7B42BC) ![AWS](https://img.shields.io/badge/Cloud-AWS-FF9900) ![Status](https://img.shields.io/badge/Tasks-1%20%26%202%20Practiced-blue)

> Hands-on Infrastructure as Code learning project by **Dhanunjaya Reddy**. This repository documents incremental Terraform exercises on AWS, with code reviews, deployment evidence, troubleshooting, and production-minded improvements.

## 1. Project overview

**Application/project:** UPS_EPC  
**Cloud:** Amazon Web Services (AWS)  
**Infrastructure tool:** Terraform (HashiCorp AWS provider)  
**Practice region:** `us-east-1`  
**Environment:** Development

The goal is to move from basic Terraform variables to reusable, secure AWS infrastructure, using a practical **implement → validate → review → improve** workflow.

> **Scope:** This README documents Task 1 and Task 2 only. Docker and later Terraform topics are planned, not claimed as completed.

## 2. Learning objectives and progress

| Task | Topic | Learning objective | Evidence / status |
|---|---|---|---|
| 1 | Terraform input variables | Parameterize EC2 configuration and outputs | Code submitted and reviewed; deployment evidence not retained here |
| 2 | Terraform data types | Apply primitive and complex types, validation, and AWS resource references | `terraform validate` succeeded; `terraform apply` created 5 resources |
| 3 | `count` and `count.index` | Create multiple indexed EC2 resources | Planned |
| Later | `for_each`, dynamic blocks, conditions, state, environments, provisioners | Progress toward reusable infrastructure | Planned |
| Later | Docker | Build, run, secure, and deploy container images | Planned |

## 3. Repository structure

Suggested layout (adapt to the actual folder names in this repository):

```text
Project-UPS_EPC/
├── README.md
├── Dockerfile
└── infra_code/
    ├── task-01/
    │   ├── provider.tf
    │   ├── main.tf
    │   ├── variables.tf
    │   ├── terraform.tfvars.example
    │   └── outputs.tf
    └── task-02/
        ├── provider.tf
        ├── main.tf
        ├── variables.tf
        ├── terraform.tfvars.example
        └── outputs.tf
```

Each task should have an isolated Terraform working directory and state. The layout above is a recommendation, not a verified inventory of the repository.

## 4. Prerequisites

- AWS account and an IAM identity with permissions appropriate for EC2, VPC lookup, security groups, and EBS.
- Terraform CLI and AWS CLI installed.
- AWS credentials configured using an AWS profile, IAM Identity Center, or another supported credential chain. **Do not hardcode credentials.**
- An existing default VPC and suitable subnet in `us-east-1` for these exercises.
- Awareness of EC2, EBS, and public IPv4 charges.

```bash
terraform version
aws --version
aws sts get-caller-identity
```

## 5. Task 1: Variables and EC2

### Requirements

- Configure the AWS provider and region using an input variable.
- Declare variables for AMI, instance type, security group ID, tags, EBS volume size, and volume type.
- Create an `aws_instance` resource with a configurable `root_block_device`.
- Expose useful outputs, such as instance ID, private IP, and public IP.
- Use a `.tfvars` file to separate configuration values from resource code.

### Concepts practiced

| Concept | Example |
|---|---|
| Variable declaration | `variable "instance_type" { type = string }` |
| Variable reference | `instance_type = var.instance_type` |
| Numeric variable | `volume_size = 23` |
| Tag map | `tags = var.tags` |
| Resource output | `aws_instance.ups_epc.id` |

### Key lessons from review

1. Use `number`, not `string`, for EBS size and add minimum-size validation.
2. `variables.tf` **declares** inputs; `terraform.tfvars` **assigns** input values.
3. `terraform.tfvars` loads automatically; arbitrary names require `-var-file` (or the `.auto.tfvars` suffix).
4. Hardcoded AMI and security group IDs limit portability across regions/accounts.
5. Do not commit state files, secrets, or sensitive variable values.

**Outcome:** Basic EC2 resource configuration and variable references were implemented and reviewed. The original code required improvements in data types, validation, and portability.

## 6. Task 2: Terraform data types

### Requirements and implementation

| Type | Practice use | Result |
|---|---|---|
| `string` | EC2 instance type and AMI ID | Implemented |
| `number` | Root EBS volume size | Implemented with validation |
| `bool` | Public IP preference | Implemented in an `object` |
| `list(number)` | Application ports | Implemented; duplicates preserved |
| `set(string)` | Unique ports | Implemented; duplicates removed |
| `map(string)` | EC2 and security group tags | Implemented |
| `object` | Region, public IP preference, EBS type | Implemented |
| `tuple([bool, string, number])` | Application metadata | Implemented and indexed in outputs |

### Representative variable examples

```hcl
variable "application_ports" {
  type    = list(number)
  default = [8080, 8080, 443, 80]

  validation {
    condition     = alltrue([for port in var.application_ports : port >= 1 && port <= 65535])
    error_message = "Ports must be between 1 and 65535."
  }
}

variable "unique_ports" {
  type    = set(string)
  default = ["8080", "8080", "443", "80"]
}

variable "ec2_config" {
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
  type    = tuple([bool, string, number])
  default = [false, "UPS_EPC", 2345]
}
```

**Collection learning:** `length(var.application_ports)` is **4**, while `length(var.unique_ports)` is **3**. A list preserves duplicates and order; a set removes duplicates and does not guarantee order.

### Deployment evidence

The shared execution logs showed:

```text
Success! The configuration is valid.
Plan: 5 to add, 0 to change, 0 to destroy.
Apply complete! Resources: 5 added, 0 changed, 0 destroyed.
```

Resources created in that apply:

- 1 EC2 instance (`t3.micro`)
- 1 security group
- 3 TCP ingress rules (ports `80`, `443`, `8080`, source `10.0.0.0/8`)

Observed EC2 configuration:

| Property | Observed value |
|---|---|
| Region | `us-east-1` |
| VPC | `vpc-0eb05d99e2e5ea941` |
| Instance type | `t3.micro` |
| Root EBS | 22 GiB, `gp3` |
| Public IPv4 | Assigned in the shared deployment output |
| Example application name | `UPS_EPC` |
| First application port | `8080` |

> The user later destroyed the earlier infrastructure and created a new instance. IDs and IPs can therefore differ between CLI outputs; the values above are historical evidence, **not a current live inventory**.

### Troubleshooting investigation: Unexpected public IP

- Terraform configuration specified `associate_public_ip_address = false`.
- The deployed instance nonetheless showed an Amazon-owned public IPv4 address.
- `aws ec2 describe-addresses` returned no Elastic IP for the queried instance.
- The selected default subnet had **`MapPublicIpOnLaunch = true`**, confirmed during troubleshooting.
- The instance IDs differed between outputs because the original infrastructure was destroyed and recreated.

**Learning:** A default subnet commonly auto-assigns public IPs. However, an explicitly passed `false` setting can override that subnet default in supported launch scenarios. The subnet setting alone **does not conclusively explain** the discrepancy. A definitive RCA would require checking the exact launch request, Terraform state for the same instance, and primary network interface configuration.

Useful diagnostic commands:

```bash
terraform state show aws_instance.ups_epc_ec2

aws ec2 describe-subnets   --subnet-ids <subnet-id>   --region us-east-1   --query 'Subnets[].{SubnetId:SubnetId,AutoPublicIP:MapPublicIpOnLaunch}'

aws ec2 describe-instances   --instance-ids <instance-id>   --region us-east-1   --query 'Reservations[].Instances[].{ID:InstanceId,PublicIP:PublicIpAddress,Subnet:SubnetId}'
```

### Security findings and remediation backlog

| Finding | Why it matters | Recommended action | Status |
|---|---|---|---|
| Ingress from `10.0.0.0/8` on ports 80/443/8080 | Broad private CIDR is not the same as an approved application source | Remove ingress rules for Task 2, or replace with approved CIDRs/security-group references for a future networking task | **Not confirmed remediated** |
| Public IPv4 present | Unexpected relative to requested setting; potential cost and exposure | Verify actual instance and launch settings; select an appropriate subnet explicitly | **RCA open** |
| Instance metadata `HttpTokens = optional` | IMDSv1 remains available | Set `metadata_options { http_tokens = "required" }` | **Recommended** |
| AMI platform shown as Red Hat Enterprise Linux | Does not match original Amazon Linux 2023 requirement | Select and verify an approved Amazon Linux 2023 AMI | **Recommended** |
| AMI ID hardcoded as variable default | Region/account portability and lifecycle risks | Use a controlled AMI lookup or approved image mapping | **Recommended** |
| No explicit subnet selection | Less predictable placement | Select a subnet in the intended VPC | **Recommended** |
| EBS encryption not explicitly set | Encryption behavior depends on account defaults | Explicitly require encryption where applicable | **Recommended** |

**Do not treat a successful `terraform apply` as production security approval.**

## 7. Standard Terraform workflow

Run from the appropriate task directory:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"
terraform output
```

Prefer reviewing the plan rather than using `-auto-approve` during learning. To remove resources after testing:

```bash
terraform plan -destroy -var-file="terraform.tfvars"
terraform destroy -var-file="terraform.tfvars"
```

Only destroy infrastructure belonging to the intended practice state. AWS charges may continue until resources are removed.

## 8. Git and Terraform hygiene

Suggested `.gitignore`:

```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfplan
crash.log
crash.*.log
*.tfvars
!*.tfvars.example
*.tfvars.json
!*.tfvars.json.example
```

Commit `.terraform.lock.hcl` to lock provider selections. Do not commit AWS access keys, passwords, private keys, or real secrets. If state or secrets were ever committed, removing the files from the latest commit is not enough; review Git history and rotate exposed credentials.

## 9. Interview and revision notes

1. **`variables.tf` vs `terraform.tfvars`:** declaration vs value assignment.
2. **No default value:** the input is required; interactive Terraform can prompt, whereas `-input=false` fails if the value is missing.
3. **Hardcoded vs variable:** `"t3.micro"` is a literal; `var.instance_type` reads the resolved input value.
4. **List vs set:** lists preserve order/duplicates; sets contain unique values without index-based access.
5. **Map vs object:** maps have one declared element type; objects can define differently typed named attributes.
6. **List vs tuple:** lists have a common element type; tuples specify types position by position.
7. **Boolean:** useful for optional infrastructure behavior, such as public IP assignment or monitoring.
8. **Object for modules:** groups related, typed configuration into one reusable interface.
9. **`for_each` over a set:** one resource instance per unique string value, addressed by key.
10. **Plan vs apply:** plan previews intended actions; apply performs them.

## 10. Next steps

- [ ] Confirm the unwanted ingress rules have been removed or appropriately restricted.
- [ ] Reconcile the public IP discrepancy for a single, matching instance/state.
- [ ] Improve AMI selection, subnet selection, IMDSv2, and EBS encryption.
- [ ] Add final outputs for instance ID and unique ports.
- [ ] Complete **Task 3: `count` and `count.index`** using multiple EC2 instances and indexed naming.
- [ ] Continue with dynamic blocks, conditions, remote state, multiple environments, and Docker.

## 11. References

- [Terraform input variables](https://developer.hashicorp.com/terraform/language/values/variables)
- [Terraform type constraints](https://developer.hashicorp.com/terraform/language/expressions/type-constraints)
- [Terraform `for_each`](https://developer.hashicorp.com/terraform/language/meta-arguments/for_each)
- [AWS EC2 public IPv4 assignment](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/working-with-ip-addresses.html)
- [AWS Terraform security group ingress rules](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc_security_group_ingress_rule)

---

**Author:** Dhanunjaya Reddy  
**Purpose:** Hands-on DevOps learning and documented AWS Terraform practice.  
**Documentation status:** Task 1 and Task 2 reviewed; Task 2 deployed successfully with security and networking follow-up items recorded.




## Practical commands
docker --version
docker info
docker pull nginx
docker images
docker run -d --name webserver -p 8080:80 nginx
docker ps
docker ps -a
docker stop webserver
docker start webserver
docker rm -f webserver

## Docker Images and Dockerfile
|#|	Concept	|What You Should Learn|
|:--|:---------------:|---------------:|
|1|Dockerfile |	Creating custom Docker images|
|2|	FROM	|Selecting a base image|
|3|	RUN	|Executing build commands|
|4|	CMD|	Defining default container commands|
|5|	ENTRYPOINT|	Configuring container executables|
|6|	COPY vs ADD|	Adding files into images|
|7|	WORKDIR|	Setting the working directory|
|8|	ENV vs ARG|	Runtime environment vs build arguments|
|9|	EXPOSE|	Documenting container ports|
|10|	USER|	Running containers as non-root|
|11|	Multi-stage Builds|	Reducing image size|
|12|	.dockerignore|	Excluding unnecessary build files|
|13|	Image Tagging|	Managing image versions|
|14|	Build Cache|	Optimizing Docker builds|
