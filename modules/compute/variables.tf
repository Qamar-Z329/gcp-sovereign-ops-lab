variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for naming compute resources"
  type        = string
}

variable "region" {
  description = "GCP region for the VM"
  type        = string
  default     = "europe-west3"
}

variable "zone" {
  description = "GCP zone inside the region"
  type        = string
  default     = "europe-west3-a"
}

variable "subnet_id" {
  description = "Self link or ID of the private subnetwork"
  type        = string
}

variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-medium"
}