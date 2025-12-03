# 🔥 Terraform – GCP Firewall Egress Rule for Database Traffic

This Terraform module creates a **Google Cloud Firewall Egress Rule** to allow outbound traffic from a VPC to database endpoints such as **PostgreSQL** and **MySQL** running on private IPs.

Designed for secure GKE or backend services that need controlled database access.

---

## 📁 Resources Created

### **google_compute_firewall – fw-db-egress**
Firewall egress rule allowing:

| Protocol | Port  | Purpose              |
|----------|--------|----------------------|
| TCP      | 5432  | PostgreSQL           |
| TCP      | 3307  | MySQL (custom port)  |

Destination Range:
- `10.32.0.3/32` (example Cloud SQL private IP)

Priority:
- `600`

---

## 📦 Files in This Module

main.tf
variables.tf
outputs.tf
README.md


---

## ⚙️ Variables

| Variable | Type | Description |
|----------|------|-------------|
| `gcp_project_id` | string | GCP project ID |
| `gcp_region` | string | GCP region |
| `network` | string | VPC network where firewall applies |

---

## ▶️ Example Usage

```hcl
module "firewall_db" {
  source = "./gke-firewall-sql"

  gcp_project_id = "my-gcp-project"
  gcp_region     = "us-central1"
  network        = "private-vpc"
}

---

📤 Outputs

Output  Description
firewall_name Firewall rule name
firewall_network  VPC where rule is added
allowed_ports Allowed TCP ports
destination_ranges  Allowed destination CIDR ranges
priority  Rule priority

---

🔒 Security Notes

This rule allows egress only, no inbound traffic.

Limit destination ranges to your specific database IPs.

Use IAM role roles/compute.securityAdmin for firewall management.

Use VPC Service Controls for additional isolation.

---

👤 Author

Abhishek Sharma
GCP • DevOps • Terraform • Kubernetes