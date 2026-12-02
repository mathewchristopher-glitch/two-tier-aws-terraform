output "load_balancer_sg_id" {
  description = "Load balancer security group ID"
  value       = aws_security_group.load_balancer.id
}

output "app_sg_id" {
  description = "Application security group ID"
  value       = aws_security_group.app.id
}

output "database_sg_id" {
  description = "Database security group ID"
  value       = aws_security_group.database.id
}
