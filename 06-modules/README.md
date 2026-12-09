# 06 — Terraform modules

This example demonstrates a root module calling a reusable child module. The child module creates a VPC and one subnet.

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform destroy
```

A module is simply a set of Terraform configuration files in a directory. Inputs are declared as variables and useful results are exposed through outputs.
