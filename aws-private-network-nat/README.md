# AWS Private Network with NAT Gateway and Systems Manager

A hands-on AWS networking project built manually in the AWS Console. It demonstrates how a private EC2 instance can reach the internet through a NAT Gateway, while remaining without a public IPv4 address, and how to administer it using AWS Systems Manager Session Manager.

## Project status

- [x] VPC, public subnet and private subnet created
- [x] Internet Gateway and public route table configured
- [x] Regional public NAT Gateway created and available
- [x] Private route table default route points to the NAT Gateway
- [x] Public and private Network ACLs associated with their intended subnets
- [x] Private EC2 instance launched without a public IPv4 address
- [x] IAM role with `AmazonSSMManagedInstanceCore` attached
- [x] Session Manager connection verified
- [x] Outbound internet access verified with `curl` (HTTP 200)
- [x] Nginx installed and custom page served locally (HTTP 200)

## Architecture

```mermaid
flowchart TB
    Internet((Internet))
    IGW[Internet Gateway]
    subgraph VPC["VPC: 10.0.0.0/16"]
      subgraph Public["Public subnet: 10.0.1.0/24"]
        NAT[Regional Public NAT Gateway]
      end
      subgraph Private["Private subnet: 10.0.2.0/24"]
        EC2["Private EC2<br/>Amazon Linux 2023<br/>10.0.2.177<br/>Nginx"]
      end
    end
    Internet <--> IGW
    IGW <--> NAT
    EC2 -->|Default route via NAT| NAT
    EC2 -. "Administration via SSM<br/>no SSH / no public IP" .-> SSM[AWS Systems Manager]
```

See [architecture/traffic-flow.md](architecture/traffic-flow.md) for the traffic explanation.

## Environment

| Setting | Value |
|---|---|
| AWS Region | `ap-south-1` (Mumbai) |
| VPC name | `srinivas-private-network` |
| VPC CIDR | `10.0.0.0/16` |
| Public subnet | `public-subnet-1` — `10.0.1.0/24` |
| Private subnet | `private-subnet-1` — `10.0.2.0/24` |
| Availability Zone | `ap-south-1a` |
| NAT Gateway | Regional, Public, state was `Available` |
| EC2 name | `private-app-server` |
| EC2 type / OS | `t3.micro` / Amazon Linux 2023 |
| EC2 private IP | `10.0.2.177` |
| EC2 public IP | None |
| Security Group | `private-app-sg` |
| IAM role | `EC2-SSM-Private-Role` |

Resource IDs are intentionally omitted so this documentation can be reused and shared safely.

## Key learning outcomes

1. **Public vs private subnet:** a subnet is considered public when its route table has a route to an Internet Gateway. The private instance has no public IPv4 address.
2. **NAT Gateway:** allows instances in a private subnet to initiate outbound internet connections without accepting unsolicited inbound internet connections.
3. **Route tables:** the private subnet's `0.0.0.0/0` route targets the NAT Gateway; the public subnet's default route targets the Internet Gateway.
4. **Security Groups vs NACLs:** Security Groups are stateful and attached to network interfaces; NACLs are stateless and associated with subnets.
5. **Systems Manager Session Manager:** provides administrative access without opening inbound SSH or assigning a public IP. The EC2 role needs `AmazonSSMManagedInstanceCore`.
6. **Validation:** outbound HTTPS was tested using `curl -I https://www.google.com` and returned HTTP 200. Nginx was tested locally using `curl -I http://localhost` and returned HTTP 200.

## Application

The custom Nginx page is in [application/index.html](application/index.html). It was installed at `/usr/share/nginx/html/index.html` on the EC2 instance.

The page is currently served locally on the instance. A public Application Load Balancer was **not** created, so the application was not exposed to the public internet.

## Repository contents

- `manual-setup/console-steps.md` — resources and console setup notes
- `manual-setup/validation.md` — commands and checks performed
- `architecture/traffic-flow.md` — packet flow and networking concepts
- `application/index.html` — custom Nginx page
- `CLEANUP.md` — teardown checklist and dependency order

## Cost and cleanup warning

A NAT Gateway has hourly and data-processing charges. EC2, EBS storage, and public IPv4/EIP resources may also incur charges depending on account eligibility and current AWS pricing. **Do not leave the NAT Gateway running after the lab.**

Follow [CLEANUP.md](CLEANUP.md) after confirming this project is pushed to GitHub. The cleanup checklist is deliberately separate from the project build instructions.

## Next planned phase

Recreate the same architecture using Terraform, then add the Terraform files to this repository. A public ALB can be considered as a separate optional phase.
