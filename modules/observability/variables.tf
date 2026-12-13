variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for naming monitoring resources"
  type        = string
}

variable "region" {
  description = "GCP region for monitoring resources"
  type        = string
  default     = "europe-west3"
}