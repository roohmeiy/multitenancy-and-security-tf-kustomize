locals {
  tenant_safe = replace(var.tenant_name, "-", "_")
}

resource "google_sql_database" "tenant_db" {
  name     = "${local.tenant_safe}_db"
  instance = var.db_instance_name
}

resource "google_sql_user" "tenant_user" {
  name     = "${local.tenant_safe}_user"
  instance = var.db_instance_name
  password = var.db_password
}