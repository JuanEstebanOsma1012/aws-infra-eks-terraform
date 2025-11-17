resource "aws_security_group" "allow_ssh" {

  name = "allow_ssh"
  vpc_id = var.vpc_id

  tags = {
    Name = "allow_ssh"
  }

}

resource "aws_vpc_security_group_ingress_rule" "ssh_rule" {

  from_port = 22
  to_port = 22
  ip_protocol = "tcp"
  security_group_id = aws_security_group.allow_ssh.id
  cidr_ipv4 = "0.0.0.0/0"

}

resource "aws_security_group" "allow_http" {

  name = "allow_http"
  vpc_id = var.vpc_id

  tags = {
    Name = "allow_http"
  }

}

resource "aws_vpc_security_group_ingress_rule" "http_rule" {

  from_port = 80
  to_port = 80
  ip_protocol = "tcp"
  security_group_id = aws_security_group.allow_http.id
  cidr_ipv4 = "0.0.0.0/0"

}

resource "aws_security_group" "allow_all_outbound" {

  name = "allow_all_outbound"
  vpc_id = var.vpc_id

  tags = {
    Name = "allow_all_outbound"
  }
  
}

resource "aws_vpc_security_group_egress_rule" "all_outbound_rule" {

  from_port = 0
  to_port = 0
  ip_protocol = "-1"
  security_group_id = aws_security_group.allow_all_outbound.id
  cidr_ipv4 = "0.0.0.0/0"

}

resource "aws_instance" "web_server" {

  ami           = "ami-020cba7c55df1f615" # Ubuntu Server 22.04 LTS (HVM), SSD Volume Type - us-east-1
  instance_type = "t2.micro"
  subnet_id     = var.subnet_id

  vpc_security_group_ids = [
    aws_security_group.allow_ssh.id,
    aws_security_group.allow_http.id,
    aws_security_group.allow_all_outbound.id
  ]

  user_data = templatefile("${path.module}/scripts/userdata.tftpl", {
    ssh_public_key = var.ssh_public_key
    ubuntu_codename = var.ubuntu_codename
  })

  tags = {
    Name = "WebServerInstance"
  }

}