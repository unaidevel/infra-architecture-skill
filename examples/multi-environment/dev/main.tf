provider "aws" {
  region = "eu-west-1"
}

module "logs" {
  source = "../modules/observability"

  environment    = "dev"
  retention_days = 7
  enable_alarm   = false
}

output "api_log_group" {
  value = module.logs.log_group_name
}
