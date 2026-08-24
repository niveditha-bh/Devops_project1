#!/bin/bash

#author:niveditha bh
#this script reports the aws resources usage

set -x

#list aws s3 buckets
echo "list of s3 buckets"
aws s3 ls

#list of ec2 instances 
echo "list of ec2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

echo "list of IAM users"
aws iam list-users
