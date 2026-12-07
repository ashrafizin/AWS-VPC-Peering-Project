# EWB – AWS VPC Peering Project

## Project Overview

This project demonstrates secure network communication between two Amazon Virtual Private Clouds (VPCs) using AWS VPC Peering.

## Technologies Used

- Amazon Web Services (AWS)
- Amazon VPC
- EC2 Instances
- VPC Peering
- Route Tables
- Security Groups
- Amazon Linux 2023

## Network Architecture

### VPC A

- VPC Name: ewb-vpc-a
- CIDR: 10.10.0.0/16
- Public Subnet: 10.10.1.0/24
- Private Subnet: 10.10.2.0/24

### VPC B

- VPC Name: ewb-vpc-b
- CIDR: 10.20.0.0/16
- Private Subnet: 10.20.1.0/24

## EC2 Instances

- Bastion Host: 10.10.1.10
- App-A: 10.10.2.10
- App-B: 10.20.1.10

## Project Status

AWS infrastructure has been created. SSH connectivity and cross-VPC communication tests are pending verification.
