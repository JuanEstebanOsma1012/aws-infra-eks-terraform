terraform {
    required_providers {
        aws = {
        source  = "hashicorp/aws"
        version = "~> 5.0"
        }
    }

    required_version = ">= 1.0"
}

provider "aws" {
    region  = var.region
}

module "network" {
    source = "./modules/network"
}

module "instance" {
    source = "./modules/instance"

    ssh_public_key = var.ssh_public_key
    ubuntu_codename = var.ubuntu_codename
    vpc_id    = module.network.vpc_id
    subnet_id = module.network.subnet_ids[0]
}