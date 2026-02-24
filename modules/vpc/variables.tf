variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "VPC_CIDR Block"
}


variable "environment" {
  description = "배포 환경"
  type = string
}

variable "project" {
  description = "프로젝트 이름"
  type = string
}

variable "public_subnet_cidrs" {
  description = "퍼블릭 서브넷 CIDR 목록"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "프라이빗 서브넷 CIDR 목록"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "availability_zones" {
  description = "가용영역 목록"
  type        = list(string)
  default     = ["ap-northeast-2a", "ap-northeast-2c"]
}