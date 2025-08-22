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

variable "az_list"{
  type = list(string)
  description = "aws az to use"
  default = ["us-east-1a", "us-east-1b"]
}

variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}
variable "db_name" {
  description = "Initial database name to create in RDS"
  type        = string
  default     = "pagila"
}

variable "db_username" {
  description = "Master username for RDS"
  type        = string
  default     = "appadmin"
}

variable "db_password" {
  description = "Master password for RDS (use tfvars or env; do not commit real secrets)"
  type        = string
  sensitive   = true
}

variable "allowed_cidr" {
  description = "CIDR allowed to connect to RDS (use YOUR_PUBLIC_IP/32)"
  type        = string
  default     = "0.0.0.0/0" # LAB ONLY — replace with your_ip/32 before applying
}
