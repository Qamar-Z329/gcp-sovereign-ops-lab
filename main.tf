terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

module "network" {
  source      = "./modules/network"
  project_id  = var.project_id
  name_prefix = var.name_prefix
  region      = var.region
  subnet_cidr = var.subnet_cidr
}

module "compute" {
  source       = "./modules/compute"
  project_id   = var.project_id
  name_prefix  = var.name_prefix
  region       = var.region
  zone         = var.zone
  subnet_id    = module.network.private_subnet_id
  machine_type = "e2-medium"
}

module "observability" {
  source      = "./modules/observability"
  project_id  = var.project_id
  name_prefix = var.name_prefix
  region      = var.region
}