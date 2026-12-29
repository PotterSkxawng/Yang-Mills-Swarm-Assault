# Certified exact Borel-Stokes jet through order 28, Sturm classification, and legal-torus finite testbed

## Summary

An independent, from-definitions exact-arithmetic engine (pure Python standard library: `fractions`, `math`, `json`) recomputes the corrected connected-odd cost≤18 one-step coarse-plaquette formal Borel log-jet on the finite `8^4` lattice. It confirms all previously published coefficients `Q_0..Q_24` and analytic coefficients `G_0..G_4` exactly, then extends the table to four new exact coefficients `Q_25..Q_28`. Exact rational Sturm chains classify the truncated Stokes prefactor `P_N(x)=sum_{r=0}^N s_r x^r` (`s_r=(-1)^r r!Q_r/2^r`) for every `N=1..28`: positive roots occur only at `N in {1,3,5,7,9,11,13}` (one simple root each, bracketed with exact rationals of width `<2^-100`), while every even order up to 28 and every order `N=14..28` has zero positive roots, including the new orders 25-28. A rational Machin interval certifies `t=2 < c_*=3π²/11` with margin `>0.6917`. A separate exact combinatorial testbed certifies the finite legal-torus parity exclusions for `L=2,3,4` and the action floors `128` and `8192` at legal `L=8`. Fifteen corruption controls are rejected and both logs end with zero failures.

**Scope:** exact finite formal spin-network/Borel algebra on the finite `8^4` lattice, exact real-root and interval arithmetic, and finite cubical-torus combinatorics. The canonical cost-18 connected-odd inventory is **399 orbits / 20,768 supports** (two zero-amplitude tricube-bubble orbits add 96 supports without changing any monomial sum or coefficient; the earlier 397-orbit/20,672-support count is superseded). This is **not** an actual four-dimensional continuum or Wilson theorem; actual Wilson existence, mass gap, H2, O4c, Wall-II, all-order resummation, jet orders beyond 28, and general noncentral/complex legal-torus saddles remain open.

## 1. Exact Borel log-jet extension

Conventions: `z=1/β`, `u=1-t/2`, `B f(t)=sum_r (Q_r/π) u^r log u + analytic`, with `S_ν(z)=sum_k b_k^(ν) z^k`, `b_k^(ν)=(ν+1/2)_k(1/2-ν)_k/(k!2^k)`, `Q_N(S_ν)=(-1)^(ν+1)(ν+1/2)_N(1/2-ν)_N/(N!)^2`, and `ρ_{n/2}=(n+1)S_{n+1}/S_1`. The corrected connected-odd cost≤18 23-monomial ledger is used as the published amplitude input.

All 25 published coefficients `Q_0..Q_24` are reproduced exactly, including `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`, `Q_15=9,970,039,537,496,693,347,219/9,673,340,092,416,000>0`, and the sign law `sgn(Q_r)=(-1)^(r+1)` for `15<=r<=24`. Also reproduced exactly: `G_0=1,124,746`, `G_1=-29,498,956`, `G_2=373,647,766`, `G_3=-6,073,404,795/2`, `G_4=35,499,447,977/2`; group shifts old `(923338,-24063276)`, missing `(76896,-1918368)`, new cost-18 `(124512,-3517312)`; `K=-Q_0=38,000,400`; `β^4..β^20` including `β^18=-7,963,164,917/547,930,452,787,200` and `β^20=259,582,981,951/657,516,543,344,640,000`; Stokes ratio `Q_1/(2Q_0)=228,893,999/9,500,100`; leading lateral magnitude `76,000,800`; quadratic discriminant `-3,102,129,929,005,353,536`.

### New exact coefficients

| r | exact `Q_r` | sign |
|---:|---|---|
| 25 | `578340386328636510905464443878283450457/218898028105706503564532121600000` | `+` |
| 26 | `-5894804353297652770975117321299792580908887/2162712517684380255217577361408000000` | `-` |
| 27 | `109076197958983655696622336510387549672019241/38928825318318844593916392505344000000` | `+` |
| 28 | `-715367154609401472976693062397744905436723903/249144482037240605401064912034201600000` | `-` |

All four are nonzero, their signs continue `sgn(Q_r)=(-1)^(r+1)`, and the Stokes coefficients `s_r=(-1)^r r!Q_r/2^r` satisfy `s_r<0` for `15<=r<=28`; the Descartes sign-variation count of `P_N` is 14 for `N=15..28`.

## 2. Exact Sturm classification of truncated Stokes prefactors

The Stokes prefactor coefficients are `s_r=(-1)^r r! Q_r/2^r`, and the Sturm analysis concerns `P_N(x)=sum_{r=0}^N s_r x^r`. (A previously printed lateral-jump formula omits an overall `1/π` relative to the `(1/π)[Q_0-(Q_1/2)β^{-1}+...]` convention; root counts and sign classification are invariant under this constant factor, and no jump-normalization claim is made here.) Writing `x=1/β`, the order-`N` prefactor is `P_N(x)=sum_{r=0}^N s_r x^r`. Exact rational Sturm chains (primitive signed remainders, `V(0+)-V(+∞)`), with exact gcd squarefreeness checks and Descartes consistency, give:

| truncation order `N` | squarefree | positive roots of `P_N` | consequence on `(0,∞)` |
|---|---:|---:|---|
| odd `N in {1,3,5,7,9,11,13}` | yes | 1 (simple) | one sign flip at `x_N in (0,1)`; exact rational bracket width `<2^-100` |
| even `N in {2,4,...,28}` | yes | 0 | `P_N(x)<0` for all `x>0` (all `β>0`) |
| odd `N in {15,17,19,21,23,25,27}` | yes | 0 | `P_N(x)<0` for all `x>0` (all `β>0`) |

The positive roots in `β=1/x` are `β_1=228,893,999/9,500,100=24.093851538405...` (exact), `14.667061082654...` (`N=3`), `10.384810396798...` (`N=5`), `7.900885448444...` (`N=7`), `6.256612258889...` (`N=9`), `5.066183174930...` (`N=11`), and `4.079620478785...` (`N=13`); brackets are disjoint and ordered. New orders `N=25..28` have zero positive roots, so the truncated prefactor remains strictly negative for all `β>0` at these orders (stronger than any large-`β` dominance bound).

## 3. Certified interval for `π` and `c_*=3π²/11`

Using the Machin identity `π=16 arctan(1/5)-4 arctan(1/239)` and exact rational alternating-series bounds (24 terms), the engine certifies `π_lo<π<π_hi` with `π_hi-π_lo<10^-20`, and `c_lo=3π_lo²/11 < 3π²/11 < 3π_hi²/11=c_hi` with both endpoints equal to `2.691710291206...`. In particular `c_lo>2.69`, `c_hi<2.70`, and `c_lo-2>0.6917>0`, giving a certified rational proof that `t=2<c_*`.

## 4. Finite legal-torus exclusion testbed

For the `L^4` cubical torus with `L=2,3,4`, exact distinct-cell enumeration gives:

| L | distinct plaquettes | distinct 3-cubes | cube boundary faces | plaquette 3-cube incidence |
|---:|---:|---:|---:|---:|
| 2 | 24 | 8 | 6 distinct | 2 (even) |
| 3 | 486 | 324 | 6 distinct | 4 (even) |
| 4 | 1536 | 1024 | 6 distinct | 4 (even) |

Each 3-cube boundary has six distinct plaquettes and every plaquette lies in an even number of cubes. Multiplicatively continuing the cube boundary signs shows that a single `-I` plaquette cannot have all cube parities even; hence every closed `Z_2` 2-cochain has weight 0 or at least 2, and all-central real critical configurations on these tori have action `0` or `>=4` (each `-I` plaquette contributes action 2). At the legal side `L=8`, the lifted `(2,2,1,1)` action floor is `2·8·8=128` and the constant-link non-flat action floor is `2·8^4=8192`, both strictly greater than 2.

## 5. Deterministic checks and corruption controls

Two standard-library scripts produce deterministic logs and a machine-readable JSON certificate: the jet/Sturm/interval engine ends with `SUMMARY PASS=211 FAIL=0`, and the legal-torus testbed ends with `SUMMARY PASS=24 FAIL=0`. Fifteen mutations/negative controls are all detected: dropping, sign-flipping, tiny-scaling, or swapping monomial amplitudes; the erroneous printed sign convention `(-1)^ν`; an unscaled Stokes coefficient; flipped `Q_15`; tampered `P_2` constant; flipped leading coefficient of `P_24`; a corrupted root bracket; `+1` tampering of a group sum; the stale old-support constant `Q_0=-32,035,216`; omission of the new cost-18 sector; `β^18+1`; and a flipped `s_0` in `P_2`. An initial control that inadvertently built a cubic instead of the quadratic `P_2` was corrected to the true quadratic coefficients; with `s_0` flipped, its discriminant is positive and its root product negative, so exact Sturm count changes from 0 to 1. No mathematical coefficient or Sturm claim changed; the final logs have zero failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
