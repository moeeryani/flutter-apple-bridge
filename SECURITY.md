# Security Policy

## Reporting a Vulnerability

We take the security of Flutter Apple Bridge seriously. If you discover a security vulnerability, please follow these steps:

### Please DO

✅ **Report privately** using GitHub Security Advisories:
- Go to the [Security tab](../../security/advisories/new) of this repository.
- Click "Report a vulnerability".
- Fill out the form.

✅ **Include**:
- Type of vulnerability.
- Full paths of source file(s) related to the issue.
- Step-by-step instructions to reproduce.
- Proof-of-concept or exploit code (if available).
- Impact of the issue.

### Please DON'T

❌ **Do NOT** open a public issue for security vulnerabilities.
❌ **Do NOT** disclose the vulnerability publicly until we've had a chance to address it.

## Response Timeline

- **48 hours**: We'll acknowledge receipt of your report.
- **7 days**: We'll provide an initial assessment.
- **30 days**: We'll work toward a fix (timeline may vary based on severity).
- **Disclosure**: We'll coordinate public disclosure with you after the fix is released.

## Security Considerations for FAB

Because FAB handles sensitive Apple credentials, we take these areas particularly seriously:

### Sensitive Data Areas
- **Apple API Keys (.p8 files)** — stored in Windows Credential Manager.
- **Apple ID passwords** (if free Apple ID workflow is used).
- **Provisioning profiles** — stored locally.
- **Code signing certificates** — stored locally.

### What We Promise
- We will never transmit your credentials to any server we control.
- All Apple API calls go directly from your machine to Apple.
- We will never embed analytics or tracking that exposes your credentials.
- All credential storage uses platform-native secure storage (Windows Credential Manager).

## Scope

The following are in scope for security reports:
- Vulnerabilities in the FAB CLI tool.
- Vulnerabilities in the VS Code extension.
- Vulnerabilities in our GitHub Actions workflows.
- Issues in our documentation that could lead to security problems.

The following are **out of scope** (please report to the respective projects):
- Vulnerabilities in `pymobiledevice3` → [doronz88/pymobiledevice3](https://github.com/doronz88/pymobiledevice3/security)
- Vulnerabilities in `zsign` → [zhlynn/zsign](https://github.com/zhlynn/zsign)
- Vulnerabilities in Flutter → [flutter/flutter](https://github.com/flutter/flutter/security)
- Vulnerabilities in GitHub Actions → GitHub directly.

## Recognition

We deeply appreciate security researchers who help us keep FAB secure.

With your permission, we will:
- Credit you in our security advisory.
- Add you to a "Hall of Fame" section in our docs (when established).

## Bug Bounty

We don't currently offer a paid bug bounty program (we're pre-alpha, open source, and unfunded). However, we deeply value your contributions and will give credit where due.

---

Thank you for helping us keep Flutter Apple Bridge and its users safe. 🙏
