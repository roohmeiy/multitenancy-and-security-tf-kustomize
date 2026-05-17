//create isolated Secret Manager secrets for each tenant.

resource "google_secret_manager_secret" "tenant_secret" {
  secret_id = "tenant-${var.tenant_name}-credentials"

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "tenant_secret_version" {
  secret = google_secret_manager_secret.tenant_secret.id

  secret_data = jsonencode({
    username = google_sql_user.tenant_user.name
    password = var.db_password
    database = google_sql_database.tenant_db.name
  })
}