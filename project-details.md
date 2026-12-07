# AWS VPC Peering – Project Details

## 1. Introduction
AWS VPC Peering is a networking connection that allows two Virtual Private Clouds (VPCs) to communicate privately using their private IP addresses.

## 2. Project Objective
The objective of this project is to establish private network communication between two AWS VPCs using VPC Peering.

## 3. AWS Region
Asia Pacific (Sydney) – ap-southeast-2

## 4. VPC Configuration

### VPC A
- Name: ewb-vpc-a
- CIDR: 10.10.0.0/16
- Public Subnet: 10.10.1.0/24
- Private Subnet: 10.10.2.0/24

### VPC B
- Name: ewb-vpc-b
- CIDR: 10.20.0.0/16
- Private Subnet: 10.20.1.0/24

## 5. EC2 Instances
- Bastion Host: 10.10.1.10
- App-A: 10.10.2.10
- App-B: 10.20.1.10

## 6. VPC Peering
- Peering Name: ewb-a-b-peer
- Status: Active

## 7. Security
Security Groups are configured to allow SSH access from the Bastion Host and ICMP traffic between the application instances.

## 8. Testing Status
- AWS infrastructure creation: Completed
- VPC Peering activation: Completed
- SSH connectivity: Pending verification
- Cross-VPC ping test: Pending verification
- Failure and recovery test: Pending verification

## 9. Conclusion
This project demonstrates the configuration of AWS VPC Peering to enable private communication between two isolated VPC networks.
