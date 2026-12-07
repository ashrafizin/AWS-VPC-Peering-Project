# AWS VPC Peering Architecture

## Network Overview

This project contains two Amazon VPCs connected through VPC Peering.

### VPC A – ewb-vpc-a
- CIDR: 10.10.0.0/16
- Public Subnet: 10.10.1.0/24
- Private Subnet: 10.10.2.0/24
- Bastion Host: 10.10.1.10
- App-A: 10.10.2.10
- Internet Gateway: ewb-igw-a

### VPC B – ewb-vpc-b
- CIDR: 10.20.0.0/16
- Private Subnet: 10.20.1.0/24
- App-B: 10.20.1.10

### VPC Peering Connection
- Name: ewb-a-b-peer
- Connection ID: pcx-0d88b7926ee98d11f
- Status: Active

## Communication Flow

1. Bastion Host provides SSH access to private EC2 instances.
2. App-A communicates with App-B through VPC Peering.
3. Private route tables contain routes to the remote VPC CIDR.
4. Security Groups control permitted network traffic.

## Expected Result

Private communication between App-A and App-B should work after connectivity testing and verification.
