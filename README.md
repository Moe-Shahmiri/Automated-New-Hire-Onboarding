# Automated New-Hire IT Onboarding Workflow

## Overview
An end-to-end IT provisioning workflow designed to eliminate manual bottlenecks during employee onboarding across on-premises Active Directory and cloud workspaces.

## Problem & Impact
Manual user creation, Organizational Unit (OU) placement, security group assignments, and cloud CSV formatting are repetitive and error-prone. By standardizing the intake-to-deployment pipeline with AI-assisted automation, L1/L2 support teams reduce ticket processing time by over 65% while maintaining strict access-control consistency.

## Workflow Components
1. **`New-Hire-AD-Provisioning.ps1`**: Standardized PowerShell template for creating on-premises Active Directory accounts, enforcing password policies, and assigning role-based Security Groups.
2. **`Cloud-Workspace-BulkImport.csv`**: Clean, ready-to-upload CSV schema for bulk user creation in cloud admin portals.

> **Security & Privacy Notice:** All domains, Organizational Units (OUs), and user records in this repository are completely sanitized lab placeholders (`corp.local`, `John Doe`) for demonstration purposes.
