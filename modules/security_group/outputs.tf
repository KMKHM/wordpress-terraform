output "ec2_sg_id" {
  description = "EC2 보안그룹 ID"
  value       = aws_security_group.ec2.id
}

output "efs_sg_id" {
  description = "EFS 보안그룹 ID"
  value       = aws_security_group.efs.id
}

output "alb_sg_id" {
  description = "ALB 보안그룹 ID"
  value       = aws_security_group.alb.id
}

output "rds_sg_id" {
  description = "RDS 보안그룹 ID"
  value       = aws_security_group.rds.id
}