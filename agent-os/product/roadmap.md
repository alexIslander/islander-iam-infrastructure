# Product Roadmap

1. [ ] Identity Lifecycle Blueprint — Define the canonical IAM data model (users, groups, lifecycle states) plus reusable Terraform modules and native scripts that provision and reconcile baseline entities across environments. `[M]`
2. [ ] RBAC Template Library — Publish a catalog of role definitions, policies, and least-privilege defaults organized by cloud/provider with automated validation tests. `[M]`
3. [ ] Permission Mapping Automation — Build workflows that map groups to roles/resources using declarative manifests and enforce them through CI-driven apply jobs. `[M]`
4. [ ] AWS Integration Pack — Wire the blueprint, RBAC templates, and mapping flows into AWS-specific modules, including IAM roles, policies, and account onboarding scripts. `[S]`
5. [ ] Azure Integration Pack — Adapt the automation patterns for Azure Active Directory, groups, and role assignments with parity to AWS deliverables. `[S]`
6. [ ] GCP Integration Pack — Extend support to Google Cloud IAM, service accounts, and project-level bindings with reusable modules. `[S]`
7. [ ] Keycloak & On-Prem Connectors — Provide recipes and scripts for Keycloak realms plus hooks for on-prem directories to share the same lifecycle flows. `[S]`
8. [ ] Entitlement Drift Detection — Implement scheduled compliance checks that diff desired versus actual permissions, surface alerts, and generate remediation bundles. `[M]`

> Notes
> - Order prioritizes the reusable IAM foundations before applying them to each provider.
> - Each feature delivers an end-to-end template or workflow that teams can apply directly from Devbox-driven automation.
