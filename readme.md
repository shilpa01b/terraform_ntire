# AWS Multi-Tier Network Infrastructure

This repository contains a Terraform configuration to provision a fundamental multi-tier network architecture on Amazon Web Services (AWS).

The infrastructure is designed to support common web application deployment models, separating resources into public (web/load balancer) and private (application/database) subnets, and securing them with dedicated security groups.

## Architecture Overview

The configuration provisions the following core components in your AWS account:

* **VPC (Virtual Private Cloud):** The main network container (`10.0.0.0/16` by default).
* **Subnets:**
    * **Public Subnets:** Designed for resources that need direct internet access (e.g., Load Balancers, Bastion Hosts).
    * **Private Subnets:** Designed for application and database resources, which route out through a NAT Gateway (not explicitly in the provided snippets, but implied by the multi-tier structure) or have no public access.
* **Internet Gateway (IGW):** Allows communication between the VPC and the public internet.
* **Route Tables:** Configured to manage traffic flow, ensuring public subnets can reach the IGW and private subnets are isolated.
* **Security Groups:** Dedicated security groups to control inbound/outbound traffic for different tiers:
    * `web`: Typically open to ports like 80/443 (HTTP/S) and 22 (SSH).
    * `app`: Restricted, often only allowing traffic from the `web` security group.
    * `db`: Highly restricted, often only allowing traffic from the `app` security group.

## 🗂️ File Structure

The project is structured with standard Terraform files to logically separate configuration elements.

| File Name | Purpose |

| `main.tf` | 
**Core Resources.** Defines the main resources: VPC, Subnets, Internet Gateway, Route Tables, and Route Table Associations. |

| `provider.tf` | 
**AWS Provider Configuration.** Specifies the required Terraform providers and their versions (e.g., `hashicorp/aws` version `5.85.0`). |

| `variable.tf` | 
**Input Variables Definition.** Declares all input variables, their types, and descriptions (e.g., `aws_vpc`, `public_subnet_info`, security group rules). |

| `default.tfvars` | **Variable Values.** Provides the default configuration values for the variables, including CIDR blocks, availability zones, and security group ingress/egress rules for the web, app, and db tiers. |

| `local.tf` | **Local Values.** Defines reusable local variables, such as booleans to check for the existence of subnets and the `anywhere` CIDR block (`0.0.0.0/0`). |

| `securitygroup.tf` | **Security Group Configuration.** Defines the `aws_security_group` resources and their associated ingress/egress rules for the `web`, `app`, and `db` tiers. |

| `*.tfstate` / `.terraform.lock.hcl` | **Terraform State/Lock Files.** Managed by Terraform. **DO NOT** edit these files manually. They should be excluded from version control in production environments (`.gitignore`). |

## Getting Started

### Prerequisites

You need the following tools installed and configured:

1.  **Terraform:** Version 1.0+ (The lock file suggests an earlier version was used, but modern versions should be compatible).
2.  **AWS CLI:** Configured with credentials that have permissions to create the necessary VPC and networking resources.

### Deployment Steps

1.  **Initialize the Directory:**
    Run this command to download the AWS provider and initialize the backend.
    ```bash
    terraform init
    ```

2.  **Review and Customize Variables (Optional):**
    The configuration uses the values defined in `default.tfvars`. If you need to change the VPC CIDR, subnet layouts, or security group rules, edit the `default.tfvars` file or create a custom one (e.g., `production.tfvars`).

3.  **Generate an Execution Plan:**
    Review the changes that Terraform will make before applying them.
    ```bash
    terraform plan -var-file="default.tfvars"
    ```
    *If you use a custom file, replace `default.tfvars` with your file name.*

4.  **Apply the Configuration:**
    Execute the plan to provision the infrastructure in your AWS account.
    ```bash
    terraform apply -var-file="default.tfvars"
    ```

## 🗑️ Cleanup

To destroy all the resources created by this Terraform configuration, run the following command. 

```bash
terraform destroy -var-file="default.tfvars"