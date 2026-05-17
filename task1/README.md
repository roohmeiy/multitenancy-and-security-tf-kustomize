# Idempotency

The workflow is safe to run multiple times for the same tenant.

* Terraform uses remote state in GCS, so existing databases and users are detected automatically. Re-running the workflow results in:

```txt id="jlwm5n"
No changes. Infrastructure is up-to-date.
```

* Kubernetes manifests are declarative, so applying the same manifests again does not create duplicate resources.

* Generated manifest files remain unchanged unless tenant configuration or templates are modified.

---

# Scaling to 50+ Tenants

The workflow is fully data-driven using:

```txt id="jlwm0n"
tenants.yaml
```

Adding a new tenant only requires adding a new entry in this file.

The workflow dynamically:

* generates Terraform tfvars
* provisions databases using Terraform `for_each`
* renders Kubernetes manifests for every tenant

No workflow or Terraform code changes are required when onboarding additional tenants.

---
Note: For testing, tenant database passwords are defined in tenants.yaml. In a production environment, secrets should be generated dynamically and stored securely using a secrets management solution instead of being committed to the repository.
