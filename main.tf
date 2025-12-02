# -------------------------
# Create a Storage Bucket
# -------------------------
resource "google_storage_bucket" "ml_bucket" {
  name     = var.bucket_name
  location = var.region
}

# -------------------------
# Create a VM Instance
# -------------------------
resource "google_compute_instance" "ml_vm" {
  name         = var.vm_name
  machine_type = "e2-micro"
  zone         = "${var.region}-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}
