# Product Mission

## Pitch
Islander IAM Infrastructure is a centralized IAM configuration library that helps platform engineers, developers, and DevOps teams launch consistent access controls across multi-cloud and on-prem estates by providing reusable Terraform modules, native scripts, and automated workflows that enforce least privilege.

## Users

### Primary Customers
- **Platform Engineering Teams**: Need a single source of truth for IAM baselines that work across AWS, Azure, GCP, and Keycloak.
- **DevOps & SRE Teams**: Require automated provisioning flows that keep infra changes moving quickly without sacrificing compliance.

### User Personas
**Platform Engineer** (30s)
- **Role:** Owns identity lifecycle services for the organization.
- **Context:** Balances cloud growth with regulatory and audit requirements.
- **Pain Points:** Inconsistent IAM implementations per environment, manual policy reviews, and drift between staging and production.
- **Goals:** Ship standardized IAM blueprints, cut onboarding time for teams, and maintain provable access governance.

**DevOps Engineer** (20s-40s)
- **Role:** Integrates infrastructure-as-code pipelines with application delivery.
- **Context:** Needs self-serve scripts that unblock developers while respecting guardrails.
- **Pain Points:** Duplicated effort across clouds, brittle scripts for RBAC updates, and unclear ownership of permissions.
- **Goals:** Automate provisioning, map permissions to roles programmatically, and reduce change lead time.

## The Problem

### Fragmented Identity Lifecycle
Each cloud provider handles user creation, group management, and lifecycle hooks differently, leading to manual work, configuration drift, and audit gaps.

**Our Solution:** Ship consistent Terraform modules and scripts that codify provisioning flows, version them, and reuse them across environments.

### Inconsistent Access Controls
Teams reinvent roles, policies, and permission mappings for every project, making least-privilege enforcement impractical and approvals slow.

**Our Solution:** Provide a curated RBAC catalog with entitlement mapping, policy templates, and automated workflows that attach groups to roles per environment.

## Differentiators

### Multi-Cloud Parity
Unlike ad-hoc playbooks or single-cloud tools, we provide aligned patterns for AWS, Azure, GCP, and Keycloak, so security controls stay consistent regardless of where workloads run.

### Automated Governance
Instead of relying on tickets and manual reviews, we bundle lifecycle automation, RBAC definitions, and entitlement mapping into auditable pipelines that meet least-privilege expectations by default.

## Key Features

### Core Features
- **Identity Lifecycle Automation:** Provision and deprovision users and groups with Terraform modules plus native scripts tailored for each provider.
- **RBAC Definition Library:** Version-controlled role and permission templates that encode least-privilege defaults and environment-aware variants.
- **Resource Mapping Blueprints:** Declarative mappings that attach groups to roles and resources programmatically across clouds.

### Collaboration Features
- **Self-Serve Kickoff Kits:** Devbox-ready starter scripts that help developers bootstrap IAM integrations without deep research.
- **Approval-Ready Change Bundles:** Opinionated workflows that package provisioning, RBAC updates, and entitlement changes for review.

### Advanced Features
- **Entitlement Management Automation:** Scheduled jobs reconcile desired versus actual permissions and flag drift.
- **Extensible Provider Support:** Modular architecture to extend IAM footprints to future providers or on-prem directories without rewriting baselines.
