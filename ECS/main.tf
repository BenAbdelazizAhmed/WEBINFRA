resource "aws_ecs_cluster" "cluster_ecs" {
    name = "app_cluster"
    setting {
      name = "ContainerInsights"
      value = "enabled"
    }
    tags = {
      Name = "cluster_ecs"
      ENV = "DEV"
    }
}

resource "aws_ecs_service" "machine_ecs" {
  name = "app_service"
  cluster = aws_ecs_cluster.app_cluster.id
  task_definition = aws_ecs_task_definition.app.arn
  desired_count = 2
  launch_type = "FARGATE"
  load_balancer {
    target_group_arn = aws_lb_target_group.app_tg.arn
    container_name = "app"
    container_port = 8080
     }
}


resource "aws_ecs_task_definition" "ecs_task" {
    family = "app-test"
    cpu = "256"
    memory = "512"
    requires_compatibilities = ["fargate"]
    network_mode = "awsvpc"
    execution_role_arn = aws_iam_role.ecs_acces.arn
    container_definitions = jsonencode([
  {
    name  = "app"
    image = "${aws_ecr_repository.app.repository_url}:latest"

    portMappings = [
      {
        containerPort = 8080
      }
    ]
  }
])
}