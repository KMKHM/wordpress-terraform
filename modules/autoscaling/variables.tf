variable "project" {
  description = "프로젝트 이름"
  type        = string
}

variable "environment" {
  description = "배포 환경"
  type        = string
}

variable "ami_id" {
  description = "AMI ID"
  type        = string
}

variable "instance_type" {
  description = "인스턴스 타입"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "키페어 이름"
  type        = string
}

variable "ec2_sg_id" {
  description = "EC2 보안그룹 ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "프라이빗 서브넷 ID 목록"
  type        = list(string)
}

variable "target_group_arn" {
  description = "ALB 타겟 그룹 ARN"
  type        = string
}

variable "min_size" {
  description = "최소 인스턴스 수"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "최대 인스턴스 수"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "원하는 인스턴스 수"
  type        = number
  default     = 1
}

variable "efs_dns_name" {
  description = "EFS DNS 이름"
  type        = string
}

variable "instance_profile_name" {
  description = "EC2 IAM 인스턴스 프로파일 이름"
  type        = string
}

variable "s3_bucket_name" {
  description = "설정파일이 있는 S3 버킷 이름"
  type        = string
}