# Pillar 3: Reliability

This project provisions resilient AWS infrastructure aligned with the
Reliability pillar of the AWS Well-Architected Framework. All resources
deploy into the Dev account (462634387073).

## What This Builds

- VPC with 2 public and 2 private subnets across 2 availability zones
- NAT Gateway for private subnet outbound internet access
- Application Load Balancer spanning both public subnets
- Auto Scaling Group with min 2, max 4 instances across private subnets
- Target tracking scaling policy at 60% average CPU
- RDS MySQL 8.0 Multi-AZ instance in private subnets with 7 day backups
- S3 primary bucket in us-east-1 with cross-region replication to us-west-2
- Route 53 health check on the ALB endpoint
- CloudWatch alarms for ALB unhealthy hosts, RDS CPU, and RDS storage
- SNS topic with email subscription for all alarm notifications

## Architecture

See `docs/architecture-decision-record.md` for design decisions.

## RTO and RPO Targets

- AZ failure RTO: under 60 seconds (ASG replaces instances, ALB reroutes)
- RDS failure RTO: 60 to 120 seconds (Multi-AZ automatic failover)
- S3 data RPO: near zero (cross-region replication is near real-time)
- RDS data RPO: under 5 minutes (automated backups every 24 hours, point-in-time recovery)

## Usage

Copy `terraform.tfvars.example` to `terraform.tfvars` and fill in your values.
```bash
terraform init
terraform plan -var-file="terraform.tfvars" -out=tfplan
terraform apply tfplan
```

## Pillar Alignment

The Reliability pillar requires that workloads recover from failures
automatically. This project demonstrates multi-AZ compute, self-healing
auto scaling, managed database failover, cross-region data durability,
health-based routing, and metric-driven alerting.

## Author

Jhumari Thomas
AWS Certified Solutions Architect
github.com/jt-aws-projects
