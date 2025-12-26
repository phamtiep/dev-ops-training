# GCP Project Configuration
project_id = "final-final-481504"  # Change this to your actual GCP project ID
region     = "asia-southeast1"

# Network Configuration
network_name    = "ai-infra-vpc"
subnetwork_name = "ai-infra-subnet"
subnetwork_cidr = "10.0.1.0/24"

# GKE Cluster Configuration
gke_cluster_name      = "ai-infra-gke-cluster"
gke_use_zonal_cluster = true  # false = regional cluster (higher availability)
gke_zone              = "asia-southeast1-a"
gke_node_locations    = []

# CPU Node Pool
gke_cpu_initial_node_count = 1
gke_cpu_machine_type       = "e2-standard-4"
gke_cpu_min_nodes          = 1
gke_cpu_max_nodes          = 5
gke_cpu_spot               = true


# Cloud SQL Configuration
db_instance_name     = "ai-infra-db"
db_version           = "POSTGRES_15"
db_tier              = "db-f1-micro"
db_disk_size         = 20
db_disk_type         = "PD_SSD"
db_root_password     = "ChangeMe123!SecurePassword"  # CHANGE THIS!
db_edition           = "ENTERPRISE"
db_availability_type = "ZONAL"
enable_public_ip     = true
authorized_networks  = []

# Service Account
account_id   = "ai-infra-service-account"
display_name = "AI Infra Service Account"
iam_roles = [
  "roles/container.admin",
  "roles/cloudsql.client",
  "roles/artifactregistry.reader",
]

# Artifact Registry
repositories = [
  {
    repository_id = "ai-infra-docker-repo"
    description   = "Docker repository for AI infrastructure"
    format        = "DOCKER"
    labels        = {}
    iam_members   = {}
  }
]

# Workload Identity / GKE
gsa_name                 = "artifact-registry-sa"
gsa_display_name         = "GKE Workloads Service Account"
k8s_namespace            = "default"
k8s_service_account_name = "workload-ksa"

# APIs to enable
enable_apis = [
  "artifactregistry.googleapis.com",
  "iamcredentials.googleapis.com",
  "sts.googleapis.com",
  "sqladmin.googleapis.com",
  "container.googleapis.com",
  "compute.googleapis.com",
  "servicenetworking.googleapis.com"
]
