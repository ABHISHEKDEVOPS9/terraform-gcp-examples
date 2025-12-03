variable "gcp_project_id" {
  type = string

  description = <<EOF
The ID of the project in which the resources belong.
EOF
}

variable "gcp_region" {
  type = string

  description = <<EOF
The name of the region.
EOF
}
variable "gcp_zone" {
  type = string

  description = <<EOF
The name of the zone.
EOF
}


variable "network" {
  type = string

  description = <<EOF
The name of the private network.
EOF
}

variable "mysql_instance" {
  type = string

  description = <<EOF
The name of the mysql_instance.
EOF
}

variable "postgres_instance" {
  type = string

  description = <<EOF
The name of the postgres_instance.
EOF
}





