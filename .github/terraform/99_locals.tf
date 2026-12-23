locals {
  # Common Tags:
  common_tags = {
    CreatedBy   = "Terraform"
    Environment = var.env
    Owner       = upper(var.prefix)
    Source      = "https://github.com/pagopa/p4pa-pu-fe-e2e" # Repository URL
    CostCenter  = "TS310 - PAGAMENTI & SERVIZI"
  }

  # Repo
  github = {
    org        = "pagopa"
    repository = "p4pa-pu-fe-e2e"
  }

  env_secrets   = {}
  env_variables = {}

  repo_secrets = var.env_short == "p" ? {
    USER_ADMIN_USERNAME_UAT = data.azurerm_key_vault_secret.pu_fe_e2e_uat_test_admin_user[0].value
    USER_ADMIN_PASSWORD_UAT = data.azurerm_key_vault_secret.pu_fe_e2e_uat_test_admin_password[0].value
    USER_OPERATOR_USERNAME_UAT = data.azurerm_key_vault_secret.pu_fe_e2e_uat_test_operator_user[0].value
    USER_OPERATOR_PASSWORD_UAT = data.azurerm_key_vault_secret.pu_fe_e2e_uat_test_operator_password[0].value
    SLACK_WEBHOOK_URL = data.azurerm_key_vault_secret.slack_webhook[0].value
  } : {}

  repo_env = var.env_short == "p" ? {} : {}

  map_repo = {
    "dev" : "*",
    "uat" : "uat"
    "prod" : "main"
  }
}
