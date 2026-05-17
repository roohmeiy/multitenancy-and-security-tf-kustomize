variable "tenant_name" {
  type = string
}

variable "db_instance_name" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "project_id" {
  type = string
}