# Contributing

This repository is a **read-only research showcase**. It is published for reading and
citation. External pull requests, issues, and general contribution workflows are not part of
its operation.

## What is accepted

- No external code, report, or documentation pull requests.
- No issue queue for questions, feature requests, or proof claims.
- No external review or merge process for mathematical claims.

The repository intentionally keeps a curated record produced by its author. This policy
keeps the evidence trail stable and makes corrections explicit.

## Corrections and errata

Corrections to mathematical content are recorded in [Errata](ERRATA.md) and in later
curated reports by the archive author. When an older report conflicts with an entry in the
errata or with a later audit, the correction takes precedence.

If you believe you found a mathematical error, prepare a specific note with:

1. the report name and section or equation;
2. the claimed defect and the corrected statement or counterexample;
3. the evidence label you believe applies under
   [Evidence policy](docs/EVIDENCE_POLICY.md).

Do not open a public issue with new proof claims. This archive is not a venue for priority
claims or external submissions. The author may record a verified correction in a later
version.

## Security and sensitive findings

For accidentally exposed credentials, private information, or workflow security issues, see
[Security policy](SECURITY.md). Do not disclose sensitive material in a public comment.

## Citation and reuse

You may cite and quote the repository under [License](LICENSE) and the citation metadata in
[CITATION.cff](CITATION.cff). When citing a specific result, cite the report file and the
commit or release. Check [Errata](ERRATA.md) first.

## Documentation checks

The showcase runs one offline documentation check:

```sh
python3 scripts/check_docs.py
```

The check is for repository consistency, not an invitation to submit patches. See
[Architecture](docs/ARCHITECTURE.md) for details.

## See also

- [Governance](GOVERNANCE.md)
- [Support](SUPPORT.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Documentation hub](docs/README.md)
