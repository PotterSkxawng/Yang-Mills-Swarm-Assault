# Governance

## Ownership

This repository is owned and maintained by [@PotterSkxawng](https://github.com/PotterSkxawng).
The owner controls the curated content, release tags, and access settings. The repository
is a read-only archive; ownership is not open to external nomination.

## Model

The showcase follows a single-maintainer curation model:

1. Reports and summary records are curated by the owner.
2. Mathematical corrections are recorded in [Errata](ERRATA.md) and later reports.
3. Documentation changes pass the offline checker in [`scripts/check_docs.py`](scripts/check_docs.py).
4. Changes are committed to `main` and recorded in the repository history.
5. Releases, when created, are immutable snapshots with citation metadata.

The model is deliberate. It keeps the evidence record stable and makes every claim,
correction, and withdrawal traceable to a commit.

## Review and precedence

- Every report states its hypotheses and evidence label under
  [Evidence policy](docs/EVIDENCE_POLICY.md).
- An entry in [Errata](ERRATA.md) takes precedence over older report text that conflicts
  with it.
- A later audit supersedes an earlier audit on the same statement.
- Numerical and finite-lattice computations are evidence only; they never upgrade a
  conditional or toy result to an unconditional continuum theorem.
- The repository does not claim to solve the Clay problem unless a complete, refereed,
  human-verifiable proof exists. No such proof is present.

## Read-only policy

- External pull requests and issues are not part of the workflow.
- The owner does not accept unsolicited proof claims or priority submissions.
- Sensitive findings follow [Security policy](SECURITY.md).
- Support boundaries are described in [Support](SUPPORT.md).

## Release and citation rules

- Citation metadata lives in [CITATION.cff](CITATION.cff).
- Version history lives in [CHANGELOG.md](CHANGELOG.md) and Git history.
- A release snapshot should be citeable by commit or tag and should include the current
  errata state.
- The public tree contains static text, Lean source, and the documentation checker only. It
  excludes working directories, raw downloads, build caches, logs, and internal tooling.

## Changes to this document

Governance changes are made by the owner through a normal commit and recorded in the
changelog when they affect citation, licensing, or release practice.

## See also

- [Contributing](CONTRIBUTING.md)
- [Security policy](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Documentation hub](docs/README.md)
