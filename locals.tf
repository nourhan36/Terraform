locals {
  env  = terraform.workspace
  name = "${var.project}-${local.env}"

  enable_alerts = var.enable_state_alerts

  tags = {
    Project     = var.project
    Environment = local.env
    ManagedBy   = "Terraform"
  }
}