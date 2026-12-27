# `{{repository}}` Security Policy

## Reporting a Vulnerability

Report suspected vulnerabilities privately to [info+{{repository}}@adnoctem.co][report_contact]. Do not open a public issue with exploit details, credentials
or private system information before maintainers have had an opportunity to assess the report.

Useful reports include the affected version, a minimal reproduction using synthetic data, the expected and the observed behavior, the likely impact and the
access it requires, and a contact address for follow-up.

Remove secrets, tokens and unrelated personal information from examples and logs. If a credential has already been exposed, revoke or rotate it at the service
that issued it; deleting a file or log does not invalidate it.

Maintainers will assess the report, discuss reproduction or mitigation as needed, and coordinate a fix and public disclosure when appropriate. This project is
maintained on a best-effort basis and does not promise a fixed response or remediation deadline.

## Versions and Fixes

`{{repository}}` is in pre-1.0 development. Fixes target the current development line and are published in a new release; earlier releases do not receive
backports. Minor releases may contain breaking changes - read the release notes before upgrading, and pin a version for reproducible deployments.

## Verifying Releases

{{How a release's artifacts are verified, or that the project publishes none.}}

## Trust and Privilege Boundaries

{{Who can do what, and what each interface trusts.}}

## Secrets and Diagnostics

No secret is accepted as a command-line flag or written to a log. {{Where the software reads its secrets from.}}

<!-- Contact links -->

[report_contact]: mailto:info+{{repository}}@adnoctem.co
