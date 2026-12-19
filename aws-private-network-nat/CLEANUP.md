# AWS cleanup checklist

**Use this only after the repository has been pushed and you have verified that the documentation and application file are present in GitHub.** This checklist removes the lab infrastructure and may interrupt access immediately.

The NAT Gateway is billable while it exists, including hourly and data-processing charges. Check current AWS pricing and your billing page; do not assume resources are free.

## Before deleting

- [ ] Confirm GitHub contains this project folder.
- [ ] Save any screenshots or notes you want to keep.
- [ ] Confirm there is no production workload using this VPC or its resources.
- [ ] Confirm the exact VPC and resource names before deleting anything.

## Suggested teardown order

Delete resources in dependency-aware order. AWS may require you to remove associations or dependencies first.

1. **EC2 instance** — terminate `private-app-server` after confirming nothing else is needed from it.
2. **NAT Gateway** — delete `srinivas-nat-gateway`. Wait until its state is `Deleted`.
3. **Elastic IP** — after the NAT Gateway is deleted and the address is no longer associated, release the Elastic IP allocation if it was allocated specifically for this lab. Do not release an address used by another resource.
4. **Route tables** — remove the private route table's default route to the NAT Gateway if still present. Disassociate custom route tables from subnets, then delete `private-rt` and `public-rt` if they were created only for this lab. The VPC's main route table cannot be deleted.
5. **Network ACLs** — disassociate custom NACLs and delete `private-nacl` and `public-nacl` if they were created only for this lab. Ensure each subnet has a valid NACL association (the default NACL is normally used after disassociation).
6. **Internet Gateway** — detach `srinivas-igw` from the VPC, then delete it.
7. **Subnets** — delete `private-subnet-1` and `public-subnet-1`.
8. **Security Group** — delete `private-app-sg` after the EC2 network interface is gone.
9. **VPC** — delete `srinivas-private-network` only after all dependent resources are removed.
10. **IAM role** — optionally detach `AmazonSSMManagedInstanceCore` and delete `EC2-SSM-Private-Role` if it was created only for this lab. IAM resources are global, not regional.

## Verify cleanup

- [ ] EC2 instance is terminated.
- [ ] NAT Gateway state is `Deleted`.
- [ ] Lab Elastic IP is released (if applicable).
- [ ] No lab-only load balancer, EBS volume, or snapshot remains.
- [ ] VPC and lab subnets are deleted if you intended a complete teardown.
- [ ] Check **Billing and Cost Management → Bills** and **Cost Explorer** for any remaining or delayed charges.

Do not delete shared resources or resources used by another project. If AWS reports a dependency, inspect the dependency rather than force-deleting unrelated resources.
