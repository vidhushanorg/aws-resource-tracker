#!/bin/bash
###############################################
# Author : Vidhushan
# Date   : 26.08.2026
# Project: AWS Resource Tracker
# Version: V1
###############################################

OUTPUT_FILE="resourceTracker"

echo "========================================" > "$OUTPUT_FILE"
echo "        AWS RESOURCE TRACKER" >> "$OUTPUT_FILE"
echo "Date: $(date)" >> "$OUTPUT_FILE"
echo "========================================" >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "===== EC2 INSTANCES =====" >> "$OUTPUT_FILE"

aws ec2 describe-instances \
    --filters Name=tag-key,Values=Name \
    --query 'Reservations[*].Instances[*].{Instance:InstanceId,AZ:Placement.AvailabilityZone,Name:Tags[?Key==`Name`]|[0].Value}' \
    --output table >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "===== S3 BUCKETS =====" >> "$OUTPUT_FILE"

aws s3 ls >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "===== IAM USERS =====" >> "$OUTPUT_FILE"

aws iam list-users \
    --query 'Users[*].UserName' \
    --output table >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "===== LAMBDA FUNCTIONS =====" >> "$OUTPUT_FILE"

aws lambda list-functions \
    --query 'Functions[*].FunctionName' \
    --output table >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"
echo "===== TRACKING COMPLETED =====" >> "$OUTPUT_FILE"

echo "AWS resource information saved to $OUTPUT_FILE"
