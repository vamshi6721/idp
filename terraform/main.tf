provider "aws" {
  region = var.region
}

resource "aws_security_group" "idp_sg" {
  name = "idp-sg"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Flask App"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Nginx"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Grafana"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Prometheus"
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "idp-security-group"
  }
}

resource "aws_s3_bucket" "idp_bucket" {
  bucket = "vamshi-idp-bucket-2026-us"

  tags = {
    Name = "idp-bucket"
  }
}

resource "aws_instance" "idp_ec2" {
  ami                    = "ami-0eb38b817b93460ac"
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.idp_sg.id]

  tags = {
    Name = "idp-server"
  }

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install docker git -y
              systemctl start docker
              systemctl enable docker
              usermod -aG docker ec2-user
              EOF
}