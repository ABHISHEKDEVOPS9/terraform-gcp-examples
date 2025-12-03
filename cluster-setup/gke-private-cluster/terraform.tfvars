gcp_project_id = "my-gcp-prod-project"
gcp_location   = "us-east4"
cluster_name   = "prod-private-gke"

vpc_network_name = "prod-vpc"
subnet_name      = "prod-private-subnet"

master_ipv4_cidr_block = "172.16.0.0/28"

master_authorized_networks_cidr_blocks = [
  {
    display_name = "office"
    cidr_block   = "27.6.25.100/32"
  }
]

http_load_balancing_disabled = true
access_private_images        = true
