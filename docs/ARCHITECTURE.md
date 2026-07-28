# PubSub Blueprints Architecture

The **PubSub Blueprints** repository provides production-ready OpenTofu and Terraform HCL IaC templates for deploying multi-cloud event-driven messaging infrastructure across AWS and Azure.

![PubSub Blueprints Architecture](images/architecture_diagram.jpg)

## Component Sequence Diagram

```mermaid
flowchart TD
    Engineer[Platform Engineer / CI Pipeline] -->|1. Run tofu apply| OpenTofu[OpenTofu Engine v1.8.5]
    OpenTofu -->|2. Parse Blueprints| Evaluator[HCL Module Parser]
    Evaluator --> IsBlueprintValid{Is IaC Blueprint Valid?}
    IsBlueprintValid -- Syntax Error --> Error[Fail CI Pipeline & Return Validation Logs]
    IsBlueprintValid -- Valid HCL --> Deployer[Multi-Cloud Provider Engine]
    Deployer -->|3. Provision Topics & Queues| Cloud["Cloud Infrastructure (AWS SNS/SQS & Azure EventGrid)"]
```

## Core Infrastructure Blueprints

1. **AWS SNS/SQS Messaging Blueprint (`blueprints/aws-sns-sqs/`)**
   - Provisions encrypted AWS SNS Topic with fan-out subscription to SQS Dead Letter Queues.

2. **Azure EventGrid Blueprint (`blueprints/azure-eventgrid/`)**
   - Provisions Azure EventGrid Custom Topic within dedicated Resource Groups.

3. **OpenTofu CI Automation (`.github/workflows/tofu-ci.yml`)**
   - Runs `tofu fmt` and `tofu validate` across all HCL blueprints.
