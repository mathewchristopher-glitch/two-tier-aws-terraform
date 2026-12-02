
variable "aws_region" {
  description = "AWS region for the project"
  type        = string
  default     = "ap-south-1"
}

variable "aws_profile" {
  description = "AWS CLI profile name"
  type        = string
  default     = "twotier"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "two-tier-aws"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "db_password" {
  description = "RDS database administrator password"
  type        = string
  sensitive   = true
}
