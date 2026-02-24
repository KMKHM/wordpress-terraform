output "efs_id" {
  description = "EFS ID"
  value       = aws_efs_file_system.this.id
}

output "efs_dns_name" {
  description = "EFS DNS 이름"
  value       = aws_efs_file_system.this.dns_name
}