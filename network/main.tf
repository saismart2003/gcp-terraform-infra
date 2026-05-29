resource "google_compute_network" "my-network" {
    project = "akhand-project"
    name = "my-network"
    auto_create_subnetworks = false

  
}

resource "google_compute_subnetwork" "network-with-private-secondary-ip-ranges" {
  name          = "my-subnetwork"
  ip_cidr_range = "10.2.0.0/16"
  region        = "us-central1"
  network       = google_compute_network.my-network.id
  project = "akhand-project"
  secondary_ip_range {
    range_name    = "tf-test-secondary-range-update1"
    ip_cidr_range = "192.168.10.0/24"
  }

  depends_on = [ google_compute_network.my-network ]

}
