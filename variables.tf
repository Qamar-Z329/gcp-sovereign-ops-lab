variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for sovereign lab resources"
  type        = string
  default     = "sov-lab"
}

variable "region" {
  description = "Primary GCP region"
  type        = string
  default     = "europe-west3"
}

variable "zone" {
  description = "Primary GCP zone"
  type        = string
  default     = "europe-west3-a"
}

variable "subnet_cidr" {
  description = "CIDR range for the private subnet"
  type        = string
  default     = "10.10.1.0/24"
}