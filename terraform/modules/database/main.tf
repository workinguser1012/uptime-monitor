# letters and numbers only: special characters break a password inside a URL
resource "random_password" "db" {
  length  = 24
  special = false
}

resource "aws_db_subnet_group" "this" {
  name       = "${var.name}-db"
  subnet_ids = var.private_subnet_ids
}
resource "aws_security_group" "db" {
  name   = "${var.name}-db-sg"
  vpc_id = var.vpc_id
}

resource "aws_db_instance" "this" {
  allocated_storage = 20
  db_name           = "mydb"
  engine            = "postgres"
  engine_version    = "14.25"
  instance_class    = "db.t3.micro"
  username          = var.db_name
  password          = random_password.db.result
  storage_encrypted = true


  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [aws_security_group.db.id]
  publicly_accessible    = false
  multi_az               = false

  backup_retention_period = 1
  apply_immediately       = true

  skip_final_snapshot = true
  deletion_protection = false


}
resource "aws_secretsmanager_secret" "db" {
  name                    = "${var.name}/database-url"
  recovery_window_in_days = 0
}


resource "aws_secretsmanager_secret_version" "db" {
  secret_id     = aws_secretsmanager_secret.db.id
  secret_string = "postgresql://${var.db_username}:${random_password.db.result}@${aws_db_instance.this.address}:5432/${aws_db_instance.this.db_name}?sslmode=require"


}


