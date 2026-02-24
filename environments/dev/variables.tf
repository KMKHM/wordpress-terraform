variable "aws_region" {
  type        = string
  description = "AWS 리전"
  default     = "ap-northeast-2"
}


variable "public_key_path" {
  type        = string
  description = "Path to SSH public key"
  default = ""
}

variable "ssh_allowed_cidr" {
  type        = list(string)
  description = "Allowed CIDR blocks for SSH"
  default     = ["0.0.0.0/0"]
}

variable "vpc_cidr" {
  description = "VPC CIDR 블록"
  type = string
  default = "10.0.0.0/16"
}

variable "bucket_name" {
  description = "S3 버킷 이름"
  type        = string
}

variable "environment" {
  description = "배포 환경"
  type        = string
  default     = "dev"
}

variable "project" {
  description = "프로젝트 이름"
  type = string
  default = "Test"
}

variable "public_subnet_cidrs" {
  description = "퍼블릭 서브넷 CIDR"
  type = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "프라이빗 서브넷 CIDR"
  type = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "availability_zones" {
  description = "가용영역 목록"
  type        = list(string)
  default     = ["ap-northeast-2a", "ap-northeast-2c"]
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