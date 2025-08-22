output "rds_endpoint" {
  description = "Connect string host for the RDS instance"
  value       = aws_db_instance.postgres.address
}

output "rds_port" {
  value = aws_db_instance.postgres.port
}