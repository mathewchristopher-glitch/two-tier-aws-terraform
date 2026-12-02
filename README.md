# Two-Tier AWS Architecture Using Terraform

A hands-on Infrastructure as Code (IaC) project that provisions a two-tier web application infrastructure on Amazon Web Services (AWS) using Terraform.

The project demonstrates AWS networking, security, load balancing, auto scaling, private database deployment, and infrastructure management.

## Project Overview

This project deploys a two-tier architecture consisting of:

- **Web/Application Tier:** EC2 instances running Apache, deployed in private subnets.
- **Database Tier:** Amazon RDS MySQL deployed in private subnets.
- **Load Balancing:** Application Load Balancer (ALB) distributes incoming HTTP traffic.
- **Auto Scaling:** Auto Scaling Group manages application EC2 instances.
- **Networking:** Custom VPC with public and private subnets, Internet Gateway, and NAT Gateway.
- **Security:** Security Groups control communication between application and database tiers.


## Architecture

```mermaid
flowchart TB
    USERS((Internet Users))
    IGW[Internet Gateway]

    USERS -->|HTTP Port 80| IGW

    subgraph VPC["AWS VPC - 10.0.0.0/16"]

        subgraph PUBLIC["Public Subnets"]
            ALB["Application Load Balancer"]
            NAT["NAT Gateway"]
        end

        subgraph APP["Private Application Subnets"]
            ASG["EC2 Auto Scaling Group"]
            EC2["EC2 Instances - Apache"]
        end

        subgraph DB["Private Database Subnets"]
            RDS[("Amazon RDS - MySQL 8.0")]
        end

        ALB -->|HTTP Port 80| ASG
        ASG --> EC2
        EC2 -->|MySQL Port 3306| RDS
        EC2 -->|Outbound internet traffic| NAT
    end

    IGW --> ALB
    NAT --> IGW
```


## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Isolated networking environment |
| Public Subnets | Host internet-facing resources |
| Private Subnets | Host application and database resources |
| Internet Gateway | Internet connectivity for public resources |
| NAT Gateway | Outbound internet access for private resources |
| Application Load Balancer | Distributes incoming web traffic |
| Amazon EC2 | Hosts the Apache web application |
| Auto Scaling Group | Maintains application instances |
| Amazon RDS MySQL | Managed relational database |
| Security Groups | Controls network access |
| AWS Systems Manager | Secure instance management |

## Network Design

The VPC uses the CIDR range `10.0.0.0/16`.

| Subnet | CIDR Range | Purpose |
|---|---|---|
| Public Subnet 1 | 10.0.1.0/24 | Public infrastructure |
| Public Subnet 2 | 10.0.2.0/24 | Public infrastructure |
| Private App Subnet 1 | 10.0.11.0/24 | Application instances |
| Private App Subnet 2 | 10.0.12.0/24 | Application instances |
| Private DB Subnet 1 | 10.0.21.0/24 | Database |
| Private DB Subnet 2 | 10.0.22.0/24 | Database |

## Terraform Project Structure

```text
two-tier-aws-project/
│
├── modules/
│   ├── network/
│   │   └── main.tf
│   │
│   ├── security/
│   │   └── main.tf
│   │
│   ├── compute/
│   │   └── main.tf
│   │
│   └── database/
│       └── main.tf
│
├── main.tf
├── provider.tf
├── versions.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

**Note:** `terraform.tfvars` is a local configuration file and is intentionally excluded from this public repository.

## Prerequisites

Before deploying the infrastructure, install and configure:

1. An AWS account.
2. AWS CLI.
3. Terraform.
4. Git.
5. An AWS IAM Identity Center (SSO) profile with the required permissions.

## Deployment Instructions

### 1. Clone the repository

```bash
git clone https://github.com/mathewchristopher-glitch/two-tier-aws-terraform.git
```

### 2. Enter the project directory

```bash
cd two-tier-aws-terraform
```

### 3. Authenticate with AWS

```bash
aws sso login --profile twotier
```

Use the AWS profile configured in your Terraform provider.

### 4. Configure Terraform variables

Create a local `terraform.tfvars` file using the variable definitions in `variables.tf`.

Provide the required configuration values locally. Never commit passwords, credentials, or other secrets to GitHub.

### 5. Initialize Terraform

```bash
terraform init
```

### 6. Format Terraform files

```bash
terraform fmt -recursive
```

### 7. Validate the configuration

```bash
terraform validate
```

### 8. Review the deployment plan

```bash
terraform plan
```

### 9. Deploy the infrastructure

```bash
terraform apply
```

Review the proposed changes and type `yes` when ready to proceed.

## Testing and Verification

After deployment, verify the following:

- VPC and subnet creation.
- Internet Gateway and NAT Gateway connectivity.
- Application Load Balancer health checks.
- EC2 instances in the Auto Scaling Group.
- Apache web server availability.
- RDS database availability.
- Connectivity from the application tier to the database tier.

Test the application using the ALB DNS output:

```bash
curl -I http://YOUR-ALB-DNS-NAME
```

A successful HTTP response, such as `200 OK`, indicates that the web endpoint is responding.

## Infrastructure Cleanup

To remove the infrastructure when it is no longer required:

```bash
terraform destroy
```

Review the resources Terraform proposes to delete and type `yes` only when you are certain.

**Important:** AWS resources such as NAT Gateways, Load Balancers, EC2 instances, RDS databases, and Elastic IPs can incur charges while running.

## Security Considerations

- Terraform state files are excluded from Git.
- `.tfvars` files are excluded from Git.
- Database credentials must never be committed.
- Application and database resources are deployed in private subnets.
- Security Groups restrict network access.
- AWS Systems Manager can be used for secure instance access.

For production environments, consider encrypted remote Terraform state, state locking, secrets management, HTTPS, backups, monitoring, and additional security controls.

## Learning Outcomes

Through this project, I gained practical experience with:

- Infrastructure as Code using Terraform.
- AWS VPC and subnet architecture.
- Public and private networking.
- Application Load Balancing.
- EC2 Auto Scaling.
- Amazon RDS MySQL.
- AWS IAM Identity Center authentication.
- AWS Systems Manager.
- Terraform modules and resource management.
- Git and GitHub version control.

## Repository

GitHub: https://github.com/mathewchristopher-glitch/two-tier-aws-terraform

## Author

Mathew Christopher

---

*This project was developed as a hands-on AWS and Terraform infrastructure learning project.*


## Project Screenshots

### 1. Deployed Web Application
![Working Web Application](screenshots/application.png)

### 2. Application Load Balancer
![AWS Application Load Balancer](screenshots/loadbalancer.png)

### 3. EC2 Auto Scaling Group
![EC2 Auto Scaling Group](screenshots/auto-scaling.png)

### 4. Amazon RDS Database
![Amazon RDS MySQL Database](screenshots/rds-database.png)
