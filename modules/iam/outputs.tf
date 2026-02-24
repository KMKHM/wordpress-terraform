output "role_arn" {
  description = "IAM Role ARN"
  value       = aws_iam_role.this.arn
}

output "role_name" {
  description = "IAM Role 이름"
  value       = aws_iam_role.this.name
}

output "instance_profile_name" {
  description = "EC2 Instance Profile 이름"
  value       = aws_iam_instance_profile.this.name
}

output "instance_profile_arn" {
  description = "EC2 Instance Profile ARN"
  value       = aws_iam_instance_profile.this.arn
}