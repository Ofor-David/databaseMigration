variable "aws_access_key" {
  type = string
  description = "Access key id"
  sensitive = true
}

variable "aws_secret_key"{
  type = string
  description = "secret key"
  sensitive = true
}


variable "aws_region" {
  type = string
  description = "AWS region"
  default = "us-east-1"
}