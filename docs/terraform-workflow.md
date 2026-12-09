# Terraform workflow and concepts

## Core building blocks

- **Provider:** plugin used to manage an API, such as `hashicorp/aws` or `hashicorp/azurerm`.
- **Resource:** infrastructure Terraform creates or manages.
- **Variable:** input used to parameterize a configuration.
- **Output:** useful value exposed after an apply.
- **Data source:** reads information about infrastructure that already exists.
- **Module:** reusable group of Terraform configuration files.
- **State:** Terraform's record mapping configuration to real infrastructure.

## Standard commands

```bash
terraform version
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
terraform output
terraform state list
terraform destroy
```

`terraform init` initializes providers and the backend. `plan` previews proposed changes. `apply` makes the changes. Always inspect the plan first.

## Useful troubleshooting sequence

1. Confirm the working directory and files.
2. Check `terraform version` and provider requirements.
3. Run `terraform fmt -recursive`.
4. Run `terraform init` if providers/backend need initialization.
5. Run `terraform validate`.
6. Read the first meaningful error in `terraform plan`.
7. Check cloud identity and permissions (`aws sts get-caller-identity` or `az account show`).

## State safety

State can contain sensitive values. Keep it out of Git, restrict access, enable encryption and versioning for remote state, and use locking to prevent concurrent operations.
