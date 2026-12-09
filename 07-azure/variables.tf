variable "resource_group_name" {
  type        = string
  description = "Azure Resource Group name."
  default     = "rg-terraform-learning"
}

variable "location" {
  type        = string
  description = "Azure region."
  default     = "Central India"
}
