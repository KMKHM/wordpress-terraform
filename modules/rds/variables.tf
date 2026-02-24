variable "project" {
  description = "프로젝트 이름"
  type        = string
}

variable "environment" {
  description = "배포 환경"
  type        = string
}

variable "private_subnet_ids" {
  description = "프라이빗 서브넷 ID 목록"
  type        = list(string)
}

variable "rds_sg_id" {
  description = "RDS 보안그룹 ID"
  type        = string
}

variable "db_name" {
  description = "DB 이름"
  type        = string
}

variable "db_user" {
  description = "DB 유저"
  type        = string
}

variable "db_password" {
  description = "DB 패스워드"
  type        = string
  sensitive   = true
}