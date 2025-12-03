/**
 * Outputs for Private GKE Cluster Deployment
 */

output "cluster_name" {
  description = "The name of the GKE cluster"
  value       = google_container_cluster.cluster.name
}

output "cluster_endpoint" {
  description = "Endpoint of the GKE Kubernetes API server"
  value       = google_container_cluster.cluster.endpoint
}

output "cluster_location" {
  description = "Region or zone where the GKE cluster is deployed"
  value       = google_container_cluster.cluster.location
}

output "cluster_master_version" {
  description = "Current master version of the GKE cluster"
  value       = google_container_cluster.cluster.master_version
}

output "private_cluster_enabled" {
  description = "Whether the cluster is configured as a private GKE cluster"
  value       = google_container_cluster.cluster.private_cluster_config[0].enable_private_nodes
}

output "node_pool_name" {
  description = "The name of the GKE node pool"
  value       = google_container_node_pool.node_pool.name
}

output "node_pool_machine_type" {
  description = "Node machine type in the node pool"
  value       = google_container_node_pool.node_pool.node_config[0].machine_type
}

output "client_certificate_info" {
  description = "Client authentication details"
  value       = google_container_cluster.cluster.master_auth[0].client_certificate
  sensitive   = true
}

output "gcloud_login_command" {
  description = "Command to authenticate with GKE using gcloud"
  value       = "gcloud container clusters get-credentials ${google_container_cluster.cluster.name} --region ${google_container_cluster.cluster.location} --project ${var.gcp_project_id}"
}

output "z_or_r_name" {
  value = data.google_client_config.this.region
}

output "projectname" {
  value = data.google_client_config.this.project
}


