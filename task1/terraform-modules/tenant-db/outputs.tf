output "database_name" {
  value = google_sql_database.tenant_db.name
}

output "database_user" {
  value = google_sql_user.tenant_user.name
}