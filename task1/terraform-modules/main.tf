module "tenant_db" {
  for_each = var.tenants

  source = "./tenant-db"

  tenant_name      = each.key
  db_instance_name = var.db_instance_name
  db_password      = each.value.db_password
  project_id       = var.project_id
}