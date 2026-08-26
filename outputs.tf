output "instance_id" {
  description = "ID of the EC2 instance being monitored"
  value       = aws_instance.monitoring_demo.id
}

output "sns_topic_arn" {
  description = "ARN of the SNS topic used for CloudWatch alerts"
  value       = aws_sns_topic.ec2_alerts.arn
}

output "cloudwatch_alarm_name" {
  description = "Name of the CloudWatch CPU alarm"
  value       = aws_cloudwatch_metric_alarm.high_cpu.alarm_name
}