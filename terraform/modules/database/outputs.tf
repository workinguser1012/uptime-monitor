output "db_sg_id" {
  value = aws_security_group.db.id
}


output "secret_arn" {
  value      = aws_secretsmanager_secret.db.arn
  depends_on = [aws_secretsmanager_secret_version.db]
}