AWS Resource Tracker

A Bash-based AWS automation project that uses the AWS CLI to retrieve information about AWS resources and store the results in a local resource tracking file.

Overview

The AWS Resource Tracker automates the collection of AWS resource information from a Linux/Ubuntu environment.

The script retrieves information about:

- Amazon EC2 instances
- Amazon S3 buckets
- AWS IAM users
- AWS Lambda functions

The collected information is written to a local `resourceTracker` file for reference.

Technologies Used

- AWS CLI
- Amazon EC2
- Amazon S3
- AWS IAM
- AWS Lambda
- Bash Shell Scripting
- Linux / Ubuntu
- Cron

How It Works


AWS Account
     |
     v
AWS CLI Configuration
     |
     v
Bash Script
     |
     +----> EC2 Instances
     |
     +----> S3 Buckets
     |
     +----> IAM Users
     |
     +----> Lambda Functions
     |
     v
resourceTracker File
     |
     v
Cron Job
     |
     v
Runs Automatically Every Day at 6:00 PM
