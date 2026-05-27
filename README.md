# Deploy Application with Logging Configuration

## Overview
Simple web application with structured JSON logging configured
to send logs to AWS CloudWatch Logs.

## Application
Flask web application with 3 endpoints:
- `/` → main page
- `/health` → health check
- `/order` → create order

## Steps to Deploy

### 1. Launch EC2 instance
- Ubuntu 22.04
- t2.micro
- Attach IAM role with CloudWatch Logs permissions

### 2. Connect to EC2
```bash
ssh -i your-key.pem ubuntu@your-ec2-ip
```

### 3. Install dependencies
```bash
pip install -r requirements.txt
```

### 4. Install CloudWatch Agent
```bash
wget https://s3.amazonaws.com/amazoncloudwatch-agent/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
sudo dpkg -i amazon-cloudwatch-agent.deb
```

### 5. Start application
```bash
python3 app/server.py
```

### 6. Verify logs in CloudWatch
```bash
aws logs describe-log-groups
aws logs tail /aws/application/api --follow
```

## How to Verify Logs are Working
1. Open CloudWatch → Log Groups → /aws/application/api
2. Click on log stream
3. You should see JSON logs appearing in real time

## Reflection Questions

**1. Why use structured logging instead of plain text?**
JSON logs are easier to search and filter. You can query
specific fields like amount > 50 or filter by user_id.

**2. What sensitive data should never be logged?**
Passwords, credit cards, DNI, API keys, and tokens.
Logging sensitive data is a security risk and may violate GDPR.

**3. How does correlation ID help debugging?**
It links all logs from the same request together.
You can trace exactly what happened with one specific request
across multiple services.

**4. What retention period should you use?**
30 days for normal application logs.
Longer for security or compliance requirements.
Shorter for debug logs to reduce costs.

**5. How can you reduce CloudWatch Logs costs?**
- Use log levels (don't send DEBUG logs to CloudWatch)
- Set short retention periods for non-critical logs
- Filter logs before sending (only send errors and important events)

## Repository Structure
```
ce-lab-app-logging-config/
├── README.md
├── app/
│   ├── server.py
│   ├── requirements.txt
│   └── config.py
├── config/
│   ├── cloudwatch-agent-config.json
│   ├── log-group-config.txt
│   └── retention-policy.txt
├── examples/
│   ├── sample-logs.json
│   └── queries.txt
└── screenshots/
```