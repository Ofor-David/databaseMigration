variable "db_username" {
  description = "Master username for the RDS instance"
  type        = string
}
variable "db_password" {
  description = "Master password for the RDS instance"
  type        = string
  sensitive   = true
}
variable "db_name" {
  description = "Initial database name"
  type        = string
}

variable "sg_id"{
  description = "Security group ID for the RDS instance"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet ID(s) for the RDS instance"
  type        = list(string)
}