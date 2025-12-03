gcp_project_id = "my-gcp-prod-project"
gcp_location   = "us-east4"
cluster_name   = "gke-cloudsql-cluster"

vpc_network_name = "prod-vpc"
subnet_name      = "prod-subnet"

cloudsql_instance_name = "app-multi-db"
cloudsql_tier          = "db-custom-2-4096"
cloudsql_region        = "us-east4"

databases = [
  { name = "users_db", charset = "utf8", collation = "utf8_general_ci" },
  { name = "orders_db", charset = "utf8", collation = "utf8_general_ci" },
  { name = "inventory_db", charset = "utf8", collation = "utf8_general_ci" }
]

authorized_networks = [
  { name = "office", value = "1.2.3.4/32" }
]
