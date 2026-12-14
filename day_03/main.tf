# Security Group
resource "aws_security_group" "my_sg" {
  name        = "my_sg"
  description = "Allow HTTP and SSH traffic"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Home Launch Template
resource "aws_launch_template" "Home_LT" {
  name                   = "Home_LT"
  image_id               = var.image_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  user_data = base64encode(<<-EOF
              #!/bin/bash
              apt update -y
              apt install nginx -y
              echo "<h1>Welcome to my Home Page</h1>" > /var/www/html/index.html
              systemctl start nginx
              systemctl enable nginx
              EOF
  )
  tags = {
    env = var.env
  }
}

# Mobile Launch Template
resource "aws_launch_template" "Mobile_LT" {
  name                   = "Mobile_LT"
  image_id               = var.image_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  user_data = base64encode(<<-EOF
                #!/bin/bash
                apt update -y
                apt install nginx -y
                mkdir -p /var/www/html/mobile
                echo "<h1>Welcome to my Mobile Page</h1>" > /var/www/html/mobile/index.html
                systemctl start nginx
                systemctl enable nginx
                EOF
  )
  tags = {
    env = var.env
  }
}

# Cloth Launch Template
resource "aws_launch_template" "Cloth_LT" {
  name                   = "Cloth_LT"
  image_id               = var.image_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  user_data = base64encode(<<-EOF
                #!/bin/bash
                apt update -y
                apt install nginx -y
                mkdir -p /var/www/html/cloth
                echo "<h1>Welcome to my Cloth Page</h1>" > /var/www/html/cloth/index.html
                systemctl start nginx
                systemctl enable nginx
                EOF
  )
  tags = {
    env = var.env
  }
}

# Home Auto Scaling Group
resource "aws_autoscaling_group" "Home_ASG" {
  name              = "Home_ASG"
  desired_capacity  = 1
  min_size          = 1
  max_size          = 1
  target_group_arns = [aws_lb_target_group.Home_TG.arn]
  launch_template {
    id = aws_launch_template.Home_LT.id
  }
  availability_zones = var.availability_zones
}

# Mobile Auto Scaling Group
resource "aws_autoscaling_group" "Mobile_ASG" {
  name              = "Mobile_ASG"
  desired_capacity  = 1
  min_size          = 1
  max_size          = 2
  target_group_arns = [aws_lb_target_group.Mobile_TG.arn]
  launch_template {
    id = aws_launch_template.Mobile_LT.id
  }
  availability_zones = var.availability_zones
}

# Cloth Auto Scaling Group
resource "aws_autoscaling_group" "Cloth_ASG" {
  name              = "Cloth_ASG"
  desired_capacity  = 1
  min_size          = 1
  max_size          = 2
  target_group_arns = [aws_lb_target_group.Cloth_TG.arn]
  launch_template {
    id = aws_launch_template.Cloth_LT.id
  }
  availability_zones = var.availability_zones
}

# Home Auto Scaling Policy
resource "aws_autoscaling_policy" "Home_ASG_Policy" {
  name                   = "Home_ASG_Policy"
  autoscaling_group_name = aws_autoscaling_group.Home_ASG.name
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 70.0
  }
}

# Mobile Auto Scaling Policy
resource "aws_autoscaling_policy" "Mobile_ASG_Policy" {
  name                   = "Mobile_ASG_Policy"
  autoscaling_group_name = aws_autoscaling_group.Mobile_ASG.name
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 70.0
  }
}

# Cloth Auto Scaling Policy
resource "aws_autoscaling_policy" "Cloth_ASG_Policy" {
  name                   = "Cloth_ASG_Policy"
  autoscaling_group_name = aws_autoscaling_group.Cloth_ASG.name
  policy_type            = "TargetTrackingScaling"
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 70.0
  }
}