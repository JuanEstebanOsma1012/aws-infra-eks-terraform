resource "aws_vpc" "main" {

    cidr_block = "192.168.0.0/24"
    tags = {
        Name = "main_vpc"
    }

}

resource "aws_subnet" "public" {

    count = 2
    vpc_id = aws_vpc.main.id
    cidr_block = [
        "192.168.0.0/25",
        "192.168.0.128/25"
    ][count.index]
    availability_zone = ["us-east-1a", "us-east-1b"][count.index]
    map_public_ip_on_launch = true
    tags = {
        Name = "public-subnet-${count.index}"
    }

}

resource "aws_internet_gateway" "igw" {

    vpc_id = aws_vpc.main.id
    tags = {
        Name = "main-igw"
    }

}

resource "aws_route_table" "public" {

    vpc_id = aws_vpc.main.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
        Name = "public-rt"
    }

}

resource "aws_route_table_association" "public" {

    count = 2
    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public.id

}