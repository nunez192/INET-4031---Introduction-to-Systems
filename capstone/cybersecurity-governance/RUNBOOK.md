# Cybersecurity and Governance Runbook

## Purpose
This runbook explains how to operate and verify
the Harborlight Logistics security implementation.

## Prerequisites
- Ubuntu virtual machine
- Kubernetes (k3s)
- Git repository
- Trivy
- Gitleaks
- Checkov
- Kube-score
- kubectl

## Environment Verification

Run the following commands:

    kubectl get nodes
    kubectl get pods
    kubectl get pods -n monitoring
    kubectl get networkpolicy

Verify that the node and application services are ready.

## Evidence Collection

From the cybersecurity-governance directory, run:

    time ./collect-evidence.sh

Reports are saved in a timestamped evidence directory.
The initial recorded runtime was 25 seconds.

Review each scanner report for findings and execution errors.

## Security Verification

Review the following files:

- controls.csv
- risk-register.md
- evidence/rbac-verification.txt
- evidence/networkpolicy-verification.txt
- evidence/remediation-summary.txt

## Troubleshooting

If the web application cannot connect to the database:

    kubectl get pods
    kubectl logs deployment/db --tail=30
    kubectl describe pod -l app=db
    kubectl get endpoints db

Investigate database readiness before testing connectivity.

Do not delete persistent database storage.

## Known Limitations

- Database readiness issue remains unresolved.
- NetworkPolicy connectivity tests remain pending.
- One potential Gitleaks finding requires investigation.
- Clean VM rebuild has not been verified.

## Maintenance

Repeat security scans regularly.
Review new vulnerabilities and update the risk register.
Document remediation with before-and-after evidence.
