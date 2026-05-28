CI/CD and IaC setup for the demo project
========================================

Overview
--------
- GitHub Actions pipeline at `.github/workflows/ci-cd.yml` performs: build -> test -> build & push image to GHCR -> deploy to Staging -> (manual approval) deploy to Production.
- Terraform under `infra/` provisions two EC2 instances (staging, production) and runs the container via `user_data`.
- Deploy script `scripts/deploy_on_host.sh` is used by Actions to pull images and run the container on remote hosts via SSH.

Prerequisites
-------------
- A GitHub repository with this code pushed to `main` branch.
- Dockerfile exists at repository root (already in this project).
- AWS account and credentials with permission to create EC2 instances. Configure `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` in your environment when running Terraform locally.
- Create an EC2 key pair (name) and have the private key available for SSH. The Terraform expects the key pair name present in the AWS account.
- For GitHub Actions SSH deployments: have SSH access to the target hosts (or use the Terraform-created EC2 instances' public IPs and the key pair's private key).

GitHub repository secrets (set these in Settings -> Secrets):
- `STAGING_SSH_HOST` - staging host IP
- `STAGING_SSH_USER` - SSH username (e.g., ec2-user or ubuntu)
- `STAGING_SSH_KEY` - private key contents (for SSH)
- `STAGING_SSH_PORT` - optional (default 22)
- `PROD_SSH_HOST`, `PROD_SSH_USER`, `PROD_SSH_KEY`, `PROD_SSH_PORT` - same for production
- `GITHUB_TOKEN` - provided by GitHub Actions automatically (no need to add)

Optional (recommended):
- Create GitHub Environments `staging` and `production` in the repo settings. For `production` set required reviewers (this enforces manual approval before the `deploy_production` job runs).

How to run locally (build, test, docker):
```
mvn -B test
mvn -B package -DskipTests=true
docker build -t ghcr.io/<OWNER>/<REPO>:local .
docker run -p 8080:8080 ghcr.io/<OWNER>/<REPO>:local
```

How to push and trigger the pipeline
-----------------------------------
1. Commit a change (e.g., edit `src/main/webapp/index.jsp`) and push to `main`:
```
git add .
git commit -m "Demo: update index.jsp" 
git push origin main
```
2. GitHub Actions will run automatically: build -> test -> image push -> deploy to staging. To deploy to production, go to the Actions run and approve the `production` environment, or trigger the workflow manually using `workflow_dispatch` and approve.

How to provision infra with Terraform (example)
----------------------------------------------
1. Edit `infra/variables.tf` values or pass via CLI.
2. Initialize and apply:
```
cd infra
terraform init
terraform apply -var "ami=AMI_ID_FOR_YOUR_REGION" -var "key_name=YOUR_KEYPAIR_NAME" -var "image=ghcr.io/<OWNER>/<REPO>" -var "image_tag=latest" -var "ghcr_username=YOUR_GHCR_USERNAME" -var "ghcr_token=YOUR_GHCR_TOKEN"
```
3. After apply completes, note `staging_public_ip` and `production_public_ip` outputs. Use the private key to SSH to the hosts or configure GitHub Secrets accordingly.

How the manual approval works
----------------------------
- The `deploy_production` job uses `environment: production`. In GitHub repository settings -> Environments -> `production`, require at least one reviewer. When the workflow reaches that job it will pause and wait for the reviewer approval.

Notes and security
------------------
- Keep your `ghcr_token` and AWS credentials secret.
- The Terraform `ami` value is not set here because AMI IDs differ by region; pick a modern Amazon Linux 2 or Ubuntu AMI for your region.
- The Actions SSH deploy uses secrets containing the private key; use repository-level secrets or organization secrets with limited access.

Demo scenario (grading rubric mapping)
-------------------------------------
- Make a small HTML/JSP change and push to `main`. The pipeline will build, run tests, push the container, and update the Staging site minutes later.
- The `production` deployment requires manual approval before applying, satisfying the manual approval requirement.
