# Certified exact computation package for all-order plaquette-channel coherence: SU(2) quaternion-moment Haar engine, canonical-map incidence tables, exact 17x17 leading-order Gram, exact trial law, design certification, and corruption controls

## Summary

We deliver a deterministic, pure-Python, exact-rational package certifying the finite, geometry, leading-order, and checkbed statements that underpin the plaquette-channel coherence programme:

1. **Exact SU(2) Haar integration without a design-degree ceiling.** Using unit quaternions on `S^3`, `E[a^{2i}b^{2j}c^{2k}d^{2l}] = (∏(2e-1)!!)/(2^K (K+1)!)`, `K = i+j+k+l`, odd exponents zero. Self-tests recover `∫Tr U Tr U^{-1}=1`, `∫|Tr U|^4=2`, the SU(2) Weingarten relation `∫U_{ij}U^{-1}_{kl}=1/2 δ_{il}δ_{jk}`, `∫U_{ij}U_{kl}=1/2 ε_{ik}ε_{jl}`, vanishing of odd quaternion degree, and `∫Tr(UA)Tr(U^{-1}B)=1/2 Tr(AB)` on rational SL2 matrices.
2. **Canonical even-site map versus direction-staggered map incidence tables.** On the canonical even-site `b=2` straight-path map, `1/8` of fine links are assigned to coarse paths; `3/4` of unit plaquettes have 0 assigned links and `1/4` have 2 (never 4); the map from a two-assigned plaquette to its perpendicular coarse-path pair is injective (`6144` pairs, `0` collisions on `8^4`). Exhaustive parity census for even cube side `n'=2,4,6,8`: BASE nonzero-anchor counts per two-path channel `n'^2,n'^2,n'^2,2n'^2` (`[4,4,4,8]`, `[16,16,16,32]`, `[36,36,36,72]`, `[64,64,64,128]`); SITE `2n'^2` for every parity. On the direction-staggered map (kept separate), the active-anchor counts are `3n'^2` BASE and `5n'^2 = 2n'^2+2n'^2+n'^2` SITE. A fixed canonical-map plaquette has exactly `22` distinct neighbour plaquettes sharing a coarse path, each sharing exactly one path; anchor-overlap histogram with these neighbours at `n'=2` is BASE `{0:14, 2:8}`, SITE `{0:14, 4:8}`.
3. **Exact 17x17 leading-order Gram matrix.** All 289 entries are reproduced exactly as rationals given by the tabulated integer Gram entries divided by 16 (integers times `1/16`), rather than by floating-point reconstruction; norms are `5×1/16, 8×1/8, 4×3/16`. The shared-plaquette anchor pair from the cut-channel factorization refutation has `||Q||^2 = 1/16`, mutual inner product `1/16`, and `||Q_x - Q_y||^2 = 0` exactly; both anchors share the same single active plaquette. Pairs with disjoint leading active plaquette sets have exact `c2=0`.
4. **Exact leading-order trial law and bracket table.** For the coarse-plaquette trial, `N = n'^2(7n'^2+8)/16`, `D = n'(5n'+8)/16`, and `R = n'(7n'^2+8)/(5n'+8)`: `n'=2: 4`, `4: 120/7`, `6: 780/19`, `8: 76`, `10: 3540/29`, `12: 3048/17`, `20: 520`. Exact gap identity `7/5 n'^2 - R = 8n'(7n'-5)/(5(5n'+8)) > 0`; `R <= 2n'^2 <= n'^3` for all even `n'>=2`.
5. **Exact 120-element icosahedral 11-design certification and C3/C4 structure.** All 120 unit quaternions are built exactly in `Q(phi)`, `phi^2=phi+1`; their average equals the Haar `S^3` moment for all 1365 monomials of total degree `<= 11`, while degree-12 `|Tr U|^12` gives `133` against the Haar `132` (strength exactly 11). Formal series expansion gives `c3 = <h_1^x,h_2^y> + <h_2^x,h_1^y> + E[F_1 h_1^x h_1^y]`; in the `c2=c3=0` setting the corrected `c4` formula is `E[h_1^x h_3^y + h_2^x h_2^y + h_3^x h_1^y] + E[F_1(h_1^x h_2^y + h_2^x h_1^y)] + E[(F_1^2/2) h_1^x h_1^y] - E[A_{x,2} A_{y,2}]` (the `-z_2 c_2` piece drops).
6. **Corruption controls.** Eight deterministic negative controls mutate the moment denominator, an inverse-matrix entry, the map's assignment rule, a parity expectation, an expected Gram entry, the trial numerator, and the design strength boundary; each mutation is detected. A repeat-computation determinism check passes.

**Scope.** Everything reported is an exact finite/rational/algebraic-number computation or exact first-order leading-order data. No all-order finite-coupling factorization or coherence bound is asserted; the C3/C4 checks certify formula structure and the design integration rule, not numerical Wilson coefficients. Runtime ~12 s, pure Python 3 standard library, deterministic, reads no files; `TOTAL PASS=134 FAIL=0`.

## Reproducibility

```
python3 checks.py > checks.log
```
`checks.log` ends with `TOTAL PASS=134 FAIL=0` and `ALL CHECKS PASSED`.

## Credits

Internal read-only inputs: the canonical-map first-order two-path theorem (two-path channel decomposition, parity census, trial law, bracket), the direction-staggered first-order theorem (direction-staggered map constants), the 17-type leading-order enumeration method and word-algebra core, the shared-plaquette pair result (shared-plaquette pair and `1/16` constant), and the campaign opening ledger. No external material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
