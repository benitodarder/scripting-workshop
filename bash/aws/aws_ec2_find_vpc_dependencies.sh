#!/bin/bash

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <VPC id.>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
VPC=$1
shift

aws ec2 describe-internet-gateways --filters 'Name=attachment.vpc-id,Values='$VPC $ARG_PROFILE | grep InternetGatewayId
aws ec2 describe-subnets --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep SubnetId
aws ec2 describe-route-tables --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep RouteTableId
aws ec2 describe-network-acls --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep NetworkAclId
aws ec2 describe-vpc-peering-connections --filters 'Name=requester-vpc-info.vpc-id,Values='$VPC $ARG_PROFILE | grep VpcPeeringConnectionId
aws ec2 describe-vpc-endpoints --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep VpcEndpointId
aws ec2 describe-nat-gateways --filter 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep NatGatewayId
aws ec2 describe-security-groups --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep GroupId
aws ec2 describe-instances --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep InstanceId
aws ec2 describe-vpn-connections --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep VpnConnectionId
aws ec2 describe-vpn-gateways --filters 'Name=attachment.vpc-id,Values='$VPC $ARG_PROFILE | grep VpnGatewayId
aws ec2 describe-network-interfaces --filters 'Name=vpc-id,Values='$VPC $ARG_PROFILE | grep NetworkInterfaceId