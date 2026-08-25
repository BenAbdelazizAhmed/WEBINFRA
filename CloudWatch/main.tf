resource "aws_cloudwatch_log_group" "cloudwatch" {
        name ="/ecs/app"
        retention_in_days = 7
        tags = {
          Name = "cloudwatch"
          ENV = "dev"
        }
}


resource "aws_cloudwatch_alarm" "ecs_cpu_alarm" {
    alarm_name ="ecs-hight-cpu"
    alarm_description = "CPU ECS superieurs a 80%"
    comparison_operator = "GreaterThanThreshold"
    evaluation_periods = 2
    datapoints_to_alarm = 2
    metric_name = "CPUUTILISATION"
    namespace = "AWS/ECS"
    period = 60
    statistic = Average 
     threshold = 80

  dimensions = {
    ClusterName = aws_ecs_cluster.cluster_ecs.name
    ServiceName = aws_ecs_service.app_service.name
  }

  treat_missing_data = "notBreaching"

  tags = {
    Name = "ecs-high-cpu"
    ENV  = "DEV"
  }
}


resource "aws_cloudwatch_metric_alarm" "ecs_memory_high" {
  alarm_name          = "ecs-high-memory"
  alarm_description   = "Memoire ECS superieure a 80%"
  comparison_operator = "GreaterThanThreshold"

  evaluation_periods  = 2
  datapoints_to_alarm = 2

  metric_name = "MemoryUtilization"
  namespace   = "AWS/ECS"

  period    = 60
  statistic = "Average"
  threshold = 80

  dimensions = {
    ClusterName = aws_ecs_cluster.cluster_ecs.name
    ServiceName = aws_ecs_service.app_service.name
  }

  treat_missing_data = "notBreaching"

  tags = {
    Name = "ecs-high-memory"
    ENV  = "DEV"
  }
}

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  alarm_name          = "alb-target-5xx-errors"
  alarm_description   = "Erreurs HTTP 5xx detectees sur les targets"
  comparison_operator = "GreaterThanThreshold"

  evaluation_periods = 1

  metric_name = "HTTPCode_Target_5XX_Count"
  namespace   = "AWS/ApplicationELB"

  period    = 60
  statistic = "Sum"
  threshold = 5

  dimensions = {
    LoadBalancer = aws_lb.load_balancer.arn_suffix
    TargetGroup  = aws_lb_target_group.target_group.arn_suffix
  }

  treat_missing_data = "notBreaching"

  tags = {
    Name = "alb-5xx-alarm"
    ENV  = "DEV"
  }
}

resource "aws_cloudwatch_metric_alarm" "alb_unhealthy_targets" {
  alarm_name          = "alb-unhealthy-targets"
  alarm_description   = "Une ou plusieurs tasks ECS sont unhealthy"
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods = 2

  metric_name = "UnHealthyHostCount"
  namespace   = "AWS/ApplicationELB"

  period    = 60
  statistic = "Maximum"
  threshold = 1

  dimensions = {
    LoadBalancer = aws_lb.load_balancer.arn_suffix
    TargetGroup  = aws_lb_target_group.target_group.arn_suffix
  }

  treat_missing_data = "notBreaching"

  tags = {
    Name = "alb-unhealthy-targets"
    ENV  = "DEV"
  }
}