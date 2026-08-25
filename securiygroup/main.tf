resource "aws_security_group" "aws_security_group_alb" {
  name        = "aws_security_group_alb"
  description = "Security group for ALB"
  vpc_id      = aws_vpc.vpc_infra.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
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
    Name = "alb-security-group"
    ENV  = "DEV"
  }
}


resource "aws_security_group" "security_group_fargate" {
  name        = "security_group_fargate"
  description = "Security group for Fargate"
  vpc_id      = aws_vpc.vpc_infra.id

  ingress {
    from_port = 8080
    to_port   = 8080
    protocol  = "tcp"

    security_groups = [
      aws_security_group.aws_security_group_alb.id
    ]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "fargate-security-group"
    ENV  = "DEV"
  }
}


resource "aws_security_group" "redis_sg" {
  name        = "redis-sg"
  description = "Security group for Redis"
  vpc_id      = aws_vpc.vpc_infra.id

  ingress {
    from_port = 6379
    to_port   = 6379
    protocol  = "tcp"

    security_groups = [
      aws_security_group.security_group_fargate.id
    ]
  }

  tags = {
    Name = "redis-security-group"
    ENV  = "DEV"
  }
}