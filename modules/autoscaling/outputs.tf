output "autoscaling_group_name" {
  description = "오토스케일링 그룹 이름"
  value       = aws_autoscaling_group.this.name
}