resource "google_secret_manager_secret_iam_member" "tenant_secret_accessor" {
  secret_id = google_secret_manager_secret.tenant_secret.id

  role = "roles/secretmanager.secretAccessor"

  member = "serviceAccount:${google_service_account.tenant_gsa.email}"
}