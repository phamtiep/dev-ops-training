variable "cluster_name" {
  description = "The name of the GKE cluster"
  type        = string
  default     = "my-gke-cluster"
}

variable "region" {
  description = "The region where the GKE cluster will be created"
  type        = string
  default     = "asia-southeast1"
}

variable "network" {
  description = "The VPC network to deploy the GKE cluster in"
  type        = string
}

variable "subnetwork" {
  description = "The subnetwork to deploy the GKE cluster in"
  type        = string
}


variable "location" {
  description = "The location (region or zone) for the GKE cluster and node pools"
  type        = string
}

variable "use_zonal_cluster" {
  description = "Whether to create a zonal cluster (true) or regional cluster (false)"
  type        = bool
  default     = false
}

variable "zone" {
  description = "The zone for zonal cluster deployment (only used if use_zonal_cluster is true)"
  type        = string
  default     = ""
}

variable "node_locations" {
  description = "Additional zones for node pools (for multi-zonal node pools)"
  type        = list(string)
  default     = []
}

variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

# CPU node pool variables (formerly application pool)
variable "gke_cpu_initial_node_count" {
  description = "Initial number of nodes in the CPU pool"
  type        = number
  default     = 1
}

variable "gke_cpu_machine_type" {
  description = "Machine type for CPU pool nodes"
  type        = string
  default     = "e2-standard-4"
}

variable "gke_cpu_min_nodes" {
  description = "Minimum number of nodes in the CPU pool"
  type        = number
  default     = 1
}

variable "gke_cpu_max_nodes" {
  description = "Maximum number of nodes in the CPU pool"
  type        = number
  default     = 3
}

variable "gke_cpu_spot" {
  type        = bool
  description = "Whether to use spot instances for the CPU node pool"
  default     = false
}

variable "artifact_registry_repo_name" {
  description = "(Optional) Artifact Registry repository name to which node service account should have read access. Leave empty to skip creating repo-scoped binding."
  type        = string
  default     = ""
}

variable "artifact_registry_repo_location" {
  description = "(Optional) Location of the Artifact Registry repository (e.g. us-central1). Required when artifact_registry_repo_name is set."
  type        = string
  default     = ""
}
