module "bitwarden_secrets" {
  source       = "./bitwarden_secrets"
  project_name = "selfhosted_secrets"

  organization_id                   = var.bitwarden_organization_id
  cloudflare_api_token              = cloudflare_api_token.cert_manager.value
  cloudflare_external_dns_api_token = cloudflare_api_token.external_dns.value
  vpn_firewall_input_ports          = var.vpn_firewall_input_ports
  mam_id                            = var.mam_id
  vpn_slskd_port                    = var.vpn_slskd_port

  b2_bucket_id                      = b2_bucket.backups.bucket_id
  b2_cnpg_access_key_id             = b2_application_key.cnpg.application_key_id
  b2_cnpg_secret_access_key         = b2_application_key.cnpg.application_key
  b2_talos_backup_access_key_id     = b2_application_key.talos_backup.application_key_id
  b2_talos_backup_secret_access_key = b2_application_key.talos_backup.application_key

  resend_api_key = var.resend_api_key

  pushover_user_key            = var.pushover_user_key
  pushover_api_token           = var.pushover_api_token
  healthchecksio_heartbeat_url = var.healthchecksio_heartbeat_url
  curseforge_api_key           = var.curseforge_api_key
  hardcover_api_key            = var.hardcover_api_key
  theintrodb_api_key           = var.theintrodb_api_key
  openrouter_api_key           = var.openrouter_api_key
  acoustid_api_key             = var.acoustid_api_key
}

module "cluster_secrets" {
  source          = "./cluster_secrets"
  project_name    = "cluster_secrets"
  organization_id = var.bitwarden_organization_id

  cluster_id                          = var.cluster_id
  cluster_token                       = var.cluster_token
  cluster_secret                      = var.cluster_secret
  cluster_ca_crt                      = var.cluster_ca_crt
  cluster_ca_key                      = var.cluster_ca_key
  cluster_etcd_ca_crt                 = var.cluster_etcd_ca_crt
  cluster_etcd_ca_key                 = var.cluster_etcd_ca_key
  cluster_aggregator_ca_crt           = var.cluster_aggregator_ca_crt
  cluster_aggregator_ca_key           = var.cluster_aggregator_ca_key
  cluster_service_account_key         = var.cluster_service_account_key
  cluster_secretbox_encryption_secret = var.cluster_secretbox_encryption_secret

  machine_token  = var.machine_token
  machine_ca_crt = var.machine_ca_crt
  machine_ca_key = var.machine_ca_key
}
