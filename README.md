# INET 4031 - Introduction to Systems

## Final Capstone: Cybersecurity and Governance

### Project Overview
This project focuses on improving the security
and audit readiness of Harborlight Logistics.

### Environment
- Ubuntu VirtualBox VM
- Kubernetes (k3s)
- Docker
- PostgreSQL
- OpenTofu
- Prometheus

### Security Tools
- Trivy
- Gitleaks
- Checkov
- Kube-score

### How to Collect Evidence

From the repository root, run:

    cd capstone/cybersecurity-governance
    time ./collect-evidence.sh

Security reports are saved in timestamped evidence folders.

### Project Results
- HIGH vulnerabilities reduced from 48 to 47.
- Zero CRITICAL vulnerabilities before and after remediation.
- Eight RBAC tests matched expected results.
- At least 15 security controls documented.
- Eight security risks documented.
- Evidence collection runtime: 25 seconds.

### Documentation
See capstone/cybersecurity-governance/ for:
- Control matrix
- Risk register
- Security policies
- Runbook
- Architecture diagram
- Evidence collection script
- Rebuild gap log
- Security evidence

### Known Limitations
- Database readiness issue.
- One unresolved Gitleaks finding.
- NetworkPolicy connectivity tests incomplete.
- Clean VM rebuild not verified.

### Project Author
Shanna Nunez
University of Minnesota
INET 4031 - Fall 2026
