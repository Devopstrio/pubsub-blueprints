<div align="center">

<img src="https://raw.githubusercontent.com/Devopstrio/.github/main/assets/Browser_logo.png" height="90" alt="Devopstrio Logo" />

# pubsub-blueprints

### Enterprise OpenTofu & Terraform HCL Multi-Cloud Pub/Sub Messaging Blueprints

[![Build Status](https://img.shields.io/badge/Build-Passing-brightgreen?style=flat-square)](https://devopstrio.co.uk)
[![OpenTofu Version](https://img.shields.io/badge/OpenTofu-1.8.5-FF5733.svg?style=flat-square)](https://opentofu.org)
[![Multi-Cloud IaC](https://img.shields.io/badge/IaC-AWS_Azure-0052CC?style=flat-square)](https://devopstrio.co.uk)

</div>

---

## ⚡ Technical Overview & IaC Scope

The **PubSub Blueprints** repository provides production-ready OpenTofu and Terraform HCL IaC templates for deploying multi-cloud event-driven messaging infrastructure across AWS and Azure.

It includes hardened modular blueprints for AWS SNS/SQS fan-out architectures and Azure EventGrid custom topics.

![PubSub Blueprints Architecture](docs/images/architecture_diagram.jpg)

---

## 🔄 Infrastructure Provisioning Sequence Flow

```mermaid
flowchart TD
    Engineer[Platform Engineer / CI Pipeline] -->|1. Run tofu apply| OpenTofu[OpenTofu Engine v1.8.5]
    OpenTofu -->|2. Parse Blueprints| Evaluator[HCL Module Parser]
    Evaluator --> IsBlueprintValid{Is IaC Blueprint Valid?}
    IsBlueprintValid -- Syntax Error --> Error[Fail CI Pipeline & Return Validation Logs]
    IsBlueprintValid -- Valid HCL --> Deployer[Multi-Cloud Provider Engine]
    Deployer -->|3. Provision Topics & Queues| Cloud["Cloud Infrastructure (AWS SNS/SQS & Azure EventGrid)"]
```

---

## 📂 Repository Directory Layout

```
pubsub-blueprints/
├── .github/
│   └── workflows/
│       └── tofu-ci.yml          # OpenTofu 1.8.5 CI fmt & validate pipeline
├── docs/
│   ├── ARCHITECTURE.md          # Architectural specification document
│   ├── deployment-guide.md      # Deployment manual
│   └── images/
│       └── architecture_diagram.jpg # Visual blueprint diagram
├── blueprints/
│   ├── aws-sns-sqs/
│   │   ├── main.tf              # AWS SNS Topic & SQS Queue provisioning
│   │   ├── variables.tf         # AWS input variables
│   │   └── outputs.tf           # AWS SNS/SQS output ARNs
│   └── azure-eventgrid/
│       ├── main.tf              # Azure EventGrid Topic & RG provisioning
│       ├── variables.tf         # Azure input variables
│       └── outputs.tf           # Azure EventGrid endpoints
├── .gitignore                   # Git ignore file
└── README.md                    # Repository documentation
```

---

## 🚀 Quick Start Guide

### 1. Provision AWS SNS/SQS Messaging Blueprint

```bash
cd blueprints/aws-sns-sqs
tofu init
tofu plan
tofu apply -auto-approve
```

### 2. Provision Azure EventGrid Blueprint

```bash
cd blueprints/azure-eventgrid
tofu init
tofu plan
tofu apply -auto-approve
```

<div align="center">

<sub>&copy; 2026 Devopstrio &mdash; Engineering Uninterrupted Global Workforce Productivity.</sub>

</div>
