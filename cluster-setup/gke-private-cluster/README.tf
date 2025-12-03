# 🚀 Terraform – Private GKE Cluster with Dedicated Node Pool

This Terraform module deploys a **private** Google Kubernetes Engine (GKE) cluster with a managed node pool, IP aliasing, Calico network policy, master authorized networks, and secure networking architecture.

Designed for **production-grade**, private GKE environments.

---

## 🧩 Features

### ✔️ Private GKE Cluster
- Private nodes enabled  
- Private endpoint *disabled* (public endpoint with authorized networks)

### ✔️ Secure Master Access
- `master_authorized_networks` supported  
- Configurable CIDR-based restrictions  

### ✔️ Node Pool
- Dedicated node pool  
- Autoscaling (min 1 / max 2)  
- Machine type: `c2-standard-4`  
- COS image  

### ✔️ Networking
- VPC-native cluster  
- IP aliasing  
- Calico network policy  

### ✔️ Operational Settings
- Maintenance window  
- Auto-repair & auto-upgrade  
- Addons: NetworkPolicy, HTTP LB (optional)

---

## 📁 Files in This Module

main.tf
variables.tf
outputs.tf
README.md

---


---

## ⚙️ Variables

### Required

| Variable | Description |
|---------|-------------|
| `gcp_project_id` | GCP project where resources are deployed |
| `cluster_name` | Name of the GKE cluster |
| `gcp_location` | Region or zone for cluster (e.g. `us-east4` or `us-east4-a`) |
| `vpc_network_name` | VPC or subnet name |
| `master_ipv4_cidr_block` | Master CIDR block |

### Optional

| Variable | Description |
|---------|-------------|
| `http_load_balancing_disabled` | Enable/disable L7 load balancer addon |
| `access_private_images` | Allow access to private images |
| `master_authorized_networks_cidr_blocks` | Allowed CIDR blocks |

---

## ▶️ Example Usage

```hcl
module "gke_private_cluster" {
  source = "./gke-private-cluster"

  gcp_project_id = "my-gcp-project"
  cluster_name   = "prod-private-gke"
  gcp_location   = "us-east4"
  vpc_network_name = "private-vpc"
  master_ipv4_cidr_block = "172.16.0.0/28"
}

---

📤 Outputs
Output	Description
cluster_name	Cluster name
cluster_endpoint	Kubernetes API endpoint
cluster_location	Deployment region/zone
cluster_master_version	Current master version
node_pool_name	Node pool name
node_pool_machine_type	Node VM type
gcloud_login_command	Command to connect to the cluster

---

🔒 Security Notes

Cluster nodes do not receive external IPs

Use Cloud NAT for outbound traffic

Master IP range must not overlap with VPC CIDRs

Use IAM roles:

roles/container.admin

roles/compute.networkAdmin

---

📘 Best Practices

Deploy in a regional configuration for high availability

Use Workload Identity for pod authentication

Enable Binary Authorization in production

Use dedicated subnet ranges for pods/services

---

👤 Author

Abhishek Sharma
GCP • Terraform • Kubernetes • DevOps Engineer