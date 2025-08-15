#!/bin/bash

# Script to update WAF IP allowlist

STACK_NAME="lambda-cf-waf-demo"
REGION="us-east-1"
NEW_IP="203.0.113.45/32"  # Replace with your IP

echo "🔧 Updating WAF IP Allowlist"
echo "Stack: $STACK_NAME"
echo "New IP: $NEW_IP"
echo "----------------------------------------"

# Get current IP set ID
IP_SET_ID=$(aws wafv2 list-ip-sets \
  --scope CLOUDFRONT \
  --region $REGION \
  --query "IPSets[?Name=='${STACK_NAME}-allowlist'].Id" \
  --output text)

if [ -z "$IP_SET_ID" ]; then
    echo "❌ IP Set not found"
    exit 1
fi

echo "📍 Found IP Set ID: $IP_SET_ID"

# Get current lock token
LOCK_TOKEN=$(aws wafv2 get-ip-set \
  --scope CLOUDFRONT \
  --id $IP_SET_ID \
  --region $REGION \
  --query 'LockToken' \
  --output text)

# Update IP set
aws wafv2 update-ip-set \
  --scope CLOUDFRONT \
  --id $IP_SET_ID \
  --addresses $NEW_IP \
  --lock-token $LOCK_TOKEN \
  --region $REGION

if [ $? -eq 0 ]; then
    echo "✅ IP allowlist updated successfully"
else
    echo "❌ Failed to update IP allowlist"
    exit 1
fi