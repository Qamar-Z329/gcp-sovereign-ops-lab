variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for naming network resources"
  type        = string
}

variable "region" {
  description = "GCP region for the private subnet"
  type        = string
  default     = "europe-west3"
}

variable "subnet_cidr" {
  description = "Primary IPv4 CIDR range for the private subnet"
  type        = string
  default     = "10.10.1.0/24"
}