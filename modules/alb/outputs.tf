output "alb_dns_name" {
  description = "ALB DNS 이름"
  value       = aws_lb.this.dns_name
}

output "target_group_arn" {
  description = "타겟 그룹 ARN"
  value       = aws_lb_target_group.this.arn
}