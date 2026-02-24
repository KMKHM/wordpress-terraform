variable "project" {
  description = "프로젝트 이름"
  type        = string
}

variable "environment" {
  description = "배포 환경 (dev, staging, prod)"
  type        = string
}

variable "role_name" {
  description = "IAM Role 이름 suffix"
  type        = string
  default     = "ec2-role"
}

