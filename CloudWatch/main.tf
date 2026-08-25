resource "aws_cloudwatch_log_group" "cloudwatch" {
        name ="/ecs/app"
        retention_in_days = 7
        tags = {
          Name = "cloudwatch"
          ENV = "dev"
        }
}