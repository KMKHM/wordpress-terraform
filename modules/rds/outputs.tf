output "db_endpoint" {
  description = "RDS 엔드포인트"
  value       = aws_db_instance.this.endpoint
}

output "db_name" {
  description = "DB 이름"
  value       = aws_db_instance.this.db_name
}