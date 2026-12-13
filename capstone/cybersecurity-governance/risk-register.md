# Harborlight Logistics - Risk Register

## Risk Assessment

Likelihood and impact are scored from 1 to 5.
Risk score = Likelihood x Impact.

| ID | Risk | Likelihood | Impact | Score | Owner | Treatment |
|---|---|---|---|---|---|---|
| R01 | High image vulnerabilities | 4 | 4 | 16 | Sam Whitfield | Updated zlib1g and monitor remaining vulnerabilities |
| R02 | Potential exposed API key | 3 | 5 | 15 | Sam Whitfield | Investigate and rotate if confirmed |
| R03 | Infrastructure misconfigurations | 4 | 3 | 12 | Sam Whitfield | Review 24 failed Checkov checks |
| R04 | Database security context weaknesses | 3 | 4 | 12 | Sam Whitfield | Improve container security settings |
| R05 | Non-root enforcement disabled | 3 | 4 | 12 | Sam Whitfield | Correct container security context |
| R06 | Writable root filesystem | 3 | 3 | 9 | Sam Whitfield | Evaluate read-only filesystem |
| R07 | Unauthorized database access | 3 | 5 | 15 | Sam Whitfield | Verify NetworkPolicy connectivity |
| R08 | Database availability failure | 5 | 4 | 20 | Sam Whitfield | Troubleshoot PostgreSQL readiness |

## Before and After Remediation

| Finding | Before | After |
|---|---|---|
| HIGH vulnerabilities | 48 | 47 |
| CRITICAL vulnerabilities | 0 | 0 |
| Overall image risk score | 16 | 16 |

Updating zlib1g removed one HIGH vulnerability.
The overall risk score remains unchanged because
47 HIGH vulnerabilities remain.

## Proposed Risk Acceptance

Remaining vulnerabilities without available patches
may be temporarily accepted and monitored.

Elena Brandt should review the risks with Sam Whitfield.
Risk acceptance requires appropriate approval.

## Review Process

Review security findings regularly and update the
risk register when fixes become available.

