output "public_ip" {
    description = "The public IP address of the instance"
    value = module.instance.instance_ip
}