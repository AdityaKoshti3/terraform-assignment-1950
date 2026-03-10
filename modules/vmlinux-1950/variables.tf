variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "storage_account_uri" {
  type = string
}

variable "tags" {
  type = map(string)
}