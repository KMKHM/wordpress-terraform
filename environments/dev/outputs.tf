# output "instance_public_ip" {
#   value       = module.ec2.public_ip
#   description = "EC2 instance public IP"
# }
#
# output "instance_id" {
#   value       = module.ec2.instance_id
#   description = "EC2 instance ID"
# }

# output "access_key_id" {
#   value     = module.s3.access_key_id
#   sensitive = true
# }
#
# output "secret_access_key" {
#   value     = module.s3.secret_access_key
#   sensitive = true
# }
#
# output "bucket_name" {
#   value = module.s3.bucket_name
# }

output "bucket_id" {
  description = "S3 버킷 이름"
  value = module.s3.bucket_id # 모듈의 outputs 참조
}

output "bucket_arn" {
  description = "S3 버킷 ARN"
  value = module.s3.bucket_arn
}

output "vpc_id" {
  description = "VPC ID"
  value = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR"
  value = module.vpc.vpc_cidr
}

output "public_subnet_ids" {
  description = "퍼블릭 서브넷 ID 목록"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "프라이빗 서브넷 ID 목록"
  value       = module.vpc.private_subnet_ids
}

output "ec2_sg_id" {
  description = "EC2 보안그룹 ID"
  value       = module.security_group.ec2_sg_id
}

output "efs_sg_id" {
  description = "EFS 보안그룹 ID"
  value       = module.security_group.efs_sg_id
}

output "efs_id" {
  description = "EFS ID"
  value       = module.efs.efs_id
}

output "efs_dns_name" {
  description = "EFS DNS 이름"
  value       = module.efs.efs_dns_name
}

output "alb_dns_name" {
  description = "ALB DNS 이름"
  value       = module.alb.alb_dns_name
}

output "target_group_arn" {
  description = "타겟 그룹 ARN"
  value       = module.alb.target_group_arn
}

output "db_endpoint" {
  description = "RDS 엔드포인트"
  value       = module.rds.db_endpoint
}