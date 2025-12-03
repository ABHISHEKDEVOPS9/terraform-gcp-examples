provider "google-beta" {
  project = var.gcp_project_id 
  region = var.gcp_region
  zone   = var.gcp_zone
}

resource "google_compute_network" "private_network" {
  provider = google-beta

  name = var.network
}

resource "google_compute_global_address" "private_ip_address" {
  provider = google-beta

  name          = "private-ip-ck"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = google_compute_network.private_network.id
}

resource "google_service_networking_connection" "private_vpc_connection" {
  provider = google-beta

  network                 = google_compute_network.private_network.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.private_ip_address.name]
}

resource "random_id" "db_name_suffix" {
  byte_length = 4
}

resource "google_sql_database_instance" "instance" {
  provider = google-beta
  database_version = "MYSQL_5_7"
  name   = var.mysql_instance
  region = var.gcp_region

  depends_on = [google_service_networking_connection.private_vpc_connection]

  settings {
    tier = "db-f1-micro"
    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.private_network.id
    }
  }
}

resource "google_sql_database_instance" "postgres" {
  provider = google-beta
  database_version = "POSTGRES_11"
  name   = var.postgres_instance
  region = var.gcp_region

  depends_on = [google_service_networking_connection.private_vpc_connection]

  settings {
    tier = "db-f1-micro"
    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.private_network.id
    }
  }
}


