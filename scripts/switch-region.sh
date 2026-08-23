#!/bin/bash

set -e

read -p "Enter AWS Region: " REGION
read -p "Enter EC2 Instance ID: " INSTANCE_ID

sed -i "s/^AWS_REGION=.*/AWS_REGION=$REGION/" .env
sed -i "s/^EC2_INSTANCE_ID=.*/EC2_INSTANCE_ID=$INSTANCE_ID/" .env

echo ""
echo "Region changed to: $REGION"
echo "Instance changed to: $INSTANCE_ID"
echo ""

./scripts/setup.sh