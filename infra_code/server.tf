resource "aws_instance" "ups_epc" {
    ami =  "ami-0055977a6e828a4f4"
    instance_type = "t3.micro"
    vpc_security_group_ids = ["sg-04a1cf64959a54184"]

    tags = {
      project = "ups_epc"
      name : "ups_epc"
    }
    }


