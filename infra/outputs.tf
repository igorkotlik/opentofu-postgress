output "database_endpoint" {
  description = "Endpoint do połączenia z bazą danych"
  value       = aws_db_instance.postgres.endpoint
}

output "database_port" {
  description = "Port bazy danych"
  value       = aws_db_instance.postgres.port
}