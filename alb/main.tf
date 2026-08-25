resource "aws_lb" "load_balancer" {
  name               = "devops-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    aws_security_group.aws_security_group_alb.id
  ]

  subnets = [
    aws_subnet.public_subnet_a.id,
    aws_subnet.public_subnet_b.id
  ]

  tags = {
    Name = "devops-alb"
    ENV  = "DEV"
  }
}

resource "aws_lb_target_group" "target_group" {
  name        = "app-target-group"
  port        = 8080
  protocol    = "HTTP"
  vpc_id      = aws_vpc.vpc_infra.id
  target_type = "ip"

  health_check {
    path     = "/"
    protocol = "HTTP"
    port     = "traffic-port"
  }

  tags = {
    Name = "app-target-group"
    ENV  = "DEV"
  }
}

resource "aws_lb_listener" "listener_http" {
  load_balancer_arn = aws_lb.load_balancer.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.target_group.arn
  }
}