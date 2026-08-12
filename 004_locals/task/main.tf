terraform {
  required_version = ">= 1.7.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "" # TODO: your project ID
  region  = "us-central1"
}

variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "environment" {
  type    = string
  default = "dev"
}

locals {
  name_prefix   = "${var.project_id}-${var.region}"
  common_labels = merge({ managed_by = "terraform" }, { environment = var.environment })
}

locals {
  common_labels = merge(
    { managed_by = "terraform" },
    { environment = var.environment }
  )
}

resource "google_storage_bucket" "my_bucket" {
  name                        = "${local.name_prefix}-bucket"
  location                    = "US"
  uniform_bucket_level_access = true
  labels                    = local.common_labels

  versioning {
    enabled = true
  }

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }
}
