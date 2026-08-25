resource "aws_ecs_cluster" "cluster_ecs" {
    name = "app_cluster"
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