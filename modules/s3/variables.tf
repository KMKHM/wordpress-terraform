# variable "bucket_name" {
#   description = "S3 bucket name"
#   type        = string
# }
#
# variable "allowed_origins" {
#   description = "CORS allowed origins"
#   type        = list(string)
#   default     = ["http://localhost:3000"]
# }

variable "bucket_name" {
  description = "S3 버킷 이름"
  type = string
}

variable "environment" {
  description = "배포 환경"
  type = string
  default = "dev"
}