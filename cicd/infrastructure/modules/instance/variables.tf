variable "vpc_id" {
    description = "General VPC ID from terraform"
    type = string
}

variable "subnet_id" {
    description = "General Subnet ID from terraform"
    type = string
}

variable "ssh_public_key" {
  description = "SSH public key to be added to the instance for access"
  type        = string
}

variable "ubuntu_codename" {
  description = "Ubuntu codename for the instance (e.g., jammy, focal)"
  type        = string
  default     = "noble"
}