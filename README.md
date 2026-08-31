# End-to-End Azure Kubernetes Infrastructure

## Overview

Provisioning and deployment of an Azure Kubernetes Service (AKS) cluster using Terraform and reusable custom modules.

## Technologies

* Microsoft Azure
* Azure Kubernetes Service (AKS)
* Terraform
* Terraform Custom Modules
* Azure Virtual Network
* Network Security Groups
* Azure Key Vault
* Azure RBAC
* Azure Service Principal
* Virtual Machine Scale Sets
* Availability Zones
* Cluster Autoscaling
* Azure Load Balancer
* Azure CLI

## Key Features

* Provisioned AKS infrastructure using Terraform Infrastructure as Code.
* Implemented reusable Terraform modules for AKS, Key Vault, and Service Principal resources.
* Configured Azure Service Principal authentication for AKS cluster integration.
* Configured AKS node pools across multiple Availability Zones for improved availability.
* Enabled cluster autoscaling with configurable minimum and maximum node counts.
* Integrated Azure Key Vault for secure secret management.
* Implemented Azure RBAC for Key Vault access control.
* Enabled AKS OIDC issuer configuration.
* Configured Azure networking using Virtual Network and Network Security Groups.
* Configured remote Terraform state using Azure Storage.

## Terraform Structure

The project follows a modular Terraform architecture with separate modules for core infrastructure components.

```text
modules/
├── aks/
├── kv/
└── serviceprincipal/
```

## Deployment

Authenticate with Azure:

```bash
az login
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the infrastructure plan:

```bash
terraform plan
```

Deploy the infrastructure:

```bash
terraform apply
```

Destroy the infrastructure when no longer required:

```bash
terraform destroy
```

## Security

Sensitive files and credentials are excluded from version control, including:

* Terraform state files
* Terraform variable files
* Kubernetes kubeconfig
* Environment files
* Private keys and certificates
* Secret files

Azure Key Vault and Azure RBAC are used for secure secret management and access control.

## Future Enhancements

* Docker containerization
* Azure Container Registry
* Azure DevOps CI/CD
* Helm-based deployments
* Argo CD / GitOps
* Azure Monitor and Log Analytics
* Multi-environment deployments
* AKS Workload Identity
* Automated security and infrastructure validation
