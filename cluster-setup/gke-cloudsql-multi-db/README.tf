# 🌐 Terraform – GCP Private VPC + MySQL + PostgreSQL Instances

This Terraform configuration creates a **private VPC network** and provisions **two Cloud SQL instances** (MySQL 5.7 and PostgreSQL 11) using **private IP** connectivity.  
It is suitable for production or staging environments that require **secure backend databases** without public exposure.

---

## 📁 Resources Created

### **🔹 Networking**
- Custom VPC Network  
- Global Private IP Range (for VPC Peering)  
- Service Networking VPC Connection (for Cloud SQL Private IP)  

### **🔹 Cloud SQL**
- **MySQL (MYSQL_5_7)** instance  
- **PostgreSQL (POSTGRES_11)** instance  
- Both deployed on **private IP only**  
- Tier: `db-f1-micro`  

---

## 📦 Files

main.tf
variables.tf
outputs.tf
README.md


---

## 🚀 Features

✔ Private VPC network  
✔ Private IP Cloud SQL connectivity (no public internet)  
✔ Secure MySQL + PostgreSQL instances  
✔ Automatic VPC peering  
✔ Easy-to-export outputs for applications  

---

## 🔧 Required Variables

Update in `variables.tf`:

| Variable | Description |
|---------|-------------|
| `gcp_project_id` | GCP project ID |
| `gcp_region` | Region for SQL |
| `gcp_zone` | Zone for resources |
| `network` | VPC network name |
| `mysql_instance` | Cloud SQL MySQL instance name |
| `postgres_instance` | Cloud SQL Postgres instance name |

---

## ▶️ Example Usage

```hcl
module "private_db" {
  source = "./gke-cloudsql-multi-db"

  gcp_project_id    = "my-project-id"
  gcp_region        = "us-central1"
  gcp_zone          = "us-central1-a"
  network           = "private-vpc"
  mysql_instance    = "mysql-db"
  postgres_instance = "postgres-db"
}

---

📤 Outputs
Output  Description
network_name  VPC network name
private_ip_range  Reserved VPC peering IP range
mysql_instance_connection_name  MySQL connection string
postgres_instance_connection_name PostgreSQL connection string

Full details in outputs.tf.

---

🔒 Security Notes

SQL instances use private IP only

No public access

Use IAM roles: roles/cloudsql.client

Use Secret Manager for DB credentials

👤 Author

Abhishek Sharma
GCP | DevOps | Terraform | Kubernetes
