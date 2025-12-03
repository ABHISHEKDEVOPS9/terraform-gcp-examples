gcp_project_id = "my-gcp-prod-project"
gcp_location   = "us-east4"
cluster_name   = "gke-firewall-sql"

vpc_network_name = "prod-vpc"
subnet_name      = "prod-subnet"

firewall_rules = [
  {
    name        = "allow-sql"
    direction   = "INGRESS"
    ranges      = ["10.10.0.0/16"]
    ports       = ["3306"]
    protocol    = "tcp"
    description = "Allow GKE nodes to access Cloud SQL"
  }
]

cloudsql_instance_name = "app-db"
cloudsql_region        = "us-east4"
cloudsql_tier          = "db-f1-micro"
