\# AWS VPC Peering Project – Secure Cross-VPC Communication



!\[AWS](https://img.shields.io/badge/Cloud-AWS-orange?logo=amazonaws)

!\[Networking](https://img.shields.io/badge/Networking-VPC%20Peering-blue)

!\[EC2](https://img.shields.io/badge/Compute-EC2-green)

!\[OS](https://img.shields.io/badge/OS-Amazon%20Linux%202023-orange)



\## 1. Project Overview



This project demonstrates the configuration of secure network communication between two Amazon Virtual Private Clouds (VPCs) using AWS VPC Peering.



The infrastructure consists of two independent VPC networks connected through a VPC Peering connection. It includes custom route tables, public and private subnets, EC2 instances, security groups, and a Bastion Host for administrative access.



The project provides practical exposure to AWS cloud infrastructure, networking fundamentals, and private network architecture.



\## 2. Project Objectives



\- Create and configure two independent AWS VPC networks.

\- Configure public and private subnets.

\- Establish connectivity using AWS VPC Peering.

\- Configure custom route tables.

\- Deploy EC2 instances in different VPCs.

\- Configure security groups for controlled network access.

\- Understand Bastion Host architecture.

\- Explore private communication between VPC networks.



\## 3. Technologies Used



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



\## 4. Network Architecture



The project uses two VPC networks with separate CIDR ranges to avoid IP address conflicts.



\### VPC A



| Configuration | Value |

|---|---|

| VPC Name | ewb-vpc-a |

| CIDR Block | 10.10.0.0/16 |

| Public Subnet | 10.10.1.0/24 |

| Private Subnet | 10.10.2.0/24 |

| Bastion Host | 10.10.1.10 |

| App-A Instance | 10.10.2.10 |



\### VPC B



| Configuration | Value |

|---|---|

| VPC Name | ewb-vpc-b |

| CIDR Block | 10.20.0.0/16 |

| Private Subnet | 10.20.1.0/24 |

| App-B Instance | 10.20.1.10 |



\### Network Diagram



```text

&#x20;                   Internet

&#x20;                      |

&#x20;               Internet Gateway

&#x20;                      |

&#x20;             VPC A - 10.10.0.0/16

&#x20;                      |

&#x20;                Public Subnet

&#x20;                 10.10.1.0/24

&#x20;                      |

&#x20;                 Bastion Host

&#x20;                  10.10.1.10

&#x20;                      |

&#x20;                Private Subnet

&#x20;                 10.10.2.0/24

&#x20;                      |

&#x20;                  App-A EC2

&#x20;                  10.10.2.10

&#x20;                      |

&#x20;                VPC PEERING

&#x20;                      |

&#x20;             VPC B - 10.20.0.0/16

&#x20;                      |

&#x20;                Private Subnet

&#x20;                 10.20.1.0/24

&#x20;                      |

&#x20;                  App-B EC2

&#x20;                  10.20.1.10

```



\## 5. AWS Infrastructure Screenshots



The following screenshots document the AWS infrastructure and configuration performed during the project.



\### 5.1 VPC Configuration



!\[VPC Configuration](Screenshots/VPC-Configuration.png)



\### 5.2 EC2 Instances



!\[EC2 Instances](Screenshots/EC2-Instances-Running.png)



\### 5.3 App-A Instance Details



!\[App-A Instance Details](Screenshots/App-A-Instance-Details.png)



\### 5.4 Route Table Configuration



\*\*VPC A – Private Route Table\*\*



!\[VPC A Private Route Table](Screenshots/Routes-Table-A-Private.png)



\*\*VPC A – Public Route Table\*\*



!\[VPC A Public Route Table](Screenshots/Routes-Tables-A-Public.png)



\*\*VPC B – Private Route Table\*\*



!\[VPC B Private Route Table](Screenshots/Route-Table-B-Private.png)



\### 5.5 Security Group Configuration



!\[Security Group](Screenshots/Security%20group.png)



\### 5.6 Additional AWS Configuration



!\[Additional AWS Configuration 1](Screenshots/Screenshot%202026-11-29%20212454.png)



!\[Additional AWS Configuration 2](Screenshots/Screenshot%202026-11-29%20212804.png)



\## 6. Implementation Steps



\### Step 1: Create VPC Networks



\- Created VPC A with CIDR `10.10.0.0/16`.

\- Created VPC B with CIDR `10.20.0.0/16`.

\- Configured the VPC networking settings.



\### Step 2: Configure Subnets



Created the following subnets:



\- VPC A Public Subnet: `10.10.1.0/24`

\- VPC A Private Subnet: `10.10.2.0/24`

\- VPC B Private Subnet: `10.20.1.0/24`



\### Step 3: Configure Internet Gateway



\- Created an Internet Gateway.

\- Attached it to VPC A.

\- Configured the public route table for internet access.



\### Step 4: Configure Route Tables



\- Created and configured custom route tables.

\- Associated route tables with their respective subnets.

\- Prepared routing configurations for communication through VPC Peering.



\### Step 5: Configure VPC Peering



\- Created a VPC Peering connection between VPC A and VPC B.

\- Configured the peering connection.

\- Prepared the required routing configuration for private communication.



\### Step 6: Deploy EC2 Instances



Deployed three EC2 instances using Amazon Linux 2023:



1\. Bastion Host – VPC A Public Subnet.

2\. App-A – VPC A Private Subnet.

3\. App-B – VPC B Private Subnet.



\### Step 7: Configure Security Groups



\- Configured inbound and outbound security group rules.

\- Restricted SSH access to trusted sources.

\- Configured rules for the required private network communication.



\### Step 8: Connectivity Validation



The following tests are planned as part of final validation:



\- SSH connectivity to the Bastion Host.

\- SSH access from the Bastion Host to App-A.

\- Private IP communication between App-A and App-B.

\- Cross-VPC connectivity verification.



\## 7. Repository Structure



```text

AWS-VPC-Peering-Project/

│

├── Screenshots/

│   ├── App-A-Instance-Details.png

│   ├── EC2-Instances-Running.png

│   ├── Route-Table-B-Private.png

│   ├── Routes-Table-A-Private.png

│   ├── Routes-Tables-A-Public.png

│   ├── Security group.png

│   ├── VPC-Configuration.png

│   ├── Screenshot 2026-11-29 212454.png

│   └── Screenshot 2026-11-29 212804.png

│

├── architecture/

│

├── scripts/

│

├── .gitattributes

├── .gitignore

├── project-details.md

└── README.md

```



\## 8. Project Implementation



The AWS infrastructure has been configured with two VPCs, custom subnets, EC2 instances, route tables, and security groups.



This project provided hands-on experience with AWS cloud networking, infrastructure configuration, subnet architecture, and VPC Peering concepts.



SSH connectivity and cross-VPC communication are part of the remaining validation work.



\## 9. Key Learning Outcomes



Through this project, I gained practical exposure to:



\- AWS cloud infrastructure fundamentals.

\- VPC creation and network configuration.

\- CIDR addressing and subnet design.

\- Public and private subnet architecture.

\- VPC Peering concepts.

\- Route table configuration.

\- EC2 instance deployment.

\- Security group management.

\- Bastion Host architecture.

\- Cloud networking fundamentals.



\## 10. Future Enhancements



\- Complete SSH connectivity verification.

\- Perform end-to-end cross-VPC communication testing.

\- Document successful connectivity test results.

\- Implement additional network monitoring.

\- Improve security configurations and access restrictions.



\## 11. Author



\*\*Mohamed Ashraf K.\*\*



MCA Graduate | Aspiring Cloud \& Software Engineer



\- GitHub: \[@ashrafizin](https://github.com/ashrafizin)

\- Project Repository: \[AWS-VPC-Peering-Project](https://github.com/ashrafizin/AWS-VPC-Peering-Project)



\---



\*Developed as a hands-on AWS cloud networking project to understand VPC architecture, EC2 deployment, VPC Peering, and secure private network communication.\*

