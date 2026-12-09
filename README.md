# Terraform Learning

A practical, progressively organized Terraform learning repository covering Terraform fundamentals, AWS infrastructure, remote state, modules, and Azure.

> Learning repository: review every plan before applying. The examples can create billable cloud resources.

## Repository map

- `01-terraform-basics/` — provider, variables, outputs, data sources, lifecycle, and workflow.
- `02-aws-vpc/` — VPC, public subnet, internet gateway, route table, and security group.
- `03-aws-ec2/` — EC2 instance using an existing default VPC/subnet lookup.
- `04-aws-s3-iam/` — encrypted/versioned S3 bucket and an IAM role example.
- `05-remote-state/` — S3 + KMS remote-state design, locking, and bootstrap notes.
- `06-modules/` — reusable VPC module example.
- `07-azure/` — Azure Resource Group starter.
- `docs/` — commands, concepts, and safety checklist.

## Prerequisites

- Terraform CLI (recent 1.x release)
- AWS CLI and an AWS profile configured locally for AWS examples
- Azure CLI (`az login`) for Azure examples
- Git

Never commit cloud credentials, access keys, state files, plan files, or real `.tfvars` files.

## Typical workflow

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform destroy
```

Run commands from the individual example directory. `destroy` removes managed resources and should only be used when you intend to remove them.

## AWS authentication

Use an AWS CLI profile or environment-based credentials. Do not put access keys in `.tf` files.

```bash
aws configure
aws sts get-caller-identity
```

## Azure authentication

```bash
az login
az account show
```

Then work from `07-azure/`.

## Important

- Replace example names, regions, CIDRs, and IDs where appropriate.
- Check the estimated cost and the plan before applying.
- The remote backend must exist before Terraform can initialize against it.
- Backend configuration cannot use normal Terraform input variables. Supply backend settings using a `.hcl` file.
