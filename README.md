# innovatesmart-project

Minimal scaffold for Project Bedrock (InnovateMart) — mandatory requirements only.

Contents:
- terraform/: Terraform code to create VPC, EKS, and IAM user (minimal examples).
- k8s/: Kubernetes manifests (namespaces, RBAC, in-cluster deps, and your app under k8s/app/).
- .github/workflows/: GitHub Actions workflow for Terraform CI/CD.
- scripts/: helper scripts to install helm charts and deploy the app.
- docs/: architecture diagram and the short deployment guide PDF (placeholder repo link).

**How to use (quick):**
1. Edit terraform/variables.tf to set your region, AZs, and CIDR blocks.
2. Push this repo to GitHub and configure the GitHub Actions secrets (AWS_ROLE_TO_ASSUME, AWS_REGION).
3. Run the CI pipeline or locally run `terraform init && terraform apply` to create infra.
4. Update kubeconfig and deploy the k8s manifests (see docs/ for details).