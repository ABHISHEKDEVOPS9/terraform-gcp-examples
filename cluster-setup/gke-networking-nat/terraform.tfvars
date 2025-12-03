gcp_project_id = "my-gcp-prod-project"
region         = "us-east4"

vpc_name   = "prod-vpc"
subnet_name = "prod-private-subnet"

router_name   = "prod-cloud-router"
nat_name      = "prod-cloud-nat"

nat_ip_allocate_option = "AUTO_ONLY"

nat_source_subnetwork_ip_ranges = "ALL_SUBNETWORKS_ALL_IP_RANGES"

enable_logging = true
