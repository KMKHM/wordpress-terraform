# output "bucket_name" {
#   value = aws_s3_bucket.this.bucket
# }
#
# output "bucket_arn" {
#   value = aws_s3_bucket.this.arn
# }
#
# output "access_key_id" {
#   value     = aws_iam_access_key.this.id
#   sensitive = true
# }
#
# output "secret_access_key" {
#   value     = aws_iam_access_key.this.secret
#   sensitive = true
# }

output "bucket_id" {
  description = "S3 버킷 이름"
  value = aws_s3_bucket.this.id
}

output "bucket_arn" {
  description = "S3 버킷 ARN"
  value = aws_s3_bucket.this.arn
}

output "bucket_name" {
  description = "S3 버킷 이름"
  value       = aws_s3_bucket.this.bucket
}