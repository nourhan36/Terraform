resource "aws_db_subnet_group" "mysql" {
  name       = "${local.name}-mysql-subnet-group"
  subnet_ids = module.network.private_subnet_ids

  tags = merge(local.tags, {
    Name = "${local.name}-mysql-subnet-group"
  })
}

resource "aws_db_instance" "mysql" {
  identifier             = "${local.name}-mysql"
  engine                 = "mysql"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.mysql.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false
  skip_final_snapshot    = true
  deletion_protection    = false

  tags = merge(local.tags, {
    Name = "${local.name}-mysql"
  })
}