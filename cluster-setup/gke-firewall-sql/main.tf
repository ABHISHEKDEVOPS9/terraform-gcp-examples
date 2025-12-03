provider "google" {
 version = "3.5.0"
  project = var.gcp_project_id 
  region = var.gcp_region
}


resource "google_compute_firewall" "fw-db-egress" {
  name      = "mysqlpg-fw-db-egress"
  network   =  var.network
  direction = "EGRESS"

  allow {
    protocol = "tcp"
    ports    = ["5432", "3307"]
  }

  destination_ranges = [
    "10.32.0.3/32",
  ]

  priority = 600
}