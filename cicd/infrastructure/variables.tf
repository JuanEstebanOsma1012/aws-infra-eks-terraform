variable "region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "ssh_public_key" {
  description = "SSH public key to be added to the instance for access"
  type        = string
  default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCVlJoPf15ubo7PVF3T+N2HxPbiQfIE5QLWKQyHTKTfuy3TPC5y96LYeE4kPzqPCxMZW/3AX8JSlC4WZ8+hihpnO/5ZB/yiagTE0jIYOvxuz+YaL+UlAjz16Oo8bkN+zwDHJ2Qy7PrkzzYhx1cLESf6BLILl5IYgt17T2jO2QKbnZmmdEGNt0iea1DPyKBvoZJe0a1ldAY3tPjLeKoS6ZEYGr2dnWoVPXKChVr/5js9XoOuxpPGImI3BprdbXL/SBeCCM5XMIeSxMhTWeuH02QN7DQyv4g4vUD4vsxrjaFX3gYV2VpwK+1c/uqwpJIHviJOYa3e0ZoHp823Wb3G540JR3P0yMQiJQH4SgV2TmK/iaYxj2unTTMbpQwAcdJnLO5cpCtJ/WdDLVxw7cGUzRpBPjolbUBQN7xZoQbSuYfXFfXKlyx8heiMCuTYRRpfdsPTCgpexDnr1BQ5UDw60LeJLaHbacZY+dtxV+rt+FVEVu21kL8th9Z/BGJHR38kNCthtv8uRKoE9zfVTKEGZuS/WB5QBIUJf8uMV7T9kFqZJeR5xaD2TvRrH5X+LeCbTkiPttbV91uvZxWekByO1VzwBAVPo4lcgqjxWIni3DicX5LyCHqDI2kzs8ATJhKQ4WTvDy21xwFczYBXxZuJriIcznpJ4YBBwd+Ln4vp7tsDGw== juan@juan-IdeaPad-3-15ALC6"
}

variable "ubuntu_codename" {
  description = "Ubuntu codename for the instance (e.g., jammy, focal)"
  type        = string
  default     = "noble"
}