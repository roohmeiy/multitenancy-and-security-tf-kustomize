terraform {
  backend "gcs" {
    bucket = "tenanthub-terraform-state"
    prefix = "tenant-provisioning"
  }
}