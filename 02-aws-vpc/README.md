# 02 — AWS VPC

Creates a VPC, public subnet, internet gateway, default route, route-table association, and a basic HTTP security group.

The HTTP ingress rule is intentionally broad for a simple lab. Do not copy it into production unchanged. Restrict ingress to trusted source ranges and add only required ports.

```bash
terraform init
terraform validate
terraform plan
terraform apply
terraform output
terraform destroy
```
