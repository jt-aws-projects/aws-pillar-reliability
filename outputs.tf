output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "ALB DNS name"
  value       = aws_lb.main.dns_name
}

output "alb_arn" {
  description = "ALB ARN"
  value       = aws_lb.main.arn
}

output "asg_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.main.name
}

output "rds_endpoint" {
  description = "RDS instance endpoint"
  value       = aws_db_instance.main.endpoint
}

output "rds_identifier" {
  description = "RDS instance identifier"
  value       = aws_db_instance.main.identifier
}

output "s3_primary_bucket" {
  description = "Primary S3 bucket name"
  value       = aws_s3_bucket.primary.bucket
}

output "s3_secondary_bucket" {
  description = "Secondary S3 bucket name for replication"
  value       = aws_s3_bucket.secondary.bucket
}

output "route53_health_check_id" {
  description = "Route 53 health check ID"
  value       = aws_route53_health_check.alb.id
}

output "sns_topic_arn" {
  description = "SNS topic ARN for alerts"
  value       = aws_sns_topic.alerts.arn
}
