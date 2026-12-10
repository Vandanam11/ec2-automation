
#!/bin/bash

REGION="ap-south-1"
INSTANCE_ID="i-0d58734f88dafbcf2"

echo "Checking EC2 instance state..."

STATE=$(aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --region "$REGION" \
    --query "Reservations[0].Instances[0].State.Name" \
    --output text)

echo "Current EC2 State: $STATE"

if [ "$STATE" == "running" ]; then

    echo "EC2 is running. Stopping instance..."

    aws ec2 stop-instances \
        --instance-ids "$INSTANCE_ID" \
        --region "$REGION"

elif [ "$STATE" == "stopped" ]; then

    echo "EC2 is stopped. Starting instance..."

    aws ec2 start-instances \
        --instance-ids "$INSTANCE_ID" \
        --region "$REGION"

else

    echo "Instance is in $STATE state."
    echo "No action performed."

fi
