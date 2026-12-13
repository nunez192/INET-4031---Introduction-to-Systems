# Access Control Policy

## Purpose
Prevent unauthorized access to Harborlight Logistics systems.

## Scope
Kubernetes workloads, service accounts, and databases.

## Policy Requirements
- Service accounts must follow least privilege.
- Unauthorized users must not access Kubernetes secrets.
- Containers must not allow privilege escalation.
- Database access must be restricted to authorized workloads.
- Access permissions must be reviewed regularly.

## Responsibilities
Sam Whitfield manages technical access controls.
Elena Brandt oversees compliance.

## Verification
Review controls CG-07, CG-09, CG-10, and CG-13.
Review evidence/rbac-verification.txt.
Review NetworkPolicy configuration and connectivity tests.

## Exceptions
Exceptions must be documented in the risk register
and approved by appropriate leadership.

## Review Schedule
Review quarterly and after major system changes.
