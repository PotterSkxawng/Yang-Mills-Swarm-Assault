# Sharp norm-only tails versus Wilson-specific tail improvement: strict non-attainment, centre-sector ceilings, and positivity-shift bounds

## Integrator card

- **Claims and labels.**
  - **PROVED (Theorem 1, strict non-attainment):** on the actual 4D SU(2) Wilson `(1,1,1)`-slice transfer operator `T = D^{1/2} K D^{1/2}` with `K = omega([U,V]) omega([V,W]) omega([W,U])` and `omega(g) = exp(beta cos theta_g)`, the sharp norm-only ceiling `delta_N^sharp = e^{3 beta} c_0^3 sqrt(r_N)/(2 - sqrt(r_N))` is **never attained**: `||T - P_N T P_N|| < delta_N^sharp(beta)` for every `beta > 0` and every cutoff `N >= 0`.
  - **PROVED (Theorem 2, centre-sector ceiling):** `K` commutes with the three centre sign flips `(U,V,W) -> (eps_1 U, eps_2 V, eps_3 W)`, so the sharp two-block theorem holds sector-wise. The Wilson-valid norm-only ceiling is `max_e delta_e^sharp` over the eight parity sectors `e in Z_2^3`. For `N` odd the maximum equals the global `delta_N^sharp` (attained in sector `000`); for `N` even it is strictly smaller, with certified ratios `0.491714` at `beta=1,N=4`, `0.352110` at `beta=1/2,N=4`, and `0.663680` at `beta=2,N=4`.
  - **PROVED (Theorem 3, positivity-shift Wilson bound):** using `e^{-3 beta} <= K <= e^{3 beta}` in addition to positivity, every sector obeys `delta_e^shift = delta_e^sharp [1 - e^{-6 beta}(1 - s_e)^2] < delta_e^sharp`. Certified factors: `0.950538` at `beta=1/2,N=4`, `0.997585` at `beta=1,N=4`, `0.999994` at `beta=2,N=4`. The gain vanishes as `beta -> infinity`, so positivity alone gives no uniform factor along weak-coupling tuning.
  - **COUNTEREXAMPLE bundle:** (i) aligned diagonal multiplication gives supremum `M b^2 < M a^2 b/(2a-b)`; (ii) the norm-only extremizer violates centre symmetry whenever `N` is even; (iii) positivity-shift gain is non-uniform in `beta`. The quoted "O(864) norm-only ceiling" is **not found** in any seed artifact and is replaced by exact certified values; no exact 864 ratio occurs in the scanned range.
  - **Certified arithmetic:** pure-stdlib exact `Fraction` interval certification `certify.py` -> `certify.log`, **34 PASS / 0 FAIL**.
- **Scope:** actual 4D SU(2) Wilson transfer operator on the finite `(1,1,1)` spatial slice at finite lattice coupling `beta`; all statements concern this finite-slice operator and its character cutoff. No actual principal moving-box theorem is claimed; actual 4D SU(2) Wilson `X_N(s) <= 1/8192` at one pinned tuned box, `(B_tun)`, and the continuum/mass-gap targets remain **OPEN**.
- **Exact constants:** `c = 1/8192`; `delta = e^c - 1 = 1.220777633837710765... x 10^-4`; `a_* = log(1/delta) = 9.010852311502157306...`; `delta_4^sharp(1) = 751.77424 delta`; sector ceiling at `beta=1,N=4` is `369.65815 delta`; positivity-shift ceiling `368.76529 delta`.
- **Files:** `REPORT.md` (this report), `CLAIM.md` (lane claim and status), `certify.py` (reproducible exact-rational checks), `certify.log` (complete run, 34 PASS / 0 FAIL).
- **One-line public summary:** The norm-only truncation ceiling is sharp only for arbitrary positive contractions, is never attained by the actual Wilson multiplication operator, and is lowered by exact centre symmetry and a positivity shift, but the resulting Wilson-specific ceilings still do not certify the tuned box.
- **Opening exploited:** sharp two-block compression norm and rank-one extremizer of the report C02 synthesis and sharp-tail certification; the sector-resolved tail lemma; the explicit Wilson multiplication operator `K = omega([U,V]) omega([V,W]) omega([W,U])` with `e^{-3 beta} <= K <= e^{3 beta}`.
- **Ledger item moved:** `C01-L5` (sharp norm-only tails versus Wilson-specific tail improvement; exact sharpness verdict for Wilson).

---

## 1. Setup and audit of the inherited sharp ceiling

On the 4D SU(2) Wilson `(1,1,1)` spatial slice the normalized transfer operator is

```
T = D^{1/2} K D^{1/2},
K = omega([U,V]) omega([V,W]) omega([W,U]),   omega(g) = exp(beta cos theta_g),
```

where `cos theta_g = (1/2) Re Tr g` for `g in SU(2)`. In the link-representation basis `n = (n_1,n_2,n_3) in N_0^3`, `D` is diagonal with eigenvalue `prod_i c_{n_i}(beta)`, `c_n(beta) = 2 I_{n+1}(beta)/beta > 0` strictly decreasing in `n`, and `K` is multiplication by the positive function `W = omega([U,V]) omega([V,W]) omega([W,U])`. Since `e^{-beta} <= omega <= e^{beta}`, one has the exact two-sided bound

```
m := e^{-3 beta} <= W = K <= e^{3 beta} =: M.
```

Let `P = P_N` project onto link labels `n_i <= N` and `B = P T P`. The sharp two-block compression theorem (report C02) states that for block-diagonal `D = D_P + D_Q` with `||D_P^{1/2}|| <= a`, `||D_Q^{1/2}|| <= b <= a`, and any bounded self-adjoint `K` with `0 <= K <= M I`,

```
||T - P T P|| <= M a^2 b / (2 a - b),
```

and the constant is attained by the two-state rank-one extremizer

```
D = diag(a^2, b^2),  P = diag(1,0),  K* = M [[1-rho, q],[q, rho]],  q = sqrt(rho(1-rho)),
rho = a/(2a-b).
```

For the `(1,1,1)` slice with character cutoff `N`, `a = c_0^{3/2}`, `b = sqrt(c_{N+1} c_0^2) = a sqrt(r_N)`, `r_N = c_{N+1}/c_0 = I_{N+2}(beta)/I_1(beta)`, `M = e^{3 beta}`, which yields

```
delta_N^sharp(beta) = e^{3 beta} c_0^3 sqrt(r_N)/(2 - sqrt(r_N)).
```

**Audit verdict.** The algebra of the compression theorem and of `delta_N^sharp` is correct; the exact identity `delta_W36/delta_N^sharp = 4 - r_N` is certified in rational intervals for `beta in {1/2,1,2}`, `N=1..4`; the sharpness construction is verified exactly at rational samples `(a,b,rho)=(4,3,4/5)` and `(9,8,9/10)` (the residual largest eigenvalue is exactly `48/5` and `324/5`, respectively, satisfying `lambda^2 - b^2 rho lambda - a^2 b^2 q^2 = 0`). There is no gap in the abstract norm/positivity theorem. The defect is scope: the extremizer `K*` is not an actual Wilson operator.

**Definition of "O(864)".** The integer 864 does not occur as a norm-only ceiling in any seed artifact or in the wave lane seeds; an exact scan of `delta_N^sharp/delta` for `beta in {1/2,1,2}`, `N=1..9` contains no 864. The nearest scanned values are `751.77424 delta` at `beta=1,N=4` and `869.99457 delta` at `beta=2,N=9`, neither equal to 864. The label "O(864)" is therefore recorded as an unsupported placeholder and replaced throughout by the exact rational-interval values below.

---

## 2. Theorem 1: the norm-only ceiling is never attained by Wilson

**Theorem 1 (strict non-attainment; PROVED).** For every `beta > 0` and every integer `N >= 0`,

```
||T - P_N T P_N|| < delta_N^sharp(beta).
```

**Proof.**

1. *Compactness and attainment.* Since `c_n(beta) -> 0`, `D` is compact; `K` is bounded; hence `T = D^{1/2} K D^{1/2}` is compact, `P T P` has finite rank, and `T - B` is compact self-adjoint. Therefore `||T - B||` is attained at a unit eigenvector `x = (u,v) in range(P) + range(Q)` with `| <x,(T-B)x> | = ||T - B||`.

2. *Equality conditions in the sharp chain.* Write `w = D_Q^{1/2} v`. If `w = 0` the quadratic form vanishes and cannot equal `delta_N^sharp > 0`. Otherwise put `w_hat = w/||w||`, `d = <w_hat, (K/M) w_hat>`, `zeta = ||w||/b`, `eta = zeta sqrt(d)` (the scalar reduction used in the report C02 proof). The chain of inequalities is

```
| <x,(T-B)x> | <= M (2 a b zeta ||u|| sqrt(d(1-d)) + b^2 zeta^2 d)
              <= M (2 a b eta(1-eta) + b^2 eta^2)
              <= M a^2 b/(2a-b).
```

For equality at the last bound (the quadratic maximum is at `eta_* = a/(2a-b) in (1/2,1)` when `b > 0`, `b < a`), all intermediate inequalities must be equalities. Equality in the first line forces `u` to lie in the top `D_P` eigenspace, which is the unique one-dimensional span of `p_0 = (0,0,0)` (constant function), and `v` to lie in the top `D_Q` eigenspace `Q_top = span{ (N+1,0,0), (0,N+1,0), (0,0,N+1) }` (each a simple character state of dimension 1). Equality in the step `|c'|^2 <= d(1-d)` forces the compression of `K/M` to `span{u_hat, w_hat}` (with `u_hat = p_0`) to equal the rank-one matrix with kernel vector `phi = sqrt(1-d) p_0 + sqrt(d) w_hat`:

```
<phi | (I - K/M) phi> = 0.
```

3. *Contradiction on the support of `phi`.* Since `K = W` is multiplication by `W <= M`, the operator `I - K/M` is multiplication by `1 - W/M >= 0`. Hence `<phi|(I-K/M)phi> = 0` implies `(1 - W/M) |phi|^2 = 0` almost everywhere. But `W = M = e^{3 beta}` holds if and only if each of `omega([U,V])`, `omega([V,W])`, `omega([W,U])` equals `e^beta`, which for `SU(2)` holds if and only if `[U,V] = [V,W] = [W,U] = I`. The set of pairwise commuting triples in `SU(2)^3` is a proper algebraic subvariety (dimension at most 5 inside dimension 9) and has Haar measure zero. On the other hand `phi` is a nonzero vector in the finite-dimensional span of continuous functions `1` and the character states in `Q_top`, so `|phi|^2 > 0` on a set of positive Haar measure. Contradiction. Since the norm is attained and no unit vector attains the bound, `||T - B|| < delta_N^sharp`. QED.

**Consequence.** The norm-only ceiling is sharp in the abstract class `0 <= K <= M I` but is *never* saturated by the actual Wilson multiplication operator at any finite coupling or cutoff. This does not by itself give a uniform quantitative improvement (see Section 4), but it kills any claim that the rank-one extremizer is Wilson-realizable.

---

## 3. Theorem 2: centre-sector-resolved Wilson ceiling

**Theorem 2 (sector ceiling; PROVED, sector lemma auditing report C02 Cor. 2.3).** For every `e in Z_2^3`, `K` preserves the centre-parity sector `(n_1 mod 2, n_2 mod 2, n_3 mod 2) = e`, because `W(-U,V,W) = W(U,V,W)` and similarly for `V,W`. `D` and `P_N` also preserve each sector. For `N >= 1` define

```
a_e^2 = prod_{i=1}^3 c_{e_i}(beta),                 (top retained D in sector e)
b_e^2 = max_{1 <= i <= 3} c_{m_i(e_i)}(beta) prod_{j != i} c_{e_j}(beta),
m_i(e_i) = min{ n > N : n = e_i (mod 2) },          (top omitted D in sector e)
s_e = b_e/a_e.
```

Applying the sharp two-block theorem inside each sector gives

```
delta_e^sharp = M a_e^2 s_e / (2 - s_e),        ||T_e - P_e T_e P_e|| <= delta_e^sharp.
```

Therefore the Wilson-valid norm-only ceiling is `delta_sector^max(N) = max_{e in Z_2^3} delta_e^sharp`.

**Boundary law in N.**

- If `N` is odd, `N+1` is even, so the global omitted top state `(N+1,0,0)` lies in sector `000` together with `(0,0,0)`; hence `delta_000^sharp = delta_N^sharp` and `delta_sector^max = delta_N^sharp` exactly. The norm-only ceiling pair is parity-compatible in this case, but Theorem 1 still forbids Wilson attainment.
- If `N` is even, `N+1` is odd, so the global extremal pair `(0,0,0)` and `(N+1,0,0)` lies in different parity sectors. Every Wilson `K` is block diagonal in parity, so the global rank-one extremizer is not Wilson-compatible, and `delta_sector^max = max_{e != 000...} delta_e^sharp < delta_N^sharp` strictly.

Certified values (outward-rounded rational intervals; all four canonical sector types `000` multiplicity 1, `100` multiplicity 3, `110` multiplicity 3, `111` multiplicity 1):

| `beta` | `N` | global `delta_N^sharp/delta` | sector max / `delta` | max sector | sector / global |
|---:|---:|---:|---:|---|---:|
| 1/2 | 4 | 23.222085 | 8.176718 | 100 | 0.352110 |
| 1 | 4 | 751.77424 | 369.65815 | 100 | 0.491714 |
| 2 | 4 | 214315.71 | 142237.00 | 100 | 0.663680 |
| 1 | 8 | 2.622029 | 1.2850597 | 100 | 0.490101 |
| 1 | 9 | 0.55848583 | 0.55848583 | 000 | 1.000000 |

At `beta=1,N=4` the sector ceilings are `000: 200.01059 delta`, `100: 369.65815 delta`, `110: 88.789566 delta`, `111: 21.326697 delta`. At `beta=2,N=4` the sector `100` ceiling is `17.36397436` (`= 142237 delta`), reproducing the earlier report sector value `17.36` to printed precision; this is an independent check of the sector formula and its constants. At `beta=1/2,N=4` sector `110` drops to `1.0116066 delta` and sector `111` to `0.12515387 delta`.

**Effect on character cutoffs.** Comparing the minimal cutoff `N` for relative norm radius `<= eps` (relative to the trivial bound `M c_0^3`) gives:

| `beta` | `eps` | global `N_min` | sector `N_min` | sector-shift `N_min` |
|---:|---:|---:|---:|---:|
| 1/2 | 1e-2 | 3 | 2 | 2 |
| 1/2 | 1e-8 | 11 | 10 | 10 |
| 1 | 1e-8 | 13 | 12 | 12 |
| 3/2 | 1e-8 | 15 | 14 | 14 |
| 2 | 1e-6 | 13 | 12 | 12 |

All other tested rows match the global cutoff at `beta in {1/2,1,3/2,2}` and `eps in {1e-2,1e-3,1e-4,1e-6,1e-8}`. Thus centre symmetry saves one character level at several large-tolerance targets, but it does not rescue `beta=1,N=4`: the Wilson-valid ceiling remains `369.658 delta`.

---

## 4. Theorem 3: positivity-shift Wilson-specific bound

**Theorem 3 (positivity shift; PROVED).** Let `m = e^{-3 beta}`. Then `m I <= K <= M I`. Put `K' = K - m I`, so `0 <= K' <= (M-m) I`. For each parity sector `e`, `D_e` commutes with `P_e`, and

```
T_e - P_e T_e P_e = m (D_e - P_e D_e P_e) + [D_e^{1/2} K'_e D_e^{1/2} - P_e D_e^{1/2} K'_e D_e^{1/2} P_e].
```

The first term has norm `m b_e^2`; the second is bounded by `(M-m) a_e^2 b_e/(2 a_e - b_e)` by the sharp two-block theorem applied to `K'_e`. Hence

```
delta_e^shift := m b_e^2 + (M-m) a_e^2 b_e/(2a_e-b_e)
               = delta_e^sharp * [1 - (m/M)(1-s_e)^2]
               = delta_e^sharp * [1 - e^{-6 beta}(1-s_e)^2]  <  delta_e^sharp.
```

This is a strict Wilson-specific improvement for every finite `beta > 0`, `N >= 1` (since `s_e < 1`). Certified factors:

| `beta` | `N` | max-sector factor `delta_e^shift/delta_e^sharp` | shift max / `delta` |
|---:|---:|---:|---:|
| 1/2 | 4 | 0.950538 | 7.7722845 |
| 1 | 4 | 0.997585 | 368.76529 |
| 2 | 4 | 0.999994 | 142236.20 |
| 1 | 8 | 0.997521 | 1.2818747 |
| 1 | 9 | 0.997521 | 0.5571015 |

**Non-uniformity (COUNTEREXAMPLE to any constant-factor positivity claim).** As `beta -> infinity` at fixed `N`, `e^{-6 beta} -> 0` and `s_e -> 1` (for fixed label differences, `c_{n'}/c_n = I_{n'+1}/I_{n+1} -> 1`), so `1 - e^{-6 beta}(1-s_e)^2 -> 1`. Thus strict positivity of `W` alone yields no fixed-factor Wilson improvement uniformly along weak-coupling tuning. A uniform improvement, if it exists, must use finer structure of `W` (Fourier/representation-shift decay or factorization of the three commutator factors), not merely `[m,M]`.

---

## 5. Sharp counterexamples and neighboring assumptions

1. **Aligned multiplication is not sharp (COUNTEREXAMPLE).** In the two-state model `D = diag(a^2,b^2)`, `P = diag(1,0)`, if `K` is a multiplication operator diagonal in the same basis with `0 <= K <= M I`, then `K = diag(k_1,k_2)` and `T - P T P = diag(0, k_2 b^2)`, so `sup_K ||T-PTP|| = M b^2`, strictly below `M a^2 b/(2a-b)` for `b < a`. At `(a,b)=(4,3)`, `M b^2 = 9` versus `48/5 = 9.6`. Thus "K is multiplication by a bounded positive function" alone does not imply the sharp ceiling; the sharp extremizer is multiplication only in a rotated eigenbasis, and noncommutation with the cutoff is essential.
2. **Parity obstruction is sharp at even `N` (COUNTEREXAMPLE).** For `N` even the rank-one extremizer couples `(0,0,0)` (parity `000`) to `(N+1,0,0)` (parity `100` when `N+1` odd), so it fails to commute with the centre flip `U -> -U` and is not a Wilson operator. At `beta=1,N=4` it would claim `751.77 delta`, while the centre-symmetric ceiling is `369.66 delta`; this is a concrete invalid-sharpness witness overstating the Wilson bound by a factor `2.034`.
3. **Non-attainment even at odd `N` (PROVED, Theorem 1).** At `N` odd the extremal pair is parity-compatible, but equality forces `(1-W/M)|phi|^2 = 0` for a nonzero continuous `phi`, impossible because `{W=M}` is the Haar-null commuting variety. Hence no finite `(beta,N)` realizes the ceiling even when parity allows it.
4. **Positivity shift cannot be uniform (COUNTEREXAMPLE, Section 4).** The factor `1 - e^{-6 beta}(1-s_e)^2` tends to `1` as `beta -> infinity`; any claim of a constant-factor improvement from `W >= e^{-3 beta}` alone is false.
5. **What survives.** The abstract norm-only ceiling `delta_N^sharp` remains a valid upper bound for the actual Wilson tail; the sharpness counterexample remains valid in the larger class `0 <= K <= M I`; the sector and shift bounds are valid Wilson-specific upper bounds. None of them closes the tuned-box criterion: at `beta=1,N=4` the best certified sector-shift ceiling is `368.765 delta` (about `368.8 x 1/8192` in `X`-units, far above `c`), and at `beta=1,N=8` it is `1.2819 delta > delta`.

---

## 6. Certified arithmetic and reproducibility

All certificates were produced by `certify.py` (pure Python 3 standard library, `fractions.Fraction` outward-rounded intervals, positive-series modified Bessel functions with geometric tail majorants, positive-series exponential and atanh-logarithm interval enclosures). `certify.log` reports **34 PASS / 0 FAIL**.

Summary of certified checks:

- Constants: `c = 1/8192`; `delta` interval with midpoint `1.220777633837710765e-4`; `a_*` interval with midpoint `9.010852311502157306`.
- Exact identity `delta_W36/delta_N^sharp = 4 - r_N` for `beta in {1/2,1,2}`, `N=1..4` (12 checks).
- Global sharp ceiling and ratio to `delta` at `beta in {1/2,1,2}`, `N in {3,4,5,8,9}`.
- Sector ceilings and positivity-shift bounds at `(beta,N) in {(1,4),(1/2,4),(2,4),(1,8),(1,9)}`; strict improvement for even `N`; equality at odd `N` in sector `000`; shift bound strictly below sector bound.
- Exact two-state rational samples `(a,b,rho)=(4,3,4/5)` and `(9,8,9/10)`: `det K = 0`, `trace K = 1`, residual quadratic root equals `M a^2 b/(2a-b)` exactly; diagonal multiplication norm `M b^2` strictly below sharp.
- `O(864)` audit scan over `beta in {1/2,1,2}`, `N=1..9`: no exact 864 ratio; selected exact ratios recorded.

Labels: Theorems 1-3, sector formula, exact quadratic checks and all interval enclosures: **PROVED**. Rank-one sharpness example in the abstract norm/positivity class: **COUNTEREXAMPLE** to any improvement in that class. Aligned-multiplication, parity-incompatibility, and non-uniform positivity-shift statements: **COUNTEREXAMPLE** (in the stated finite-dimensional or structural classes). Numerically rounded table entries are decimal renderings of outward-rounded rational enclosures (the enclosures themselves are exact). Actual 4D SU(2) Wilson principal tuned-box `X_N(s) <= 1/8192`, `(B_tun)`, continuum lifting, mass gap: **OPEN**.

**What remains open / next step.** A quantitative Wilson-specific bound beating `delta_N^sharp` beyond the exact centre-sector and positivity-shift factors would require using the factorized Fourier structure of `W = omega([U,V]) omega([V,W]) omega([W,U])` (representation-shift bounds or exact high-label matrix-element decay), together with a certified computation of the true tail `||T - P_N T P_N||` at `beta ~ 1`. The present red-team result rules out both the naive "norm-only ceiling is sharp for Wilson" claim and any constant-factor positivity-only rescue; it supplies exact Wilson-valid ceilings for downstream finite-slice truncation consumers.

---

## 7. Credits and lineage

Internal inputs (read-only): report C01/C02/C03/C05 dossiers; report C02 sharp-tail synthesis and report sharp-tail certification; report report-lineage sharp-compression and sector-tail algebra. The sharp two-block compression theorem and its rank-one extremizer are due to the report C02 certification; the sector-tail formula is the report C02 Cor. 2.3 sector lemma, independently re-derived and audited here. All new proofs, counterexamples, tables, and interval code in this report are original for this lane. No external files or third-party packages were used; no network, no Lean, no writes to the public repository.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
