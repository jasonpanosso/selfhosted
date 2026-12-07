resource "random_password" "navidrome_admin_password" {
  length  = 64
  special = false
}

resource "bitwarden-secrets_secret" "navidrome_admin_password" {
  key        = "NAVIDROME_ADMIN_PASSWORD"
  value      = random_password.navidrome_admin_password.result
  project_id = bitwarden_project.this.id
  note       = "Navidrome \"admin\" user, created on first start; Octo signs in with it for rescans"
}

resource "random_password" "slskd_web_password" {
  length  = 64
  special = false
}

resource "bitwarden-secrets_secret" "slskd_web_password" {
  key        = "SLSKD_WEB_PASSWORD"
  value      = random_password.slskd_web_password.result
  project_id = bitwarden_project.this.id
  note       = "slskd web UI/API password for the \"octo\" user"
}

resource "random_pet" "soulseek_username" {
  length    = 3
  separator = "-"
}

resource "bitwarden-secrets_secret" "soulseek_username" {
  key        = "SOULSEEK_USERNAME"
  value      = random_pet.soulseek_username.id
  project_id = bitwarden_project.this.id
  note       = "Soulseek account name for slskd"
}

resource "random_password" "soulseek_password" {
  length  = 32
  special = false
}

resource "bitwarden-secrets_secret" "soulseek_password" {
  key        = "SOULSEEK_PASSWORD"
  value      = random_password.soulseek_password.result
  project_id = bitwarden_project.this.id
  note       = "Soulseek account password for slskd; the server sets it on the account's first login"
}

resource "bitwarden-secrets_secret" "vpn_slskd_port" {
  key        = "VPN_SLSKD_PORT"
  value      = var.vpn_slskd_port
  project_id = bitwarden_project.this.id
  note       = "VPN forwarded port for slskd's Soulseek listener"
}

resource "bitwarden-secrets_secret" "acoustid_api_key" {
  key        = "ACOUSTID_API_KEY"
  value      = var.acoustid_api_key
  project_id = bitwarden_project.this.id
  note       = "AcoustID application key, Octo's own lookup lane (Soulseek__AcoustIdApiKey)"
}
