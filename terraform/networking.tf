
# Existing default VPC
data "aws_vpc" "existing" {
  id = "vpc-067133619bcf480f9"
}

# Existing subnet in ap-south-1a
data "aws_subnet" "subnet_1a" {
  id = "subnet-0a72bd2c4d45ccb3d"
}

# Existing subnet in ap-south-1b
data "aws_subnet" "subnet_1b" {
  id = "subnet-04f2022a8e6c79cd9"
}

# Existing subnet in ap-south-1c
data "aws_subnet" "subnet_1c" {
  id = "subnet-04d8c5f3617bae491"
}

