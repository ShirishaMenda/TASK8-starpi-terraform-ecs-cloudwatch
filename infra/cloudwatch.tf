resource "aws_cloudwatch_log_group" "ecs_logs" {
  name              = "/ecs/strapi"
  retention_in_days = 7

  tags = {
    Name = "strapi-log-group"
  }
}


resource "aws_cloudwatch_dashboard" "ecs_dashboard" {
  dashboard_name = "Strapi-ECS-Dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type  = "metric",
        width = 12,
        height = 6,
        properties = {
          metrics = [
            ["AWS/ECS", "CPUUtilization", "ServiceName", "strapi-service", "ClusterName", "strapi-cluster"]
          ],
          period = 300,
          stat   = "Average",
          region = "us-east-1",
          title  = "CPU Utilization"
        }
      },
      {
        type  = "metric",
        width = 12,
        height = 6,
        properties = {
          metrics = [
            ["AWS/ECS", "MemoryUtilization", "ServiceName", "strapi-service", "ClusterName", "strapi-cluster"]
          ],
          period = 300,
          stat   = "Average",
          region = "us-east-1",
          title  = "Memory Utilization"
        }
      },
      {
        type  = "metric",
        width = 12,
        height = 6,
        properties = {
          metrics = [
            ["ECS/ContainerInsights", "RunningTaskCount", "ClusterName", "strapi-cluster", "ServiceName", "strapi-service"]
          ],
          period = 300,
          stat   = "Average",
          region = "us-east-1",
          title  = "Task Count"
        }
      },
      {
        type  = "metric",
        width = 12,
        height = 6,
        properties = {
          metrics = [
            ["ECS/ContainerInsights", "NetworkRxBytes", "ClusterName", "strapi-cluster", "ServiceName", "strapi-service"],
            ["ECS/ContainerInsights", "NetworkTxBytes", "ClusterName", "strapi-cluster", "ServiceName", "strapi-service"]
          ],
          period = 300,
          stat   = "Average",
          region = "us-east-1",
          title  = "Network In/Out"
        }
      }
    ]
  })
}