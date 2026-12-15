# My EC2 module
resource "aws_instance" "my_ec2" {
  ami = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  subnet_id = var.subnet_id
    tags = {
        Name = "${var.project}-my_ec2"
        env  = var.env
    }
}

# Security group for the EC2 instance
resource "aws_security_group" "my_sg" {
    vpc_id = var.vpc_id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"] 
        description = "SSH"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"] 
        description = "HTTP"
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "All traffic"
    }

    tags = {
        Name = "${var.project}-my_sg"
        env  = var.env
    }
}