# Machine-checked rational core and block-map census for plaquette-channel coherence

## Summary

This note records a finite, rational, machine-checked core for the first-order plaquette-channel coherence baseline of four-dimensional SU(2) lattice gauge theory on the canonical even-site `b=2` straight-path block map. All statements in the Lean development are kernel-checked in core Lean 4 with only the usual foundational axioms (`propext`, `Classical.choice`, `Quot.sound`); there is no `sorry`, no `native_decide`, no Mathlib import, and no analysis or measure theory. A separate deterministic standard-library Python checker independently verifies the finite lattice geometry and exact rational data with corruption controls.

The formalized statements are:

1. **Abstract channel-incidence inequality.** In a finite-dimensional rational inner-product space, a finite family of mutually orthogonal channel vectors with at most `M` summands per channel satisfies
   `||sum_p channel_p||^2 <= M * sum_p sum_{v in support_p} ||v||^2`.
   This is the exact finite Hilbert-space engine behind the first-order coherence bound `R_coh^(1) <= 2 n'^2` (with `M = 2 n'^2`), proved from a list-induction Lagrange sum-of-squares identity.
2. **Kill-test inference algebra.** If two channel sums have cross-orthogonal supports, their inner product is exactly zero. Contrapositively, a certified nonzero `L^2` inner product between two anchor leakage functions whose channel supports are disjoint refutes exact orthogonal plaquette-indexed factorization (not the coherence inequality itself).
3. **Exact leading `17 x 17` Gram matrix.** The leading-order Gram matrix `16G` for the gauge-invariant coarse-plaquette trial `g_P` is verified entrywise in the kernel: symmetry, shape, diagonal norms `5 x 1/16`, `8 x 1/8`, `4 x 3/16`, the anchor identity `<Q_5, Q_13> = ||Q_5||^2 = ||Q_13||^2 = 1/16`, the corner state's orthogonality to all single-edge blocks, and the unique nonzero cross block `T_0`-`R_1` with all entries `1/16`.
4. **Trial law and constant bracket.** With the exact type multiplicities `n'^2` and four blocks `[(n'-1)^2, n'-1, n'-1, 1]`, the kernel evaluates the numerator and denominator sums and confirms
   `R_coh^(1)(g_P) = n'(7n'^2+8)/(5n'+8)`
   for `n'=2,4,6,8`, and proves for every `n' >= 1` the exact inequalities `R_coh^(1)(g_P) < (7/5) n'^2` and `R_coh^(1)(g_P) <= 2 n'^2`, giving the first-order constant bracket `7/5 <= C_1 <= 2`.
5. **Exact rational persistence witness.** `beta^2/16 - 10 beta^3 = 21/400000000 > 0` at `beta = 1/1000`.
6. **Canonical even-site block-map census.** A link is assigned to the coarse map iff all transverse coordinates are even. The kernel checks on a `4^4` periodic torus that `128/1024 = 1/8` links are assigned, that every unit plaquette has `0` or `2` assigned links and never `4` (per coordinate plane: `192` with `0`, `64` with `2`, `0` with `4` out of `256` bases), and that each parity class with even transverse coordinates has exactly two assigned links. The kernel checks the non-zero-anchor census for a fixed plaquette channel at `n'=2` and `n'=4`: base-in-cube counts are `[4,4,4,8]` and `[16,16,16,32]`, i.e. `n'^2, n'^2, n'^2, 2 n'^2`; closed-link counts are `[8,8,8,8]` and `[32,32,32,32]`, i.e. `2 n'^2` each. The exact Python checker extends the same independent enumeration to `n'=2,4,6,8` and to the `8^4` torus (`2048/16384` assigned links; `18432/6144/0` plaquettes with `0/2/4` assigned links; `6144` distinct perpendicular channel-pair keys, zero collisions).

## Reproducibility

- `lean/PCFCore.lean` compiles with exit code `0` under Lean `4.37.0-rc2` using only `import Init`; its axiom report (`lean/PCFCore.log`) lists only `propext`, `Classical.choice`, `Quot.sound` (the shape theorem uses none), with no `sorryAx`.
- `lean/PCFGeometry.lean` compiles with exit code `0` under the same toolchain, again with only `propext`, `Classical.choice`, `Quot.sound` in its axiom report.
- `checks.py` is deterministic, reads no files, uses exact `Fraction` arithmetic and only the Python standard library; `checks.log` ends with `TOTAL PASS=49 FAIL=0`. Its corruption controls reject five single-entry Gram mutants and detect broken cross-orthogonality and wrong persistence signs. An earlier version of the geometry predicate had an inverted unassigned-link condition; the exact census mismatch caught it, it was corrected in both implementations, and the logged rerun is clean.

## Scope

Every Lean theorem and Python check concerns finite rational linear algebra, finite lattice geometry, or inherited leading-order (`beta -> 0`) exact data for the gauge-invariant coarse-plaquette trial. Nothing here is a finite-coupling all-order actual-Wilson coherence theorem, a statement about disjoint-leading-plaquette pairs at finite coupling, or a mass-gap/existence claim. In particular, recent exact order-`beta^4` computations on explicit disjoint pairs give zero, so orthogonal plaquette-indexed factorization remains undecided at the first potentially nonzero even order `beta^6`, while the all-order coherence inequality remains open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
