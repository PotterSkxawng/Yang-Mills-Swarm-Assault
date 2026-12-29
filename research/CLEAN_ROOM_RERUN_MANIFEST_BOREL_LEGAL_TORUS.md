# Clean-Room Rerun Manifest and Corruption Controls for the Corrected Cost-18 Borel Jet, Sturm Root Classification, and Finite Legal-Torus Constants

## Summary

A self-contained, hash-pinned, pure-standard-library clean-room package is provided for the exact series, Borel-jet, Sturm, and finite legal-torus evidence of the strong-coupling spin-network programme on the finite `8^4` lattice. The package:

- pins **71 input files** by SHA-256 (scripts, seed tables/logs, reports) plus 6 harness files, with a static import/write audit;
- reruns **12 computation/check steps** in isolated scratch, read-only, and write-isolated sandbox modes: **12/12 PASS**, 71/71 inputs matching before and after, 0 seed/sibling mutations;
- passes **10/10 harness and mathematical corruption controls** (tampered hashes, markers, exit codes, read-only writes, Stokes-root and discriminant mutations), in addition to 6 mathematical corruption controls embedded in the independent engine;
- includes a standalone **91/91 PASS** exact-arithmetic engine (no seed imports, no file reads) that recomputes every load-bearing constant from definitions.

All statements below are exact finite rational algebra or exact finite 4D lattice statements for the finite `8^4` torus and finite legal-torus sectors; **none is an actual 4D SU(2) Wilson theorem**.

## Independent exact cross-check (91/91 PASS)

The independent engine uses only exact `Fraction`/integer arithmetic and recomputes:

1. **Corrected connected-odd β-series through β²⁰:** `β4=1/128`, `β6=-1/768`, `β8=1/1536`, `β10=1153/2211840`, `β12=-185797/849346560`, `β14=1692667/11890851840`, `β16=51396613/11415217766400`, `β18=-7963164917/547930452787200`, `β20=259582981951/65751654334464000`; odd powers vanish.
2. **Full corrected cost≤18 Borel-Stokes jet through `u^24 log u`:** `Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`, `Q3=-629,276,828,575/6`; all 25 exact coefficients `Q0..Q24` match term by term, with `Q0..Q14<0`, `Q15=9,970,039,537,496,693,347,219/9,673,340,092,416,000>0`, and `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=24`. The analytic coefficients are `G0=1,124,746`, `G1=-29,498,956`, `G2=373,647,766`, `G3=-6,073,404,795/2`, `G4=35,499,447,977/2`. The leading-log numerator is `K=-Q0=38,000,400`; the Stokes ratio is `Q1/(2Q0)=228,893,999/9,500,100`; the leading lateral magnitude is `2|Q0|=76,000,800`; the quadratic discriminant is `Q1^2-8Q0Q2=-3,102,129,929,005,353,536<0`.
3. **Exact Sturm classification of the truncated Stokes prefactor.** Writing `s_r=(-1)^r r! Q_r/2^r` and `P_N(x)=sum_{r=0}^N s_r x^r` with `x=1/beta`, every `P_N` for `1<=N<=24` is squarefree. For every even `N=2..24` and every odd `N=15..23`, `P_N` has zero positive real roots, hence `P_N(x)<0` for all `x>0` (all `beta>0`). For every odd `N in {1,3,5,7,9,11,13}`, `P_N` has exactly one simple positive root `x_N in (0,1)`, bracketed by exact rationals of width at most `2^-100` (and independently by exact bisection of width at most `2^-120`); the roots are strictly increasing in `N`. For `N=1` the root is exact: `x1=9,500,100/228,893,999`, `beta1=228,893,999/9,500,100=24.093851538405...`; for `N=3,5,7,9,11,13`, `beta_N` is approximately `14.667061, 10.384810, 7.900885, 6.256612, 5.066183, 4.079620`. At `beta=1` all seven odd-order prefactors are positive while `Q0<0`.
4. **Finite legal-torus rational constants:** `c_* = 3*pi^2/11` is certified in `(2.69, 2.70)` and `t=2<c_*`; `15 log(1028/1027) > 2/137 > 15 log(1029/1028)`; `1027 < 1/(exp(2/2055)-1) < 1028`; `c6=(23-5*sqrt(5))/4 > 2`; the layered action `A(L)=512 L (1-cos(2*pi/L))` satisfies `A(5053)>2>A(5054)` and `A(5054)<c_*`; the single-link defects with `w=2/3` (`A=2`, noncritical), `w=1/2` (`A=3`, noncritical), and `U=-I` (`A=12`, critical) are verified in exact arithmetic.

## Rerun matrix (12/12 PASS)

| Step | Mode | Checks / certificate | Result |
|---|---|---|---|
| Independent clean-room exact engine | fresh scratch, `python3 -I` | 91 checks incl. 6 corruption controls | PASS |
| Q0..Q24 + Sturm classification (N=1..24) | read-only | 188 PASS / 0 FAIL | PASS |
| Orbit-table audit + stale-constant consumer-DAG sweep | sandbox | 64 PASS / 0 FAIL | PASS |
| Full corrected Q0..Q24 table + sign law | read-only | 21 PASS / 0 FAIL | PASS |
| Full jet / β18 / consumer / overclaim certificate | sandbox | 55 PASS / 0 FAIL | PASS |
| Finite-subgroup and trace-sector legal-torus exclusions + Q8 2D census | read-only | 85 PASS / 0 FAIL | PASS |
| Unitary maximal-torus cubic gap, layered family, complex two-link classification | read-only | 76 PASS / 0 FAIL | PASS |
| Machine-checkable Q0..Q18 jet certificate with seed hash locks | sandbox | VERIFY PASS | PASS |
| Campaign adjudication: full jet, β18, K, descendants | read-only | 26 PASS / 0 FAIL | PASS |
| Cost-18 inventory / tricube reconciliation | read-only | 24 PASS / 0 FAIL | PASS |
| Distinct-route full jet through Q6 | read-only | 38 PASS / 0 FAIL | PASS |
| Inherited manifest re-hash + 26-step summary check | read-only | 96/97 pins + 5/5 self match; 1 provenance drift recorded | PASS |

## Canonical inventory and errata notes

- **Canonical cost-18 inventory:** **399 orbits / 20,768 supports**, adding two zero-amplitude tricube-bubble orbits (sizes 64 and 32; 96 supports; monomial `(1^16,2^1)`); the `(1^16,2^1)` support count is `17,664`. The earlier counts `397 orbits / 20,672 supports` and `17,568` are historical/stale. All five monomial sums, `β18`, `K=38,000,400`, and the full cost≤18 jet are unchanged.
- **Stokes jump prefactor note:** with `Q_r = pi A_r` in `B E(t) = sum A_r u^r log u + analytic`, the formula `2*pi*i*exp(-2beta) sum s_r beta^{-r}` printed in one prior report carries an extra factor `pi`; the consistent prefactor is `2*i*exp(-2beta) sum s_r beta^{-r}` (leading magnitude `2|Q0|=76,000,800`). The Sturm root classification depends only on the nonzero polynomial coefficients and is unchanged.
- **Inherited live-ledger drift:** re-hashing the inherited manifest gives full agreement on all 96 mathematical/script/self pins and 5/5 harness files; the only mismatch is a live campaign ledger file that was updated after the inherited rerun. All mathematical inputs are unaffected.
- **Live public archive:** the public archive scanned by the consumer-DAG sweep is recorded by digest before and after the rerun rather than hash-gated; every mathematical input is hash-pinned.

## Scope

These results are exact finite rational algebra for the finite `8^4` lattice one-step coarse-plaquette activity, exact real-root certificates for rational polynomials of degree at most 24, and exact finite 4D lattice legal-torus statements (all sides at least 3, hence legal `L>=8`). They are **not** actual 4D SU(2) Wilson existence, mass-gap, (H2), (O4c), Wall-II, or continuum results; general noncentral-curvature legal-torus membership `2 in V_crit(L)`, all-order resummation, orders `N>24`, and all-area closed-support sign classification remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
