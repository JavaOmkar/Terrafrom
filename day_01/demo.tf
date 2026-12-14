provider "aws" {
  region = "ap-southeast-2"
}

# Step 1: Create Security Group
resource "aws_security_group" "my_sg" {
  name        = "terraform-sg"
  description = "Security group created using Terraform"

  # SSH access
  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP access
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTPS access
  ingress {
    description = "Allow HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Terraform-SG"
  }
}

# Step 2: Create EC2 Instance
resource "aws_instance" "my_instance" {
  ami           = "ami-053ba1bd74519b67b"
  instance_type = "t3.small"
  key_name      = "id_gauri"

  # Attach Terraform-created Security Group
  vpc_security_group_ids = [
    aws_security_group.my_sg.id
  ]

  tags = {
    Name = "Terraform-EC2"
  }
}
