## Tech Stack

The IAM library is delivered as infrastructure-as-code modules and automation scripts. Individual sub-projects will own deeper provider-specific stacks, but every effort ships using a Devbox-based workflow so engineers can reproduce the environment on demand.

### Framework & Runtime
- **Application Framework:** Terraform module suites plus lightweight native scripts per provider
- **Language/Runtime:** Terraform CLI, Bash, and Python 3.12 (via Devbox) for orchestration utilities
- **Package Manager:** `uv`/`pip` for Python tooling, standard Terraform registry for modules

### Frontend
- **JavaScript Framework:** None — docs live in Markdown and are synced with Obsidian
- **CSS Framework:** N/A
- **UI Components:** N/A

### Database & Storage
- **Database:** Not applicable; IAM state stored via cloud-native services
- **ORM/Query Builder:** N/A
- **Caching:** N/A

### Testing & Quality
- **Test Framework:** Terraform `validate` plus targeted Python unit tests when scripts require them
- **Linting/Formatting:** `terraform fmt`, `tflint`, `shellcheck`, and `ruff`/`black` for Python helpers

### Deployment & Infrastructure
- **Hosting:** Applies IAM resources directly into AWS, Azure, GCP, and Keycloak targets
- **CI/CD:** GitHub Actions pipelines run plan/apply workflows and sync docs
- **Developer Environment:** [Jetify Devbox](https://www.jetify.com/devbox) to ensure consistent CLIs and `.env` loading

### Third-Party Services
- **Authentication:** Cloud-native IAM (AWS IAM, Azure Entra ID, GCP IAM, Keycloak)
- **Email:** N/A
- **Monitoring:** Cloud provider audit logs plus optional IAM drift reporting integrations
