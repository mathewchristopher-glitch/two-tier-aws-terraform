
output "vpc_id" {
  description = "ID of the project VPC"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "app_subnet_ids" {
  description = "Private application subnet IDs"
  value       = module.network.app_subnet_ids
}

output "db_subnet_ids" {
  description = "Private database subnet IDs"
  value       = module.network.db_subnet_ids
}

output "availability_zones" {
  description = "Availability Zones used"
  value       = module.network.availability_zones
}

output "load_balancer_dns" {
  description = "Application Load Balancer DNS"
  value       = module.compute.load_balancer_dns
}

output "application_url" {
  description = "Application URL"
  value       = module.compute.load_balancer_url
}

output "database_endpoint" {
  description = "RDS database endpoint"
  value       = module.database.db_endpoint
}
