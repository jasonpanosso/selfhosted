variable "b2_application_key_id" {
  description = "Backblaze B2 application key ID with permissions to manage buckets and keys"
  type        = string
  sensitive   = true
}

variable "b2_application_key" {
  description = "Backblaze B2 application key with permissions to manage buckets and keys"
  type        = string
  sensitive   = true
}

variable "bitwarden_access_token" {
  description = "Access token for Bitwarden Secrets"
  type        = string
  sensitive   = true
}

variable "bitwarden_organization_id" {
  description = "Bitwarden Organization ID"
  type        = string
}

variable "cloudflare_terraform_api_token" {
  description = "Cloudflare API token for the tofu provider"
  type        = string
  sensitive   = true
}

variable "cloudflare_zone_name" {
  description = "Cloudflare zone (domain) the cluster's public records live in"
  type        = string
  sensitive   = true
}

variable "vpn_firewall_input_ports" {
  description = "Comma-delimited list of opened firewall ports (e.g. \"51820,1194\")"
  type        = string
  sensitive   = true
}

variable "mam_id" {
  description = "myanonamouse IP-locked dynamic seedbox session cookie value (mam_id)"
  type        = string
  sensitive   = true
}

variable "vpn_slskd_port" {
  description = "VPN forwarded port for slskd's Soulseek listener (DNAT'd to 192.168.30.11)"
  type        = string
  sensitive   = true
}

variable "resend_api_key" {
  description = "Resend API key (sending access), used as the SMTP password"
  type        = string
  sensitive   = true
}

variable "pushover_user_key" {
  description = "User key for Pushover(push notifications)"
  type        = string
  sensitive   = true
}

variable "pushover_api_token" {
  description = "API token for Pushover(push notifications)"
  type        = string
  sensitive   = true
}

variable "healthchecksio_heartbeat_url" {
  description = "URL for healthchecks.io heartbeats(Alertmanager dead mans snitch)"
  type        = string
  sensitive   = true
}

variable "curseforge_api_key" {
  description = "Curseforge developer API key"
  type        = string
  sensitive   = true
}

variable "hardcover_api_key" {
  description = "API token for Hardcover"
  type        = string
  sensitive   = true
}

variable "theintrodb_api_key" {
  description = "TheIntroDB API key for silo's theintrodb plugin"
  type        = string
  sensitive   = true
}

variable "openrouter_api_key" {
  description = "OpenRouter API key for silo's embeddings provider"
  type        = string
  sensitive   = true
}

variable "acoustid_api_key" {
  description = "AcoustID application API key for Octo's download fingerprint checks"
  type        = string
  sensitive   = true
}

variable "cluster_id" {
  description = "Kubernetes Cluster ID"
  type        = string
  sensitive   = true
}

variable "cluster_secret" {
  description = "Kubernetes cluster secret"
  type        = string
  sensitive   = true
}

variable "cluster_token" {
  description = "Kubernetes cluster token"
  type        = string
  sensitive   = true
}

variable "cluster_aggregator_ca_crt" {
  description = "Kubernetes cluster aggregator CA CRT"
  type        = string
  sensitive   = true
}

variable "cluster_aggregator_ca_key" {
  description = "Kubernetes cluster aggregator CA key"
  type        = string
  sensitive   = true
}

variable "cluster_secretbox_encryption_secret" {
  description = "Kubernetes cluster secretbox encryption secret"
  type        = string
  sensitive   = true
}

variable "cluster_service_account_key" {
  description = "Kubernetes cluster service account key"
  type        = string
  sensitive   = true
}

variable "cluster_etcd_ca_crt" {
  description = "Kubernetes cluster etcd CA CRT"
  type        = string
  sensitive   = true
}

variable "cluster_etcd_ca_key" {
  description = "Kubernetes cluster etcd CA key"
  type        = string
  sensitive   = true
}

variable "cluster_ca_crt" {
  description = "Kubernetes cluster CA CRT"
  type        = string
  sensitive   = true
}

variable "cluster_ca_key" {
  description = "Kubernetes cluster CA key"
  type        = string
  sensitive   = true
}

variable "machine_ca_crt" {
  description = "Kubernetes machine CA CRT"
  type        = string
  sensitive   = true
}

variable "machine_ca_key" {
  description = "Kubernetes machine CA key"
  type        = string
  sensitive   = true
}

variable "machine_token" {
  description = "Kubernetes machine token"
  type        = string
  sensitive   = true
}
