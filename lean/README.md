# Lean 4 workspace

This directory contains the Lean 4 formalization modules accompanying the
research showcase. The toolchain and Mathlib revision are pinned in
`lean-toolchain`, `lakefile.toml`, and `lake-manifest.json`.

## Layout

- `YM/` - library root for the `YM` Lake library.
- `YM/Test.lean` - sanity import of Mathlib.
- `YM/*/` - module groups for the deterministic cores: transfer spectra,
  MAC(2), finite-volume trace criteria, tuning bridges, and conditional block
  inequalities.

## Checking a module

From this directory:

```sh
lake env lean YM/Path/To/File.lean
```

`lake build` builds the whole `YM` library. A first build requires the pinned
Mathlib revision and its cache. The `.lake/` build directory is not part of the
showcase.

## Scope

Proved declarations use only the standard Lean axioms. Analytic hypotheses not
proved in Lean are stated explicitly. No Lean artifact here is a proof of the
Yang-Mills mass gap.

## See also

- [Documentation hub](../docs/README.md)
- [Formalization guide](../docs/FORMALIZATION.md)
- [Lean fidelity audit](../research/LEAN_FIDELITY_AUDIT.md)
- [Smith Lean audit](../research/SMITH_LEAN_AUDIT.md)
- [Evidence policy](../docs/EVIDENCE_POLICY.md)
- [Open problems](../OPEN_PROBLEMS.md)
