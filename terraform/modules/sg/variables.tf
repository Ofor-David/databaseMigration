variable "name_prefix"{
    description = "Prefix for resource names"
    type        = string
}

variable "allowed_cidr"{
    description = "CIDR blocks allowed to access the resources"
    type        = list(string)
}

variable "vpc_id" {
    description = "VPC ID where the security group will be created"
    type        = string
}