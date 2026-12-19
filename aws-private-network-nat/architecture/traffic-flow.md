# Network traffic flow

## Outbound HTTPS from the private EC2 instance

1. The application on EC2 (`10.0.2.177`) opens an HTTPS connection to an internet destination on TCP port 443.
2. The private route table matches `0.0.0.0/0` and forwards the traffic to the NAT Gateway.
3. The NAT Gateway translates the private source address so the request can reach the internet through the Internet Gateway.
4. The response returns through the NAT Gateway, which maps it back to the originating private instance.
5. The private instance receives the response.

The NAT Gateway permits outbound-initiated connections and their responses; it does not make the private EC2 instance directly reachable from the public internet.

## Administrative access with Session Manager

The EC2 instance has an IAM role with `AmazonSSMManagedInstanceCore`. The SSM Agent communicates with Systems Manager over HTTPS. In this lab, outbound connectivity was provided through the NAT Gateway. The operator starts a Session Manager session from the AWS console; no inbound SSH rule or public EC2 IP is needed.

## Security Group vs Network ACL

- Security Groups are stateful: response traffic for an allowed connection is automatically permitted.
- Network ACLs are stateless: inbound and outbound traffic must be allowed by separate rules.
- Inbound and outbound are described from the perspective of the resource boundary (instance/security group or subnet/NACL), not from the user's perspective.

## Important distinction

A successful `curl` from EC2 to the internet proves outbound connectivity. A successful `curl http://localhost` proves Nginx is responding on the instance. Neither test makes Nginx reachable from a laptop browser. A separately designed access path (for example, an ALB with carefully scoped security groups) would be required.
