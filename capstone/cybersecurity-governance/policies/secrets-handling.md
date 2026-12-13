# Secrets Handling Policy

## Purpose
Prevent exposure of passwords, API keys, and credentials.

## Scope
Git repositories, Kubernetes, and application configuration.

## Policy Requirements
- Real credentials must never be committed to Git.
- Repository history must be scanned using Gitleaks.
- Confirmed exposed credentials must be revoked or rotated.
- Sensitive values must be redacted from audit reports.
- False positives must be documented with justification.
- Applications must use approved secret storage.

## Responsibilities
Sam Whitfield investigates exposed credentials.
Elena Brandt oversees compliance reporting.

## Verification
Review controls CG-03 and CG-08.
Review the redacted Gitleaks report.

## Exceptions
Exceptions require documented justification and approval.

## Review Schedule
Review monthly and after any credential exposure.
