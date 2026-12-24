# Formalization guide

The `lean/` directory contains Lean 4 source files for deterministic cores, interfaces, and
counterexamples connected to the reports. This guide explains scope, checking, axioms, and
the module map.

The workspace currently contains 171 Lean source files across 72 module groups.

## Scope

The formalization covers deterministic steps that can be stated and proved without closing
the open Wilson estimates. Examples include finite transfer spectra, the mixed-aspect
comparison reduction, tuning and spectral bridges, sharp counterexamples, and conditional
block inequalities. Analytic hypotheses that are not proved in Lean appear as explicit
hypotheses or interface fields.

A Lean-checked deterministic core covers the stated theorem or interface, and a conditional
theorem in Lean depends on its explicit hypotheses. The analytic inputs that remain open are
listed in [Open problems](../OPEN_PROBLEMS.md).

## Axiom policy

Proved declarations use only the standard Lean axioms:

`[propext, Classical.choice, Quot.sound]`

The source files avoid `sorry`, custom `axiom` declarations, and `native_decide`. The
[Lean fidelity audit](../research/LEAN_FIDELITY_AUDIT.md) and
[Smith Lean audit](../research/SMITH_LEAN_AUDIT.md) record statement-fidelity checks
between formal statements and the working reports.

## Checking

The toolchain and dependency revisions are pinned in:

- [`lean-toolchain`](../lean/lean-toolchain)
- [`lakefile.toml`](../lean/lakefile.toml)
- [`lake-manifest.json`](../lean/lake-manifest.json)

From the `lean/` directory, check a single module with:

```sh
lake env lean YM/Path/To/File.lean
```

Build the whole library with:

```sh
lake build
```

A first build requires the pinned Mathlib revision and its cache. The `.lake/` build
directory is excluded from version control by `.gitignore`.

## Module map

Directory names preserve historical module identifiers. The table groups them by their
mathematical role. Each module is source text; the declarations and comments are the final
reference for exact names.

| Theme | Module groups | Role in the archive |
| --- | --- | --- |
| Transfer spectra and spectral criteria | `W2A`, `W2B`, `W4B`, `W12U`, `W25A`, `W32B`, `W32C` | Finite transfer traces, spectral certificates, dyadic defect and thermal weights, block algebra, finite spectra, pinned boxes, principal limits |
| Mixed-aspect comparison and tuning | `W7A`, `W9A`, `W11G`, `W14A`, `W20B`, `W23A`, `W23B` | Mixed-aspect comparison, ascent and exchange steps, tuning bridges, limit chain, along-tuning and toy counterexamples |
| Finite-volume criteria and reconstruction | `W12T`, `W15A`, `W18A`, `W20A` | Spectral polynomials, Riemann sums, covariance-to-gap bounds, finite-torus bounds, positive and negative bridge instances, finite-volume criteria |
| Block inequalities and conditional split theorems | `W13A`, `W13B`, `W13C`, `W13D`, `W31A`, `W32A`, `W32D` | Block algebra, tower interfaces, adapted norms, counterexamples, Perron-Frobenius and spectral finite steps, averaged split theorem, conditional H2 wrapper, rational SDPI Gram reduction |
| Flow and constants | `W5B`, `W6A`, `W2A`, `W4B`, `ChallengeV02` | Reference orbits, two-loop flow monotonicity, constants, covariance decay, transfer purity, twist constants, challenge target interfaces |
| Exact rational certificates | `W36C`, `W36D` | Kernel-checked pure-core Lean rational counterexample, obstruction, and SDPI Gram certificates |
| Cavalry rational lemmas | `W36Cavalry.lean` | Kernel-checked exact rational identities and obstruction certificates from the W36 wave |
| Principal-box flux and pinned core | `W36B` | Core Lean formalization of flux splitting, twist budgets, and pinned-box implications |
| Rational dyadic tower core | `W37B2` | Existence-side rational tower-product Lean core |
| Sanity and auxiliary modules | `Test.lean` | Minimal import and interface checks |

The [Lean workspace README](../lean/README.md) lists the directory layout and checking
instructions. The [research index](../research/INDEX.md) connects the modules to the
reports that state the corresponding informal arguments.

## Adding or reviewing a module

A new or revised module should satisfy five checks:

1. It states its definitions and hypotheses explicitly, with no hidden analytic input.
2. It avoids `sorry`, custom axioms, and `native_decide`.
3. Its theorem statements match the report it formalizes.
4. Its axiom audit reports only `[propext, Classical.choice, Quot.sound]` for proved
   declarations.
5. It links to the relevant open problem when an analytic hypothesis remains outside Lean.

The repository is read-only for external contributions. Internal review follows the
[Governance](../GOVERNANCE.md) and [Evidence policy](EVIDENCE_POLICY.md) rules.

## See also

- [Documentation hub](README.md)
- [Lean workspace](../lean/README.md)
- [Lean fidelity audit](../research/LEAN_FIDELITY_AUDIT.md)
- [Smith Lean audit](../research/SMITH_LEAN_AUDIT.md)
- [Evidence policy](EVIDENCE_POLICY.md)
- [Open problems](../OPEN_PROBLEMS.md)
