# Security policy

## Scope

This repository contains static Markdown, metadata, Lean 4 source files, and one
standard-library Python documentation checker. It has no executable service, network
endpoint, package release, credential store, or user data.

Security reports are relevant if you find:

- accidentally committed credentials, private paths, or personal data;
- a workflow or script that could expose repository secrets or write to the repository;
- a supply-chain risk in a pinned tool or dependency used by the documentation check.

Mathematical disagreements, errata, and citation questions are not security reports. See
[Contributing](CONTRIBUTING.md) and [Errata](ERRATA.md) for the correction model.

## Reporting

If the repository's GitHub Security tab offers private vulnerability reporting, use that
form. Otherwise contact the repository owner [@PotterSkxawng](https://github.com/PotterSkxawng)
privately through GitHub. Do not open a public issue for a sensitive finding.

Include the affected file or workflow, the risk, and a minimal reproduction when possible.
Please avoid including live secrets or personal data in the report body.

## Response

The repository owner reviews private reports on a best-effort basis. Confirmed sensitive
material is removed or rotated through a normal commit, and the reason is recorded in the
change history when appropriate. This is a read-only research archive, not a commercial
service with a response-time guarantee.

## Supported versions

The archive is versioned by Git commit and release tag. The latest commit on `main` is the
only supported version. Older commits remain readable for citation but do not receive
backports.

## See also

- [Governance](GOVERNANCE.md)
- [Contributing](CONTRIBUTING.md)
- [Support](SUPPORT.md)
- [License](LICENSE)
