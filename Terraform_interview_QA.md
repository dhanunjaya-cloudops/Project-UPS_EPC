# Terraform Interview Questions and Answers | Tasks 1 & 2

**Project:** UPS_EPC | **Cloud:** AWS | **Level:** Beginner to Intermediate  
**Practiced by:** Dhanunjaya Reddy  
**Topics:** Variables, precedence, data types, validation, EC2, security groups, outputs, and troubleshooting

> These are interview-ready explanations based on the Task 1 and Task 2 exercises. Deployment examples are learning evidence, not production approval.

## Task 1: Terraform Variables

### Q1. What is the difference between `variables.tf` and `terraform.tfvars`?

**Answer:** `variables.tf` commonly holds **input variable declarations**: name, type, description, default, and optional validation. `terraform.tfvars` supplies **values** for those declared inputs. Terraform does not require declarations to be in a file literally named `variables.tf`; this is a convention.

```hcl
# variables.tf
variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t3.micro"
}
```

```hcl
# terraform.tfvars
instance_type = "t3.small"
```

**Practical use:** Reuse the same EC2 resource code with different values for development, SIT, and production.

### Q2. What happens if a variable is declared without a default value?

**Answer:** It is required. Terraform accepts a value from a supported input source, prompts interactively if no value is available, or reports an error when input is disabled (for example in CI/CD).

```hcl
variable "instance_type" {
  type = string
}
```

```bash
terraform plan -var="instance_type=t3.micro"
terraform plan -input=false  # Fails if a required input is missing
```

### Q3. What is the difference between `instance_type = "t3.micro"` and `instance_type = var.instance_type`?

**Answer:** The first uses a **literal hardcoded value**. The second reads the resolved Terraform input variable, making the resource configurable without changing its implementation.

```hcl
resource "aws_instance" "web" {
  ami           = var.ami
  instance_type = var.instance_type
}
```

### Q4. What is Terraform input variable precedence?

**Answer:** For local Terraform CLI root-module input, from lower to higher precedence:

1. Variable `default`.
2. Environment variable such as `TF_VAR_instance_type`.
3. `terraform.tfvars`, then `terraform.tfvars.json` if present.
4. `*.auto.tfvars` and `*.auto.tfvars.json`, processed in lexical filename order.
5. `-var` and `-var-file` CLI arguments, in the order supplied (later overrides earlier).

**Practice scenario:**

```hcl
# variables.tf
variable "instance_type" {
  type    = string
  default = "t3.micro"
}
```

```hcl
# terraform.tfvars
instance_type = "t3.small"
```

```bash
export TF_VAR_instance_type="t3.medium"
terraform plan -var="instance_type=t3.large"
```

**Result:** `t3.large`, because the command-line assignment has the highest precedence in this example.

### Q5. What is the difference between `-var` and `-var-file`?

**Answer:** `-var` supplies one variable assignment; `-var-file` loads assignments from a file.

```bash
terraform plan -var="instance_type=t3.micro"
terraform plan -var-file="dev.tfvars"
```

`terraform.tfvars` loads automatically. An arbitrary filename such as `dev.tfvars` must be explicitly supplied unless renamed with an `.auto.tfvars` suffix.

### Q6. Why do we use variables in Terraform?

**Answer:** Variables reduce unnecessary hardcoding, improve module reusability, support different environments, and create a typed interface for infrastructure configuration. They help apply the DRY principle without duplicating resource definitions.

### Q7. What are Terraform outputs?

**Answer:** Outputs expose useful values from the root module or child modules, such as an EC2 instance ID or private IP.

```hcl
output "instance_id" {
  value = aws_instance.web.id
}

output "private_ip" {
  value = aws_instance.web.private_ip
}
```

Read them with `terraform output`. Values marked `sensitive` are hidden in normal CLI display, but can still exist in state, so state must be protected.

### Q8. Why avoid hardcoding an AMI ID?

**Answer:** AMI IDs are region-specific and image versions change. For production, use an approved AMI ID per region or a controlled lookup (for example AWS Systems Manager public parameters for Amazon Linux 2023). A dynamic latest-image lookup improves convenience but can introduce unexpected replacement during updates.

---

## Task 2: Terraform Data Types

### Q9. What is the difference between `list` and `set`?

**Answer:** A `list(T)` is ordered, allows duplicates, and supports numeric indexes. A `set(T)` contains unique elements, has no guaranteed order, and does not support positional indexing.

```hcl
variable "application_ports" {
  type    = list(number)
  default = [8080, 8080, 443, 80]
}

variable "unique_ports" {
  type    = set(string)
  default = ["8080", "8080", "443", "80"]
}
```

**Result:** `length(var.application_ports)` = **4**; `length(var.unique_ports)` = **3**.

### Q10. What is the difference between `map` and `object`?

**Answer:** A `map(T)` has string keys and values of one declared element type. An `object({...})` has named attributes with individually specified types.

```hcl
variable "tags" {
  type = map(string)
  default = {
    Project     = "UPS_EPC"
    Environment = "development"
  }
}

variable "ec2_config" {
  type = object({
    instance_type = string
    volume_size   = number
    monitoring    = bool
  })
  default = {
    instance_type = "t3.micro"
    volume_size   = 22
    monitoring    = false
  }
}
```

### Q11. Can a Terraform list contain different data types?

**Answer:** A typed list has **one common element type**, which may be `string`, `number`, `bool`, or a complex type. Terraform can convert compatible values to the required type. For a fixed sequence of different types, use a tuple.

```hcl
list(number)  # e.g. [80, 443, 8080]
list(string)  # e.g. ["dev", "sit", "prod"]
```

### Q12. What is the difference between `tuple` and `list`?

**Answer:** A list has elements of a common type and variable length. A tuple has a fixed number of positions, with a type declared for each position.

```hcl
variable "application_metadata" {
  type    = tuple([bool, string, number])
  default = [false, "UPS_EPC", 2345]
}
```

`var.application_metadata[0]` is a boolean; `[1]` is a string; `[2]` is a number.

### Q13. Why use `bool` variables?

**Answer:** Boolean inputs express enabled/disabled configuration clearly and can control resource arguments or conditional expressions.

```hcl
variable "enable_public_ip" {
  type    = bool
  default = false
}

# Inside aws_instance:
# associate_public_ip_address = var.enable_public_ip
```

### Q14. What happens to duplicate values in a set?

**Answer:** Duplicates are removed. Sets have no guaranteed order; never rely on a numeric index. For the input `"8080", "8080", "443", "80"`, the set contains **three** unique strings.

### Q15. Why are objects useful for reusable Terraform modules?

**Answer:** Objects group related settings into a typed interface. One EC2 module can receive a structured configuration for development, SIT, or production, while the resource code stays the same. Use named attributes instead of fragile positional indexes.

```hcl
module "ec2" {
  source = "./modules/ec2"
  config = {
    instance_type = "t3.micro"
    volume_size   = 22
    monitoring    = false
  }
}
```

This example assumes the child module declares a compatible `config` input.

### Q16. What is the purpose of Terraform variable validation?

**Answer:** It rejects unsupported values before infrastructure changes, providing actionable error messages.

```hcl
variable "volume_size" {
  type    = number
  default = 22
  validation {
    condition     = var.volume_size >= 8 && var.volume_size <= 100
    error_message = "Volume size must be between 8 and 100 GiB."
  }
}
```

### Q17. What does `for_each = var.unique_ports` do?

**Answer:** When `var.unique_ports` is a `set(string)`, Terraform creates one instance of that resource per unique port string. Instances are keyed, such as `rule["443"]` and `rule["8080"]`. It is not the same as generating nested blocks.

**Security note:** Do not open ports merely to demonstrate `for_each`. For the original Task 2, the ports were intended to be configuration data only.

### Q18. What is the difference between `terraform validate`, `plan`, and `apply`?

**Answer:**

- `terraform validate`: checks configuration syntax and internal consistency, not actual cloud deployment success.
- `terraform plan`: refreshes/read relevant data and previews proposed actions.
- `terraform apply`: executes the proposed changes after approval.

**UPS_EPC evidence:** Task 2 validation succeeded; the shared apply log reported **5 added, 0 changed, 0 destroyed**: one EC2 instance, one security group, and three ingress rules.

---

## AWS Troubleshooting and Production Questions

### Q19. Why did an EC2 instance have a public IP when the Terraform configuration requested `false`?

**Answer:** The selected default subnet had `MapPublicIpOnLaunch = true`, which normally auto-assigns public IPs. AWS also supports explicitly overriding subnet behavior at launch in supported configurations. Therefore, **the subnet setting alone is not a proven root cause** when `associate_public_ip_address = false` was explicitly requested. Verify the same instance's Terraform state, EC2 launch request, subnet, and primary network interface.

```bash
terraform state show aws_instance.ups_epc_ec2
aws ec2 describe-subnets --subnet-ids <subnet-id> --region us-east-1
aws ec2 describe-instances --instance-ids <instance-id> --region us-east-1
```

The user confirmed that differing instance IDs in the shared logs were due to destroying and recreating the practice infrastructure.

### Q20. How do you distinguish an auto-assigned public IPv4 from an Elastic IP?

**Answer:** Check `describe-instances` for the network interface public association and `describe-addresses` for Elastic IP allocations. In the shared exercise, `describe-addresses` returned `Addresses: []` and the interface showed `IpOwnerId: amazon`, supporting an auto-assigned public IPv4 interpretation.

### Q21. Why was `10.0.0.0/8` flagged in the security group review?

**Answer:** It is a broad private IPv4 range, not necessarily the exact VPC CIDR or an approved workload source. Task 2 required **no inbound rules**. A safer design removes unnecessary ingress and later permits only approved sources, ideally specific security groups or narrow CIDRs.

### Q22. What does `metadata_options { http_tokens = "required" }` do?

**Answer:** It requires IMDSv2 session tokens for EC2 instance metadata access, reducing exposure associated with IMDSv1. The reviewed instance reported `HttpTokens: optional`, so enabling the required setting was recommended.

### Q23. What was the AMI discrepancy in the exercise?

**Answer:** The original task required Amazon Linux 2023, but AWS `PlatformDetails` in the later instance description reported **Red Hat Enterprise Linux** for AMI `ami-0055977a6e828a4f4`. Always verify AMI owner, OS, architecture, and region before deployment.

### Q24. What production improvements would you make to this Terraform code?

**Answer:**

1. Use an approved, verified AMI and explicit subnet selection.
2. Remove unnecessary inbound rules and use least-privilege security groups.
3. Require IMDSv2 and explicitly configure EBS encryption.
4. Use typed variables, validation, consistent tagging, and descriptive resource names.
5. Review plans before applying; avoid routine `-auto-approve` in shared environments.
6. Store and protect Terraform state appropriately, commit `.terraform.lock.hcl`, and exclude secrets/state from Git.
7. Separate task/environment state to avoid accidental changes to unrelated infrastructure.

---

## Quick self-test (answer without looking above)

1. Which wins: default `t3.micro`, `terraform.tfvars` `t3.small`, `TF_VAR` `t3.medium`, or CLI `-var` `t3.large`?
2. What does `length(toset(["80", "80", "443"]))` return?
3. Why can't you reference a resource created with `for_each` as `aws_security_group.example.id` without a key or collection expression?
4. Why might an EC2 instance be replaced after changing an AMI?
5. Why does `terraform validate` not prove that an EC2 instance is securely deployed?

## References

- [Terraform input variables](https://developer.hashicorp.com/terraform/language/values/variables)
- [Terraform type constraints](https://developer.hashicorp.com/terraform/language/expressions/type-constraints)
- [Terraform `for_each`](https://developer.hashicorp.com/terraform/language/meta-arguments/for_each)
- [Terraform validation](https://developer.hashicorp.com/terraform/language/validate)
- [AWS EC2 public IPv4 behavior](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/working-with-ip-addresses.html)

---

**Revision method:** Explain each answer in 30–60 seconds, then show a small HCL example and one real AWS use case. Update this file after each completed practice task.
