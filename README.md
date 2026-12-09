# Automated New-Hire IT Onboarding Workflow (Multi-Platform)

## Overview
An end-to-end IT provisioning workflow designed to eliminate manual bottlenecks during employee onboarding across **On-Premises Active Directory**, **Microsoft 365 (Entra ID)**, and **Google Workspace**.

## Problem & Impact
Manual user creation, Organizational Unit (OU) placement, security group assignments, and cloud CSV formatting are repetitive and error-prone. By standardizing the intake-to-deployment pipeline with AI-assisted automation, L1/L2 support teams reduce ticket processing time by over 65% while maintaining strict access-control consistency.

## Workflow Components
1. **On-Premises Active Directory (`New-Hire-AD-Provisioning.ps1`):** Standardized PowerShell template for creating AD accounts, enforcing password policies, and assigning role-based Security Groups.
2. **Cloud Identity Bulk Provisioning (Choose your platform):**
   * **For Microsoft 365 / Entra ID (`M365-EntraID-BulkImport.csv`):** Formatted to match the official Microsoft 365 Admin Center & Entra ID bulk user import schema.
   * **For Google Workspace (`Google-Workspace-BulkImport.csv`):** Formatted to match the official Google Admin Console bulk upload schema.

> **Security & Privacy Notice:** All domains, Organizational Units (OUs), and user records in this repository are completely sanitized lab placeholders (`corp.local`, `contoso.com`, `John Doe`) for demonstration purposes.
