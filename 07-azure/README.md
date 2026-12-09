# 07 — Azure Terraform starter

This is the starting point for the Azure learning track: Terraform configures the AzureRM provider and creates one Resource Group.

Authenticate first:

```bash
az login
az account show
```

Then:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```

This example creates an Azure resource and may be subject to subscription limits or policy. Review the plan and delete the Resource Group when finished.
