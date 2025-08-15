# AWS Lambda + CloudFront + WAF Stack

A complete AWS CloudFormation template that deploys a serverless web application with Lambda Function URLs, CloudFront distribution, and WAF protection.

## 🚀 Features

- **Lambda Function** with Function URL for serverless compute
- **CloudFront Distribution** for global content delivery and caching
- **WAF Web ACL** with multiple security rules:
  - IP allowlist/blocklist
  - AWS Managed Bot Control
  - AWS Managed Common Rule Set
  - Rate limiting (2000 requests per 5 minutes per IP)
- **CloudWatch Logging** for WAF events
- **CORS Support** for cross-origin requests

## 📁 Files

- `lambda-cf-waf.yml` - CloudFormation template
- `test-rate-limit.sh` - Script to test WAF rate limiting
- `examples/` - Example configurations and use cases

## 🛠️ Quick Start

### Prerequisites

- AWS CLI configured with appropriate permissions
- CloudFormation deployment permissions
- WAF, CloudFront, and Lambda permissions

### Deploy the Stack

```bash
aws cloudformation create-stack \
  --stack-name my-lambda-waf-stack \
  --template-body file://lambda-cf-waf.yml \
  --capabilities CAPABILITY_NAMED_IAM \
  --region us-east-1
```

### Test Rate Limiting

1. Get your CloudFront domain from stack outputs
2. Update the URL in `test-rate-limit.sh`
3. Run the test:

```bash
chmod +x test-rate-limit.sh
./test-rate-limit.sh
```

## 🔧 Configuration

### IP Allowlist

Add your IP addresses to the `AllowlistIPSet` in the template:

```yaml
Addresses:
  - 192.0.2.1/32    # Your IP
  - 203.0.113.0/24  # Your network
```

### Rate Limiting

Adjust the rate limit in the WAF rule:

```yaml
Limit: 2000  # Requests per 5 minutes per IP
```

## 📊 Monitoring

- **CloudWatch Metrics**: WAF metrics are automatically created
- **WAF Logs**: Stored in CloudWatch Logs group `aws-waf-logs-{StackName}`
- **Lambda Logs**: Available in CloudWatch Logs

## 🏗️ Architecture

```
Internet → CloudFront → WAF → Lambda Function URL → Lambda Function
```

## 🔒 Security Features

1. **IP-based Access Control**: Allow/block specific IPs
2. **Bot Protection**: AWS Managed Bot Control rules
3. **Common Attacks**: Protection against OWASP Top 10
4. **Rate Limiting**: Prevents DDoS and abuse
5. **HTTPS Only**: CloudFront redirects HTTP to HTTPS

## 💰 Cost Optimization

- **Lambda**: Pay per request (first 1M requests free)
- **CloudFront**: Pay per request and data transfer
- **WAF**: $1/month + $0.60 per million requests
- **CloudWatch Logs**: Pay for log storage and ingestion

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with your AWS account
5. Submit a pull request

## 📝 License

MIT License - see LICENSE file for details

## ⚠️ Important Notes

- Deploy in `us-east-1` region (required for CloudFront WAF)
- Update IP addresses before deployment
- Monitor costs in AWS Billing Dashboard
- Test thoroughly before production use

## 🆘 Troubleshooting

### Common Issues

1. **Stack creation fails**: Check IAM permissions
2. **WAF not blocking**: Verify IP addresses format
3. **Rate limit not working**: Check CloudWatch metrics
4. **CORS errors**: Verify Lambda CORS headers

### Support

- Create an issue for bugs
- Discussions for questions
- Check AWS documentation for service limits