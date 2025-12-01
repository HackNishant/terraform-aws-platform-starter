# terraform-aws-platform-starter

A small, interview-friendly Terraform layout on AWS. It wires together a VPC, public subnets, a security group, and a single EC2 instance that installs **nginx** via user data so you can verify connectivity in a browser.

This is intentionally **simple**: no NAT gateways, no private subnets, no load balancers. The goal is readable modules and clear boundaries, not production completeness.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) `>= 1.5`
- An AWS account and credentials configured (for example [AWS CLI environment variables](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-envvars.html) or `~/.aws/credentials`)

## Quick start

```bash
cd terraform-aws-platform-starter
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars — set ssh_ingress_cidr to your public IP /32
terraform init
terraform plan
terraform apply
```

After apply, open `http://<instance_public_ip>` in a browser (allow a minute for user data). Terraform prints the IP in outputs.

## Repository layout

| Path | Role |
|------|------|
| `main.tf` | Composes modules and reads AZs from the account |
| `variables.tf` / `outputs.tf` | Root interface |
| `versions.tf` / `providers.tf` | Terraform and AWS provider constraints |
| `terraform.tfvars.example` | Sample non-secret inputs |
| `modules/vpc` | VPC and Internet Gateway |
| `modules/subnets` | Public subnets, public route table, IGW default route |
| `modules/security_groups` | Instance security group (SSH + optional HTTP) |
| `modules/ec2` | Single web host (Amazon Linux 2023, nginx) |
| `docs/architecture.mmd` | High-level Mermaid diagram (open in any Mermaid viewer) |

## Module notes

**VPC** — Creates the VPC with DNS hostnames/support enabled and attaches an Internet Gateway. Everything else hangs off this module’s outputs.

**Subnets** — Builds one public subnet per entry in `public_subnet_cidrs`, up to the number of AZs used (two in this starter). Subnets get `map_public_ip_on_launch` and share one public route table pointing to the IGW.

**Security groups** — One security group for the demo instance. SSH is always opened to `ssh_ingress_cidr`. HTTP from `0.0.0.0/0` is optional via `enable_http_from_internet` (useful for a quick lab; turn off for stricter demos).

**EC2** — Picks the latest Amazon Linux 2023 x86_64 AMI, attaches the subnet and security group, and runs a short user data script to install nginx and drop a simple `index.html`.

## Architecture diagram

See [`docs/architecture.mmd`](docs/architecture.mmd). Paste the file into [Mermaid Live Editor](https://mermaid.live/) or use your IDE’s Mermaid preview if available.

## Cost and safety

- Default instance size is `t3.micro` (often within Free Tier limits where applicable; check current AWS pricing and eligibility).
- Opening SSH to `0.0.0.0/0` in the example tfvars is **not** recommended; it exists only so `terraform apply` works before you customize the file.

## Future improvements (good talking points in interviews)

- Add **private subnets**, **NAT gateway(s)** (or NAT instance), and move workloads private with only load balancers public.
- Split **security group rules** into dedicated `aws_vpc_security_group_ingress_rule` / egress resources (clearer diffs, easier rule management).
- Add **IAM instance profile** with least privilege instead of relying on the default instance profile absence pattern for SSM.
- Use **SSM Session Manager** instead of SSH where possible; remove port 22 from the security group.
- Introduce **remote state** (S3 + DynamoDB lock) and optional **CI** pipeline (`terraform fmt`, `validate`, `plan`) for team workflows.
- Parameterize **AMI strategy** (SSM parameter, golden AMI pipeline) instead of only `data.aws_ami`.
- Add **ALB + target group + health checks** and second instance for a minimal highly available pattern.

## License

Use freely for learning and portfolio work. Add your own `LICENSE` if you redistribute.
