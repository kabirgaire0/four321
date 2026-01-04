terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# GCS bucket
resource "google_storage_bucket" "app_bucket" {
  name     = "${var.project_id}-app-bucket"
  location = var.region
  force_destroy = true
}

# Cloud Run service
resource "google_cloud_run_service" "fastapi_service" {
  name     = "fastapi-app"
  location = var.region

  template {
    spec {
      containers {
        image = var.container_image
        ports {
          container_port = 8000
        }
      }
    }
  }

  traffics {
    percent         = 100
    latest_revision = true
  }
}

# Allow unauthenticated invocations
resource "google_cloud_run_service_iam_member" "invoker" {
  service    = google_cloud_run_service.fastapi_service.name
  location   = google_cloud_run_service.fastapi_service.location
  role       = "roles/run.invoker"
  member     = "allUsers"
}
