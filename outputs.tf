output "vpc_name" {
  description = "Created VPC name"
  value       = module.network.vpc_name
}

output "private_subnet_id" {
  description = "Created private subnet ID"
  value       = module.network.private_subnet_id
}