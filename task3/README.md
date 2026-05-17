# Task 3 — Infra Change Visibility

One real scenario where the PR diff workflow would have prevented a production issue is an accidental modification to a NetworkPolicy. A developer may unintentionally remove the PostgreSQL egress rule while updating tenant isolation policies. The raw Git diff might look small and easy to overlook, but the rendered Kubernetes diff would clearly show that database access for tenant workloads was being removed. Without detecting this change before merge, applications in production could lose database connectivity and become unavailable.

The PR diff workflow helps reviewers see the final rendered Kubernetes manifests before deployment, making infrastructure changes more transparent and reducing the risk of unnoticed breaking changes reaching production.