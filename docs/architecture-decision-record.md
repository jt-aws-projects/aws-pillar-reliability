# Architecture Decision Record: Reliability

## Decision 1: Private Subnets for Compute and Database
EC2 instances and RDS run in private subnets with no direct internet access.
All inbound traffic routes through the ALB. All outbound traffic routes
through the NAT Gateway. This reduces attack surface and means a compromised
instance cannot be reached directly from the internet.

## Decision 2: ALB with ELB Health Checks on ASG
The Auto Scaling Group uses ELB health checks instead of EC2 health checks.
EC2 health checks only detect if an instance is running. ELB health checks
detect if the application inside the instance is responding to HTTP requests.
If an instance passes EC2 checks but returns 5xx errors, ELB health checks
will mark it unhealthy and the ASG will replace it automatically.

## Decision 3: RDS Multi-AZ over Read Replica for Failover
A read replica provides read scaling but does not provide automatic failover.
Promotion of a read replica to primary is a manual process. Multi-AZ maintains
a synchronous standby in a second AZ and fails over automatically within 60
to 120 seconds with no manual intervention. For a reliability demonstration,
Multi-AZ is the correct choice.

## Decision 4: Cross-Region S3 Replication to us-west-2
A single-region S3 bucket is durable at 99.999999999% within that region.
However a full region outage, while rare, would make that data inaccessible.
Cross-region replication copies every object to us-west-2 in near real-time.
Both buckets require versioning because replication depends on versioning
being enabled on both source and destination.

## Decision 5: Target Tracking Scaling at 60% CPU
A fixed instance count cannot handle variable load. Target tracking scaling
adjusts instance count automatically to maintain 60% average CPU utilization
across the group. Setting the target at 60% rather than 80% leaves headroom
so the ASG has time to launch new instances before existing ones become
overloaded during a traffic spike.

## Decision 6: Route 53 Health Check on ALB
The health check monitors the ALB endpoint from multiple AWS locations every
30 seconds. Three consecutive failures mark the endpoint unhealthy. This is
the foundation for DNS failover routing in a multi-region architecture. In
this project it demonstrates the health monitoring pattern. In production it
would trigger automatic DNS failover to a secondary region.
