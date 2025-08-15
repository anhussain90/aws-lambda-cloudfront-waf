#!/bin/bash

# WAF Rate Limit Test Script
# This script sends requests to test the WAF rate limiting rule

CLOUDFRONT_URL="https://{replaceMe}.cloudfront.net"

echo "🚀 Starting WAF Rate Limit Test"
echo "Target: $CLOUDFRONT_URL"
echo "Sending 2100 requests (rate limit is 2000 per 5 minutes)"
echo "----------------------------------------"

for i in {1..2100}; do
    echo "Request $i"
    response=$(curl -s -o /dev/null -w "%{http_code}" $CLOUDFRONT_URL)
    
    if [ "$response" = "403" ]; then
        echo "🚫 Rate limit triggered at request $i (HTTP 403)"
        break
    fi
    
    sleep 0.1
done

echo "----------------------------------------"
echo "✅ Test completed. Check CloudWatch metrics for WAF activity."