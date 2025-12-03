/**
 * Outputs for Cloud Router and Cloud NAT configuration
 */

output "router_name" {
  description = "Name of the Cloud Router"
  value       = google_compute_router.router.name
}

output "router_region" {
  description = "Region where the Cloud Router is deployed"
  value       = google_compute_router.router.region
}

output "router_bgp_asn" {
  description = "BGP ASN value configured on the Cloud Router"
  value       = google_compute_router.router.bgp[0].asn
}

output "nat_name" {
  description = "Name of the Cloud NAT configuration"
  value       = google_compute_router_nat.nat.name
}

output "nat_ip_allocate_option" {
  description = "NAT IP allocation option (AUTO_ONLY or MANUAL)"
  value       = google_compute_router_nat.nat.nat_ip_allocate_option
}

output "nat_logging_enabled" {
  description = "Whether logging is enabled for Cloud NAT"
  value       = google_compute_router_nat.nat.log_config[0].enable
}

output "nat_logging_filter" {
  description = "Logging filter level for Cloud NAT"
  value       = google_compute_router_nat.nat.log_config[0].filter
}
