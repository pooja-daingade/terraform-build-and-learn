# Day 01: Provision AWS EC2 Instance Using Terraform

## 1. Introduction

In this practical, I provisioned an AWS EC2 instance using Terraform.

Terraform is an Infrastructure as Code (IaC) tool that allows us to create and manage cloud infrastructure using configuration files.

Instead of manually creating an EC2 instance through the AWS Console, we can define the infrastructure in Terraform code.

## 2. Technologies Used

- AWS
- Terraform
- Visual Studio Code
- Git & GitHub

## 3. Project Architecture

Terraform Configuration → AWS Provider → EC2 Resource → AWS EC2 Instance

## 4. Project Structure

```text
Day-01/
│
├── main.tf
├── .terraform.lock.hcl
└── README.md
```

## 5. Complete Terraform Code

### main.tf

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my_ec2" {
  ami           = "YOUR_AMI_ID"
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform-EC2"
  }
}
```

**Note:** Replace `YOUR_AMI_ID` with the AMI ID used in your actual configuration.

## 6. Code Explanation

### A. Terraform Block

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
```

- `terraform`: Defines Terraform configuration.
- `required_providers`: Specifies which providers are required.
- `aws`: AWS provider name.
- `source`: Specifies the provider source from HashiCorp Registry.
- `version`: Specifies the AWS provider version constraint.

**Purpose:** This block tells Terraform which AWS provider it needs.

### B. Provider Block

```hcl
provider "aws" {
  region = "ap-south-1"
}
```

- `provider "aws"`: Configures the AWS provider.
- `region`: Specifies the AWS region where resources will be created.
- `ap-south-1`: AWS Mumbai region.

**Purpose:** This block tells Terraform where to create AWS resources.

### C. Resource Block

```hcl
resource "aws_instance" "my_ec2" {
  ami           = "YOUR_AMI_ID"
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform-EC2"
  }
}
```

- `resource`: Defines an infrastructure resource.
- `aws_instance`: Terraform resource type used to create an EC2 instance.
- `my_ec2`: Local name used to identify this resource in Terraform configuration.
- `ami`: Specifies the Amazon Machine Image used to launch the instance.
- `instance_type`: Defines the EC2 instance size.
- `t3.micro`: Instance type selected for this practical.
- `tags`: Adds metadata to the EC2 instance.
- `Name`: Tag key.
- `Terraform-EC2`: Tag value.

**Purpose:** This block defines the EC2 instance that Terraform will provision.

## 7. Terraform Workflow

### Step 1: Initialize Terraform

```bash
terraform init
```

Initializes the working directory and downloads the required AWS provider.

### Step 2: Validate Configuration

```bash
terraform validate
```

Checks whether the Terraform configuration is syntactically valid.

### Step 3: Review Execution Plan

```bash
terraform plan
```

Shows the changes Terraform plans to make before creating infrastructure.

### Step 4: Create Infrastructure

```bash
terraform apply
```

Applies the configuration and creates the EC2 instance in AWS.

### Step 5: Destroy Infrastructure

```bash
terraform destroy
```

Destroys the resources managed by this Terraform configuration.

## 8. How Does It Work?

1. Terraform reads the configuration from `main.tf`.
2. Terraform initializes the AWS provider.
3. The AWS provider communicates with AWS APIs using configured credentials.
4. Terraform compares the desired infrastructure with its state.
5. Terraform creates the EC2 instance based on the configuration.
6. The created instance can be verified in the AWS Management Console.

## 9. Final Result

Successfully provisioned an AWS EC2 instance using Terraform in the Mumbai region (`ap-south-1`).

## 10. Key Learnings

- Understanding Infrastructure as Code (IaC).
- Understanding Terraform configuration structure.
- Configuring AWS Provider.
- Understanding Terraform resources.
- Provisioning AWS EC2 using Terraform.
- Learning the basic Terraform workflow.

---

**Day 01 Completed | Terraform Hands-on Learning** 🚀