# vprofile Infrastructure

This repository contains Terraform configuration for deploying and managing the vprofile infrastructure.

## Overview

This Terraform project sets up the necessary cloud infrastructure for the vprofile application, including networking, compute, and container orchestration components.

## Project Structure

- `main.tf` - Main Terraform configuration with resource definitions
- `variables.tf` - Variable declarations for the infrastructure
- `outputs.tf` - Output values from the Terraform configuration
- `backend.tf` - Remote state backend configuration
- `argocd-ingress.yaml` - ArgoCD Ingress configuration for continuous deployment

## Prerequisites

- Terraform >= 1.0
- kubectl (for Kubernetes operations)
- Appropriate cloud provider credentials (AWS, Azure, GCP, etc.)
- ArgoCD installed and configured (for deployment operations)

## Setup Instructions

1. **Initialize Terraform:**
   ```bash
   terraform init
   ```

2. **Review the plan:**
   ```bash
   terraform plan
   ```

3. **Apply the configuration:**
   ```bash
   terraform apply
   ```

4. **Deploy ArgoCD Ingress:**
   ```bash
   kubectl apply -f argocd-ingress.yaml
   ```

## Variables

See `variables.tf` for all configurable parameters. You can override defaults by:
- Creating a `terraform.tfvars` file
- Using `-var` flags with terraform commands
- Setting environment variables with `TF_VAR_` prefix

## Outputs

See `outputs.tf` for important output values that are generated after applying the configuration, such as resource IDs and endpoints.

## State Management

Terraform state is managed using the backend configuration in `backend.tf`. Ensure proper access controls and backup procedures are in place.

## Contributing

When making changes to the infrastructure:
1. Review changes with `terraform plan`
2. Test in a development environment first
3. Document any new variables or outputs
4. Update this README if needed

## Troubleshooting

- If you encounter state conflicts, refer to the Terraform documentation on state management
- Ensure all required cloud provider credentials are properly configured
- Check ArgoCD logs for deployment-related issues

## Support

For issues or questions, please refer to the project documentation or contact the infrastructure team.
