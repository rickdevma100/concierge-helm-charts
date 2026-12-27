# concierge-helm-charts

OCI Helm charts for the Multi-Tenant Hermes Personal Concierge platform, packaged and pushed to `ghcr.io/rickdevma100/concierge-charts`.

## Charts

- `charts/concierge-tenant-bootstrap`: Creates a tenant `Namespace` (`concierge-<slug>`) with Pod Security labels and a locked-down ArgoCD `AppProject` (`clusterResourceWhitelist: []`).
- `charts/concierge-platform`: Shared platform services (`concierge-llm-router`, stateless Google `oauth-relay`, `searxng`, `cloudflared` wildcard tunnel, and OpenBao `ExternalSecret` wiring).
- `charts/concierge-silo`: Complete per-tenant isolated stack (PostgreSQL `pgvector`, Redis, hardened Hermes Agent, Core 4 MCP Suite + Approval Gate, `ExternalSecret`, default-deny `NetworkPolicy`, `ResourceQuota`, `Ingress`, daily MinIO backup `CronJob`, and V2 module toggles).

## Packaging & Pushing to GHCR

```bash
for chart in concierge-tenant-bootstrap concierge-platform concierge-silo; do
  helm lint "charts/${chart}"
  helm package "charts/${chart}" -d dist/
done
helm push dist/*.tgz oci://ghcr.io/rickdevma100/concierge-charts
```
