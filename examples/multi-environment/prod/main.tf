provider "aws" {
  region = "eu-central-1"
}

module "logs" {
  source = "../modules/observability"

  environment    = "prod"
  retention_days = 90
  enable_alarm   = true
}

output "api_log_group" {
  value = module.logs.log_group_name
}
