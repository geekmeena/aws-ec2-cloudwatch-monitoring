
# AWS EC2 Monitoring with CloudWatch

A hands-on Infrastructure as Code (IaC) project using Terraform to configure EC2 CPU monitoring, CloudWatch alarms and SNS notifications.

## Architecture

```mermaid
flowchart LR
    A[Amazon EC2] -->|CPU Utilisation| B[CloudWatch Metrics]
    B --> C[CloudWatch Alarm]
    C -->|Threshold breached| D[Amazon SNS]
    D --> E[Email Notification]
```

## How It Works

1. Amazon EC2 provides CPU utilisation metrics to CloudWatch.
2. A CloudWatch alarm evaluates CPU utilisation against a configured threshold.
3. When the alarm enters the ALARM state, it publishes a notification to an SNS topic.
4. SNS can deliver notifications to confirmed email subscribers.

## Technologies

- Terraform (HCL)
- Amazon EC2
- Amazon CloudWatch
- Amazon SNS
- GitHub Actions
- Git

## CI/CD

The repository includes a GitHub Actions workflow for Terraform infrastructure validation checks.

## Security

- No AWS credentials or secrets are stored in the repository.
- `.gitignore` excludes common local and sensitive files.

## Key Learnings

- Infrastructure provisioning using Terraform.
- EC2 resource monitoring with CloudWatch.
- Alarm-based notifications using SNS.
- Infrastructure validation using GitHub Actions.

## Future Improvements

- Implement dynamic AMI selection.
- Make alarm thresholds and notification endpoints configurable.
- Extend monitoring to additional metrics.

