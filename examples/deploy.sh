#!/bin/bash

# Deployment script for AWS Lambda CloudFront WAF Stack

STACK_NAME="lambda-cf-waf-demo"
REGION="us-east-1"  # Required for CloudFront WAF

echo "🚀 Deploying AWS Lambda + CloudFront + WAF Stack"
echo "Stack Name: $STACK_NAME"
echo "Region: $REGION"
echo "----------------------------------------"

# Deploy the stack
aws cloudformation create-stack \
  --stack-name $STACK_NAME \
  --template-body file://lambda-cf-waf.yml \
  --capabilities CAPABILITY_NAMED_IAM \
  --region $REGION

if [ $? -eq 0 ]; then
    echo "✅ Stack deployment initiated successfully"
    echo "⏳ Waiting for stack to complete..."
    
    aws cloudformation wait stack-create-complete \
      --stack-name $STACK_NAME \
      --region $REGION
    
    if [ $? -eq 0 ]; then
        echo "🎉 Stack deployed successfully!"
        echo "📊 Getting stack outputs..."
        
        aws cloudformation describe-stacks \
          --stack-name $STACK_NAME \
          --region $REGION \
          --query 'Stacks[0].Outputs'
    else
        echo "❌ Stack deployment failed"
        exit 1
    fi
else
    echo "❌ Failed to initiate stack deployment"
    exit 1
fi