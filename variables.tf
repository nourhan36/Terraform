variable "project" {
  type    = string
  default = "tf-lab"
}

variable "aws_profile" {
  type    = string
  default = "default"
}

variable "aws_region" {
  type = string
}

variable "alerts_region" {
  type    = string
  default = "eu-north-1"
}

variable "state_bucket_name" {
  type = string
}

variable "enable_state_alerts" {
  type    = bool
  default = false
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidrs" {
  type = list(string)
}

variable "private_subnet_cidrs" {
  type = list(string)
}

variable "key_name" {
  type    = string
  default = null
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ses_email" {
  type = string
}

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type      = string
  sensitive = true
}