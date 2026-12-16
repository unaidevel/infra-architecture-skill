provider "aws" {
  region = "eu-west-1"
}

locals {
  workloads = {
    export = { retention = 86400, threshold = 50 }
    import = { retention = 345600, threshold = 100 }
  }
}

module "jobs" {
  for_each = local.workloads
  source   = "./modules/queue"

  queue_name        = "jobs-${each.key}"
  retention_seconds = each.value.retention
}

locals {
  queue_names = { for key, job in module.jobs : key => job.name }
}

module "backlog" {
  for_each = local.workloads
  source   = "./modules/monitor"

  queue_name = local.queue_names[each.key]
  threshold  = each.value.threshold
}

output "queue_arns" {
  value = { for key, job in module.jobs : key => job.arn }
}
