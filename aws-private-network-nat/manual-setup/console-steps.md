# Manual setup — AWS Console

This records the configuration built during the lab. It is documentation, not an executable deployment.

## 1. VPC and subnets

- Region: `ap-south-1`
- VPC: `srinivas-private-network`
- IPv4 CIDR: `10.0.0.0/16`
- Public subnet: `public-subnet-1`, `10.0.1.0/24`, AZ `ap-south-1a`
- Private subnet: `private-subnet-1`, `10.0.2.0/24`, AZ `ap-south-1a`

## 2. Internet and routing

- Internet Gateway: `srinivas-igw`, attached to the VPC.
- Public route table: `public-rt`, associated with `public-subnet-1`.
  - `10.0.0.0/16` → `local`
  - `0.0.0.0/0` → Internet Gateway
- Private route table: `private-rt`, associated with `private-subnet-1`.
  - `10.0.0.0/16` → `local`
  - `0.0.0.0/0` → NAT Gateway
- NAT Gateway: `srinivas-nat-gateway`, Regional availability mode, Public connectivity, state observed as `Available`.

Note: a Regional NAT Gateway does not present a single subnet association in the same way as a Zonal NAT Gateway. Confirm the NAT Gateway's current configuration in the VPC console before rebuilding.

## 3. Network ACL associations and rules

Associations after correction:
- `public-nacl` → `public-subnet-1`
- `private-nacl` → `private-subnet-1`

### private-nacl

Inbound:
- Rule 100: TCP `1024-65535`, source `0.0.0.0/0`, Allow

Outbound:
- Rule 100: TCP `443`, destination `0.0.0.0/0`, Allow
- Rule 110: TCP `80`, destination `0.0.0.0/0`, Allow

### public-nacl

Inbound:
- Rule 100: TCP `443`, source `10.0.2.0/24`, Allow
- Rule 110: TCP `1024-65535`, source `0.0.0.0/0`, Allow

Outbound:
- Rule 100: TCP `443`, destination `0.0.0.0/0`, Allow
- Rule 110: TCP `1024-65535`, destination `10.0.2.0/24`, Allow

The final `*` deny rule is the normal default NACL rule. NACLs are stateless, so both directions must be considered. These are the rules used in this lab; review them against the exact traffic path and AWS guidance if adapting the design.

## 4. Security Group

Security Group: `private-app-sg`

- Inbound: no rules
- Outbound: TCP `443` to `0.0.0.0/0`

No inbound SSH rule was needed. Session Manager was used for administration.

## 5. IAM and EC2

IAM role:
- Name: `EC2-SSM-Private-Role`
- Attached policy: AWS-managed `AmazonSSMManagedInstanceCore`
- Role attached to the EC2 instance.

EC2:
- Name: `private-app-server`
- Amazon Linux 2023
- `t3.micro`
- Private subnet `private-subnet-1`
- Private IPv4: `10.0.2.177`
- No public IPv4 address
- Security Group: `private-app-sg`
- No SSH key pair required for Session Manager access

## 6. Nginx

Installed and started on the private EC2 instance. The custom HTML file is stored in this repository at `application/index.html` and was copied to:

`/usr/share/nginx/html/index.html`
