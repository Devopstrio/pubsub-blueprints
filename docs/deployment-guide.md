# Developer & Deployment Guide: PubSub Blueprints

This guide outlines OpenTofu installation, blueprint validation, and deployment commands.

## 1. Prerequisites

- OpenTofu `>= 1.6.0` or Terraform `>= 1.6.0`
- AWS CLI / Azure CLI authenticated

## 2. Deploy AWS SNS/SQS Messaging Blueprint

```bash
cd blueprints/aws-sns-sqs
tofu init
tofu plan
tofu apply -auto-approve
```

## 3. Deploy Azure EventGrid Blueprint

```bash
cd blueprints/azure-eventgrid
tofu init
tofu plan
tofu apply -auto-approve
```

## 4. Run OpenTofu Code Format & Validation

```bash
tofu fmt -recursive
```
