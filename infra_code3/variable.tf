variable "Instance_Unique_names" {
	description = "Instance_Unique_names"
	type = list(string)
	default = ["Development_${project}","SIT_${project}","PRE_RPOD_${project}"]
	validation = {
	condition = "length(var.Instance_Unique_names) = 3"
	error_message = " Instance_Unique_names count limit shouldn't be more than three."
	}
}

variable "tags" {
	description = "environment tags"
	type = map(string)
	default = " "
	
}
variable "project" {
	description = "Project name"
	type = string
	default = "Project_UPSEPC"
}

variable "enable_ec2" {
	description = "Create instances only when in deployment window."
	type = bool
	default = True
}
