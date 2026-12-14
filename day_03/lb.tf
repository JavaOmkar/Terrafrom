# Home Target Group
resource "aws_lb_target_group" "Home_TG" {
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  tags = {
    Name = "Home_TG"
  }
}

# Mobile Target Group
resource "aws_lb_target_group" "Mobile_TG" {
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path = "/mobile"
  }

  tags = {
    Name = "Mobile_TG"
  }

}

# Cloth Target Group
resource "aws_lb_target_group" "Cloth_TG" {
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path = "/cloth"
  }

  tags = {
    Name = "Cloth_TG"
  }

}

# Load Balancer
resource "aws_lb" "my_lb" {
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.my_sg.id]
  subnets            = var.subnets

  tags = {
    Name = "my-lb"
  }
}

# Load Balancer Listener for Home
resource "aws_lb_listener" "alb_listener" {
  load_balancer_arn = aws_lb.my_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.Home_TG.arn
  }
}

# Load Balancer Listener Rule for Mobile
resource "aws_lb_listener_rule" "mobile_rule" {
  listener_arn = aws_lb_listener.alb_listener.arn
  priority     = 101

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.Mobile_TG.arn
  }

  condition {
    path_pattern {
      values = ["/mobile/*"]
    }
  }
}

# Load Balancer Listener Rule for Cloth
resource "aws_lb_listener_rule" "cloth_rule" {
  listener_arn = aws_lb_listener.alb_listener.arn
  priority     = 102

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.Cloth_TG.arn
  }

  condition {
    path_pattern {
      values = ["/cloth/*"]
    }
  }
}

# ALB Output
output "alb_dns_name" {
  value = aws_lb.my_lb.dns_name
}