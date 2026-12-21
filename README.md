Terraform AWS Infrastructure Project
Project Overview
This project provisions AWS infrastructure using Terraform. It demonstrates Infrastructure as Code (IaC), reusable Terraform modules, remote state management, and automated AWS resource provisioning.
Architecture
The infrastructure consists of:
Custom AWS VPC
Public and private subnets
Internet Gateway
Public and private route tables
Security Group
Amazon Linux EC2 instance
Amazon S3 remote Terraform state backend
Native S3 state locking
Architecture Flow
                  Internet
                     |
              Internet Gateway
                     |
                Public Route
                     |
              Public Subnet
                     |
                EC2 Instance
                     |
              Security Group
 
                  Custom VPC
                 /          \
          Public Subnet   Private Subnet
 
        Terraform State
               |
          Amazon S3
      (Remote State + Locking)
Project Structure
terraform-aws-project/
│
├── modules/
│   ├── ec2/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   ├── security/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── vpc/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── main.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── .gitignore
└── .terraform.lock.hcl
Technologies Used
AWS
Terraform
Amazon EC2
Amazon VPC
Amazon S3
Linux
Git
GitHub
Terraform Concepts Implemented
Infrastructure as Code
Terraform modules
Input variables and outputs
for_each for resource creation
Data sources
AWS provider configuration
S3 remote backend
State locking using S3 lock files
Terraform state migration
Prerequisites
AWS account
AWS CLI configured with appropriate permissions
Terraform installed
Git installed
SSH key pair for EC2 access
Deployment Steps
1. Clone the repository
git clone git@github.com:madhiuksha-s-xor/terraform-aws-project.git
cd terraform-aws-project
2. Configure variables
Create a terraform.tfvars file:
ssh_cidr = "YOUR_PUBLIC_IP/32"
3. Initialize Terraform
terraform init
4. Validate configuration
terraform validate
5. Review infrastructure changes
terraform plan
6. Deploy infrastructure
terraform apply
7. Destroy infrastructure
terraform destroy
Warning: Destroying the infrastructure will remove Terraform-managed AWS resources. Review the plan carefully before confirming.
Remote State Management
Terraform state is stored remotely in an Amazon S3 bucket.
Features:
S3 backend
Bucket versioning
Server-side encryption
Public access blocked
Native state locking using use_lockfile = true
The S3 bucket must be created before running terraform init.
Security Considerations
SSH access is restricted using a specific CIDR.
SSH private keys must never be committed to GitHub.
Terraform state files are excluded from Git.
Terraform variable files are excluded from Git.
S3 public access is blocked.
