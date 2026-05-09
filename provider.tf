provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

provider "aws" {
  alias   = "alerts"
  region  = var.alerts_region
  profile = var.aws_profile
}