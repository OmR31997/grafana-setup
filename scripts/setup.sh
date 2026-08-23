#!/bin/bash

set -e

echo "Loading environment..."

if [ ! -f .env ]; then
    echo ".env file not found!"
    exit 1
fi

set -a
source .env
set +a

echo "Region       : $AWS_REGION"
echo "Instance ID  : $EC2_INSTANCE_ID"

envsubst '${AWS_REGION} ${EC2_INSTANCE_ID}' \
  < cloudwatch-exporter/config.yml.template \
  > cloudwatch-exporter/config.yml

echo ""
echo "Generated CloudWatch Exporter configuration:"
cat cloudwatch-exporter/config.yml

echo ""
echo "Starting monitoring stack..."

docker compose up -d

echo ""
echo "Monitoring stack started."