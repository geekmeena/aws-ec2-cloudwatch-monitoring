resource "aws_sns_topic" "ec2_alerts" {
  name = "ec2-cpu-alerts"
}

resource "aws_instance" "monitoring_demo" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"

  tags = {
    Name = "cloudwatch-monitoring-demo"
  }
}

resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "ec2-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 70

  dimensions = {
    InstanceId = aws_instance.monitoring_demo.id
  }

  alarm_actions = [aws_sns_topic.ec2_alerts.arn]
}