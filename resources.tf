resource "google_storage_bucket" "archive_bucket" {
  name          = "cloudarchive-sg-project"
  location      = "US"
  storage_class = "NEARLINE"

  versioning {
    enabled = true
  }

  lifecycle_rule {
    condition {
      age = 10
    }
    action {
      type          = "SetStorageClass"
      storage_class = "COLDLINE"
    }
  }

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }

  retention_policy {
    retention_period = 604800
  }
}
