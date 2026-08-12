terraform {
  required_version = ">= 1.7.0"

  required_providers {
    google = {
      source = "hashicorp/google"
      # TODO: pin a provider version, e.g. "~> 5.0"
      version = "~> 7.43.0"
    }
  }
}

provider "google" {
  project = "training-project-32-377beb"
  region  = "us-central1"
}

# TODO: add a `data "google_project" "this"` block

# TODO: add an output that prints the project's display name
