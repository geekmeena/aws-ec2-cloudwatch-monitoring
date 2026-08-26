# AWS EC2 Monitoring with CloudWatch

A small AWS monitoring project demonstrating how Amazon CloudWatch can monitor EC2 CPU utilisation and trigger notifications through Amazon SNS.

## Architecture

EC2 → CloudWatch Metrics → CloudWatch Alarm → SNS Notification

## How It Works

1. An EC2 instance publishes the `CPUUtilization` metric to Amazon CloudWatch.
2. A CloudWatch alarm monitors the metric against a configured threshold.
3. When the threshold is breached, the alarm sends a notification to an Amazon SNS topic.
4. SNS can deliver the notification through supported endpoints such as email.

## Technologies

- AWS EC2
- Amazon CloudWatch
- Amazon SNS
- GitHub Actions
- Git

## CI

The repository includes a GitHub Actions workflow for infrastructure validation checks.

## Security

- No AWS credentials or secrets are stored in this repository.
- `.gitignore` excludes common local and sensitive files.

## Future Improvements

- Make the EC2 AMI configurable or dynamically select a current Amazon Linux AMI.
- Add configurable alarm thresholds and notification endpoints.
- Add an architecture diagram.