# multi-cloud-terraform

Production-oriented Terraform layouts for **AWS**, **GCP**, and **Azure** with shared modules for AWS networking, compute, and object storage.

## Architecture

| Cloud | Networking | Compute | Storage | Database |
|-------|------------|---------|---------|----------|
| AWS | VPC, public/private subnets, NAT | EC2 (module) | S3 (module) | RDS PostgreSQL 15 |
| GCP | VPC, subnet, firewall | GCE | GCS | Cloud SQL PostgreSQL 15 |
| Azure | VNet, subnet, NSG | Linux VM | Storage Account + container | Azure SQL |

Shared modules under `modules/` target the **AWS** provider and are consumed by `aws/`. GCP and Azure stacks use native resources with the same naming and tagging conventions.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.5
- Cloud CLI credentials configured:
  - **AWS**: `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` or AWS CLI profile
  - **GCP**: `GOOGLE_APPLICATION_CREDENTIALS` or `gcloud auth application-default login`
  - **Azure**: `az login` and subscription set

## Quick start

```bash
# Choose active cloud (writes .cloud-target)
./scripts/switch-cloud.sh aws

# Initialize and plan
make init-aws
make plan CLOUD=aws

# Or per cloud
make init-gcp
make plan CLOUD=gcp
```

Copy and edit variable files before apply:

```bash
cp aws/terraform.tfvars.example aws/terraform.tfvars
terraform -chdir=aws plan -var-file=terraform.tfvars
```

## Required variables

| Cloud | Required |
|-------|----------|
| AWS | `s3_bucket_name`, `db_password` |
| GCP | `gcp_project_id`, `gcs_bucket_name`, `db_password` |
| Azure | `storage_account_name`, `sql_admin_password` |

## Makefile targets

| Target | Description |
|--------|-------------|
| `init-aws` / `init-gcp` / `init-azure` | `terraform init` for that root |
| `plan` | Plan active cloud (`CLOUD=` override) |
| `apply` | Apply active cloud |
| `validate` | Validate all roots and modules |
| `fmt` | Format all `.tf` files |
| `switch-aws` / `switch-gcp` / `switch-azure` | Run `scripts/switch-cloud.sh` |

## CI

GitHub Actions workflow `.github/workflows/ci.yml` runs `terraform init -backend=false` and `terraform validate` for each cloud root and shared module.

## Security notes

- S3/GCS/Storage accounts block public access by default where supported.
- RDS/Cloud SQL/Azure SQL are not publicly exposed (AWS/GCP private networking; Azure uses firewall rules).
- EC2/GCE use encrypted disks; IMDSv2 required on AWS.
- Never commit `terraform.tfvars` or secrets; use `.gitignore` and a secret manager in production.

## Project layout

```
multi-cloud-terraform/
├── aws/                 # VPC, EC2, S3, RDS
├── gcp/                 # Compute, GCS, Cloud SQL
├── azure/               # VM, Storage, SQL
├── modules/
│   ├── networking/      # AWS VPC
│   ├── compute/         # AWS EC2
│   └── storage/         # AWS S3
├── scripts/
│   └── switch-cloud.sh
├── .github/workflows/ci.yml
├── Makefile
└── README.md
```

## License

MIT
