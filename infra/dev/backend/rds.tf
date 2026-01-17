resource "aws_db_subnet_group" "db" {
  name       = "${var.project_name}-db-subnet"
  subnet_ids = module.vpc.private_subnets
}

resource "aws_db_instance" "postgres" {
  identifier = "${var.project_name}-postgres"

  engine         = "postgres"
  engine_version = "15.4"
  instance_class = "db.t3.micro"

  allocated_storage = 20
  db_name           = "financeman"
  username          = var.db_username
  password          = var.db_password

  db_subnet_group_name = aws_db_subnet_group.db.name
  skip_final_snapshot  = true
}
