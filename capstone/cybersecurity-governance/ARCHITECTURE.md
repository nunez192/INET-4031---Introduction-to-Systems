# Harborlight Logistics Architecture

## Overview

The application runs inside an Ubuntu virtual machine
using a single-node k3s Kubernetes cluster.

## Architecture Diagram

```mermaid
flowchart TD
    A[Ubuntu VM] --> B[k3s Cluster]
    B --> C[Web Application]
    B --> D[PostgreSQL Database]
    B --> E[Prometheus]
    C -->|Port 5432| D
    A --> F[Evidence Collection Script]
    F --> G[Trivy]
    F --> H[Gitleaks]
    F --> I[Checkov]
    F --> J[Kube-score]
    G --> K[Evidence Reports]
    H --> K
    I --> K
    J --> K
    K --> L[Control Matrix and Risk Register]
    L --> M[Auditor]
```

## Security Controls

- RBAC restricts service account permissions.
- NetworkPolicy restricts database ingress.
- Security scanners identify vulnerabilities.
- Evidence reports support audit verification.

## Current Limitations

Database readiness and application connectivity
require additional troubleshooting.
