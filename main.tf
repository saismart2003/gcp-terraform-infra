resource "google_compute_instance" "default" {
  name         = "my-instance"
  machine_type = "n2-standard-2"
  zone         = "us-central1-a"
  project      = "akhand-project"
  allow_stopping_for_update = true

  # tags = ["fun", "fear"]

  boot_disk {
  auto_delete = false

  initialize_params {
    image = "debian-cloud/debian-11"
  }
}

  // Local SSD disk
  # scratch_disk {
  #   interface = "NVME"
  # }

  network_interface {
    network = "my-network"
    subnetwork = "my-subnetwork"
  }

  lifecycle {
    ignore_changes = [attached_disk]  
  }



  # metadata = {
  #   foo = "bar"
  # }

  # service_account {
  #   # Google recommends custom service accounts that have cloud-platform scope and permissions granted via IAM Roles.
  #   email  = google_service_account.bucket_access.email
  #   scopes = ["cloud-platform"]
  # }
}


resource "google_compute_disk" "datadisk" {
  name  = "test-data--disk"
  type  = "pd-standard"
  zone  = "us-central1-a"
  physical_block_size_bytes = 4096
}

resource "google_compute_attached_disk" "datadisk-attach" {
  disk     = google_compute_disk.datadisk.id
  instance = google_compute_instance.default.id
}

module "cloudsql" {
  source = "./cloudsql"
}

module "network" {
  source = "./network"
}
