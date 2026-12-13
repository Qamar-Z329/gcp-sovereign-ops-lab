output "vpc_name" {
  description = "Name of the Sovereign VPC"
  value       = google_compute_network.sovereign_vpc.name
}

output "private_subnet_id" {
  description = "ID of the private subnet used by compute VMs"
  value       = google_compute_subnetwork.private_subnet.id
}