variable "ami_id" {
  type        = string
  description = "AMI ID"
}

variable "instance_type" {
  type        = string
  description = "Instance type"
  default     = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "Key pair name"
}

variable "security_group_ids" {
  type        = list(string)
  description = "Security group IDs"
}

variable "user_data" {
  type        = string
  description = "User data script"
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply"
  default     = {}
}