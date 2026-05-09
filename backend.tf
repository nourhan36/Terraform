terraform {
  backend "s3" {
    bucket               = "nourhan-terraform-lab"
    key                  = "terraform-lab/terraform.tfstate"
    region               = "eu-north-1"
    workspace_key_prefix = "workspaces"
    encrypt              = true
  }
}