



terraform {
  required_version = "~> 0.12"
}



locals {
  gcp_location_parts = split("-", var.gcp_location)
  gcp_region         = format("%s-%s", local.gcp_location_parts[0], local.gcp_location_parts[1])
}


provider "google" {
 version = "3.5.0"
  project = var.gcp_project_id 
  region  = local.gcp_region
}


resource "google_container_cluster" "cluster" {
  location = var.gcp_location

  name = var.cluster_name


  min_master_version = "latest"

  maintenance_policy {
    daily_maintenance_window {
      start_time = "12:00"
    }
  }

  private_cluster_config {
    enable_private_endpoint = false


    enable_private_nodes = true

    master_ipv4_cidr_block = var.master_ipv4_cidr_block
  }


  network_policy {

    enabled = true


    provider = "CALICO"
  }



  # The configuration for addons supported by GKE.
  addons_config {
    http_load_balancing {
      disabled = var.http_load_balancing_disabled
    }


    network_policy_config {
      disabled = false
    }
  }


  network    = var.vpc_network_name
  subnetwork = var.vpc_network_name

  ip_allocation_policy {
    cluster_ipv4_cidr_block  = "/16"
    services_ipv4_cidr_block  ="/22"
  }

#  ip_allocation_policy {
 #   cluster_secondary_range_name  = var.cluster_secondary_range_name
   
#  }


  remove_default_node_pool = true

  initial_node_count = 1


  master_authorized_networks_config {
    dynamic "cidr_blocks" {
      for_each = var.master_authorized_networks_cidr_blocks
      content {
        cidr_block   = cidr_blocks.value.cidr_block
        display_name = cidr_blocks.value.display_name
      }
    }
  }


  timeouts {
    update = "5m"
  }
}


resource "google_container_node_pool" "node_pool" {


  name     = "private-pool"

  project = var.gcp_project_id
  location = "us-east4"

  cluster = google_container_cluster.cluster.name


  initial_node_count = "1"

  autoscaling {
    min_node_count = "1"
    max_node_count = "2"
  }

  management {
    auto_repair  = "true"
    auto_upgrade = "true"
  }

  node_config {
    image_type   = "cos"
    machine_type = "c2-standard-4"

    labels = {
      private-pools-example = "true"
    }

    # Add a private tag to the instances. See the network access tier table for full details:
    # https://github.com/gruntwork-io/terraform-google-network/tree/master/modules/vpc-network#access-tier
    tags = [
      
      "private-pool-example",
    ]

    disk_size_gb = "16"
    disk_type    = "pd-standard"
    preemptible  = false



    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }

  lifecycle {
    ignore_changes = [initial_node_count]
  }

  timeouts {
    create = "5m"
    update = "5m"
    delete = "5m"
  }
}


data "google_client_config" "this" {
  provider = google
}

