terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.99.1"
    }
  }
}
# resource "aws_s3_bucket" "this" {
#   bucket = var.bucket_name
# }
#
# resource "aws_s3_bucket_cors_configuration" "this" {
#   bucket = aws_s3_bucket.this.id
#
#   cors_rule {
#     allowed_headers = ["*"]
#     allowed_methods = ["GET", "PUT", "POST"]
#     allowed_origins = var.allowed_origins
#     max_age_seconds = 3000
#   }
# }
#
# resource "aws_s3_bucket_public_access_block" "this" {
#   bucket = aws_s3_bucket.this.id
#
#   block_public_acls       = true
#   block_public_policy     = true
#   ignore_public_acls      = true
#   restrict_public_buckets = true
# }
#
# resource "aws_iam_user" "this" {
#   name = "${var.bucket_name}-user"
# }
#
# resource "aws_iam_access_key" "this" {
#   user = aws_iam_user.this.name
# }
#
# resource "aws_iam_user_policy" "this" {
#   name = "${var.bucket_name}-policy"
#   user = aws_iam_user.this.name
#
#   policy = jsonencode({
#     Version = "2012-10-17"
#     Statement = [
#       {
#         Effect = "Allow"
#         Action = [
#           "s3:GetObject",
#           "s3:PutObject",
#           "s3:DeleteObject",
#           "s3:ListBucket"
#         ]
#         Resource = [
#           aws_s3_bucket.this.arn,
#           "${aws_s3_bucket.this.arn}/*"
#         ]
#       }
#     ]
#   })
# }

# -----------------------------------------------------------------------------------------------------------------------------------------------------------------
resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name
  tags = {
    Evironment = var.environment
    ManagedBy = "terraform"
  }
}