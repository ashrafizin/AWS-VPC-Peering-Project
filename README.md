# AWS VPC Peering Project â€“ Secure Cross-VPC Communication



## 1. Project Overview



This project demonstrates the configuration of secure network communication between two Amazon Virtual Private Clouds (VPCs) using AWS VPC Peering.



The infrastructure consists of two independent VPC networks connected through a VPC Peering connection. It includes custom route tables, public and private subnets, EC2 instances, security groups, and a Bastion Host for administrative access.



The project provides practical exposure to AWS cloud infrastructure, networking fundamentals, and private network architecture.



## 2. Project Objectives



- Create and configure two independent AWS VPC networks.

- Configure public and private subnets.

- Establish connectivity using AWS VPC Peering.

- Configure custom route tables.

- Deploy EC2 instances in different VPCs.

- Configure security groups for controlled network access.

- Understand Bastion Host architecture.

- Explore private communication between VPC networks.



## 3. Technologies Used



| Technology | Purpose |

|---|---|

| Amazon Web Services (AWS) | Cloud infrastructure |

| Amazon VPC | Virtual private networking |

| Amazon EC2 | Virtual machine instances |

| VPC Peering | Communication between VPCs |

| Route Tables | Network traffic routing |

| Security Groups | Instance-level firewall |

| Amazon Linux 2023 | Operating system |

| SSH | Secure remote access |



## 4. Network Architecture



The project uses two VPC networks with separate CIDR ranges to avoid IP address conflicts.



### 4.1 VPC A Configuration



| Configuration | Value |

|---|---|

| VPC Name | ewb-vpc-a |

| CIDR Block | 10.10.0.0/16 |

| Public Subnet | 10.10.1.0/24 |

| Private Subnet | 10.10.2.0/24 |

| Bastion Host | 10.10.1.10 |

| App-A Instance | 10.10.2.10 |



### 4.2 VPC B Configuration



| Configuration | Value |

|---|---|

| VPC Name | ewb-vpc-b |

| CIDR Block | 10.20.0.0/16 |

| Private Subnet | 10.20.1.0/24 |

| App-B Instance | 10.20.1.10 |



### 4.3 Network Architecture Diagram



```text

&#x20;                      Internet

&#x20;                         |

&#x20;                  Internet Gateway

&#x20;                         |

&#x20;               VPC A - 10.10.0.0/16

&#x20;                         |

&#x20;                  Public Subnet

&#x20;                   10.10.1.0/24

&#x20;                         |

&#x20;                   Bastion Host

&#x20;                    10.10.1.10

&#x20;                         |

&#x20;                  Private Subnet

&#x20;                   10.10.2.0/24

&#x20;                         |

&#x20;                    App-A EC2

&#x20;                    10.10.2.10

&#x20;                         |

&#x20;                   VPC PEERING

&#x20;                         |

&#x20;               VPC B - 10.20.0.0/16

&#x20;                         |

&#x20;                  Private Subnet

&#x20;                   10.20.1.0/24

&#x20;                         |

&#x20;                    App-B EC2

&#x20;                    10.20.1.10

```



## 5. AWS Infrastructure Screenshots



The following screenshots document the AWS infrastructure and configuration performed during the project.



### 5.1 VPC Configuration



![VPC Configuration](Screenshots/VPC-Configuration.png)



### 5.2 EC2 Instances



![EC2 Instances](Screenshots/EC2-Instances-Running.png)



### 5.3 App-A Instance Details



![App-A Instance Details](Screenshots/App-A-Instance-Details.png)



### 5.4 Route Table Configuration



**VPC A â€“ Private Route Table**



![VPC A Private Route Table](Screenshots/Routes-Table-A-Private.png)



**VPC A â€“ Public Route Table**



![VPC A Public Route Table](Screenshots/Routes-Tables-A-Public.png)



**VPC B â€“ Private Route Table**



![VPC B Private Route Table](Screenshots/Route-Table-B-Private.png)



### 5.5 Security Group Configuration



![Security Group](<Screenshots/Security%20group.png>)



### 5.6 Additional AWS Configuration



![Additional AWS Configuration 1](<Screenshots/Screenshot%202026-11-29%20212454.png>)



![Additional AWS Configuration 2](<Screenshots/Screenshot%202026-11-29%20212804.png>)



## 6. Implementation Steps



The project infrastructure was organized around the following implementation stages:



1. **Create VPC A:** Configure the first VPC using CIDR block `10.10.0.0/16`.

2. **Create VPC B:** Configure the second VPC using CIDR block `10.20.0.0/16`.

3. **Configure Subnets:** Create public and private subnets according to the network design.

4. **Configure Internet Gateway:** Attach an Internet Gateway to VPC A for public network access.

5. **Configure Route Tables:** Associate the appropriate route tables with the public and private subnets.

6. **Deploy EC2 Instances:** Launch the Bastion Host, App-A, and App-B instances.

7. **Configure Security Groups:** Define network access rules for the EC2 instances.

8. **Configure VPC Peering:** Establish a peering connection between the two VPCs.

9. **Configure Peering Routes:** Add the required routes to the relevant route tables.

10. **Test Connectivity:** Verify SSH access and private communication between the instances.



## 7. Project Folder Structure



```text

AWS-VPC-Peering-Project/

â”‚

â”œâ”€â”€ Screenshots/

â”‚   â”œâ”€â”€ VPC-Configuration.png

â”‚   â”œâ”€â”€ EC2-Instances-Running.png

â”‚   â”œâ”€â”€ App-A-Instance-Details.png

â”‚   â”œâ”€â”€ Routes-Table-A-Private.png

â”‚   â”œâ”€â”€ Routes-Tables-A-Public.png

â”‚   â”œâ”€â”€ Route-Table-B-Private.png

â”‚   â”œâ”€â”€ Security group.png

â”‚   â”œâ”€â”€ Screenshot 2026-11-29 212454.png

â”‚   â””â”€â”€ Screenshot 2026-11-29 212804.png

â”‚

â”œâ”€â”€ architecture/

â”‚

â”œâ”€â”€ scripts/

â”‚

â”œâ”€â”€ project-details.md

â”œâ”€â”€ README.md

â”œâ”€â”€ .gitignore

â””â”€â”€ .gitattributes

```



## 8. Project Status



**Infrastructure Configuration:** Completed as documented in the project screenshots.



**Connectivity Validation:** Pending final verification.



The project includes the planned VPC architecture, subnet configuration, EC2 instances, route tables, and security group configuration. SSH access through the Bastion Host and end-to-end private communication between App-A and App-B still require successful testing and evidence.



No successful connectivity test is claimed until it has been verified.



## 9. Learning Outcomes



Through this project, I gained practical exposure to:



- AWS cloud infrastructure and VPC networking.

- Creating and configuring public and private subnets.

- Understanding CIDR blocks and IP addressing.

- Configuring route tables and network traffic routing.

- Deploying and managing EC2 instances.

- Understanding VPC Peering architecture.

- Configuring security groups and access permissions.

- Understanding Bastion Host-based administration.



## 10. Future Enhancements



- Complete and document SSH connectivity testing.

- Verify private communication between App-A and App-B.

- Add connectivity test screenshots.

- Implement monitoring using Amazon CloudWatch.

- Explore automated infrastructure deployment using Terraform.

- Improve network security with more restrictive access rules.



## 11. Repository



GitHub Repository:



[https://github.com/ashrafizin/AWS-VPC-Peering-Project](https://github.com/ashrafizin/AWS-VPC-Peering-Project)



## 12. Author



**Mohamed Ashraf K.**



MCA Graduate | Aspiring Cloud and Software Professional



GitHub: [ashrafizin](https://github.com/ashrafizin)


