aws_region          = "eu-west-1"
alerts_region       = "eu-west-1"
state_bucket_name   = "nourhan-terraform-lab"
enable_state_alerts = true
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

instance_type = "t3.micro"

ses_email = "nourhanibrahim2004@gmail.com"

db_name     = "appdb"
db_username = "admin"
db_password = "ChangeMeStrongPassword123!"