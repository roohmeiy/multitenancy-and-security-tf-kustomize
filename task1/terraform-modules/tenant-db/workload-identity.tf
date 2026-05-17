//connect Kubernetes identity with GCP identity securely.

resource "google_service_account" "tenant_gsa" {
  account_id   = "${var.tenant_name}-gsa"
  display_name = "${var.tenant_name} GSA"
}

resource "google_service_account_iam_member" "workload_identity_binding" {
  service_account_id = google_service_account.tenant_gsa.name

  role = "roles/iam.workloadIdentityUser"

  member = "serviceAccount:${var.project_id}.svc.id.goog[${var.tenant_name}/${var.tenant_name}-sa]"
}