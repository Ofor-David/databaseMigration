variable "name_prefix" {
  description = "The name of the application for which the VPC is being created."
  type        = string
}

variable "az"{
  description = "a list of az for the securiy groups"
  type = list(string)
}