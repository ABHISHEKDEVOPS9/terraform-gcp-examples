# 🌐 Terraform – GCP Cloud Router & Cloud NAT Configuration

This Terraform module creates a **Cloud Router** and **Cloud NAT** configuration in Google Cloud for enabling outbound internet access for private resources (e.g., GKE nodes, VM instances) without exposing them publicly.

Ideal for **private GKE clusters**, **private VPCs**, or workloads that need secure egress to the internet.

---

## 📁 Resources Created

### 🔹 **Cloud Router**
- Name: `collab-router`
- Configured in the specified region
- BGP ASN: `64514`

### 🔹 **Cloud NAT**
- Name: `collab-router-nat`
- NAT applied to **all subnets** and **all IP ranges**
- NAT IP Allocation: `AUTO_ONLY`
- Logging: Enabled (`ERRORS_ONLY`)

---

## 📦 Files in This Module

main.tf
variables.tf
outputs.tf
README.md


---

## ⚙️ Variables

| Variable      | Description                         |
|---------------|-------------------------------------|
| `project_id`  | GCP project to deploy the resources |
| `region`      | Region where NAT and router deploy |
| `network`     | VPC network name                    |

---

## ▶️ Example Usage

```hcl
module "gke_nat" {
  source = "./gke-networking-nat"

  project_id = "my-gcp-project"
  region     = "us-central1"
  network    = "private-vpc"
}

---

📤 Outputs
Output Name	Description
router_name	Cloud Router name
router_region	Router region
router_bgp_asn	BGP ASN configured
nat_name	Cloud NAT name
nat_ip_allocate_option	Auto or manual allocation
nat_logging_enabled	NAT log enable/disable
nat_logging_filter	Logging filter level

---

🔒 Security Notes

Cloud NAT ensures private workloads access the internet without public IPs.

Recommended for GKE private clusters.

Use IAM role:
roles/compute.networkAdmin

Consider enabling Flow Logs on subnets for better monitoring.

---

👤 Author

Abhishek Sharma
GCP | DevOps | Terraform | Kubernetes