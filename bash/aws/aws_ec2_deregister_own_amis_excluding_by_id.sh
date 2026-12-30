#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Image ids. to keep between quotes>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
IMAGES_ID="$@"
shift 

set +x

for IMAGE_ID in $(aws ec2 describe-images --owners self --output text --no-cli-pager --query "Images[].[ImageId]" $ARG_PROFILE); do
  IMAGE_ID_CLEAN=$(echo $IMAGE_ID | xargs)
  if [[ $IMAGES_ID != *"$IMAGE_ID_CLEAN"* ]]; then
    IMAGE_NAME=$(aws ec2 describe-images --owners self --output text --no-cli-pager --query "Images[].[Name]" --image-id $IMAGE_ID_CLEAN $ARG_PROFILE)
    read -p "Confirm to deregister "$IMAGE_ID_CLEAN" with name "$IMAGE_NAME"? (yes/*) " INPUT
    if [ "$INPUT" == "yes" ]; then
      set +x
      aws ec2  deregister-image $ARG_PROFILE --image-id "$IMAGE_ID_CLEAN"
      set +x
      echo "Image: "$IMAGE_ID_CLEAN" deregistered.."
    else
      echo "Image: "$IMAGE_ID_CLEAN" kept..."
    fi
  fi
done