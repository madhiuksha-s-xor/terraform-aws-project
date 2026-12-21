variable "vpc_id" {
  description = "VPC ID for the security group"
  type        = string
}

variable "ssh_cidr" {
  description = "Trusted public IP address in CIDR format"
  type        = string
}
