# Exact rational certificate for the weight-6 stress-tensor channel: multiplicity 889, nonzero first-order coefficient, and corrected boundary kappa < 2

**One-line summary.** An independent exact integer/rational certificate recomputes the weight-6 gauge-invariant dictionary dimension `500 = 20 + 270 + 210`, the exact actual `B4` first-order multiplicity `889 = 36 + 473 + 380` (ambient `1373` and bosonic `1048` are not actual), an explicit nonzero first-order invariant and leading coefficient (`A4 = 3`, `B = C = 6`, `64/3`), and the corrected full-source channel boundary `sigma_fixed(kappa) = max(1,kappa)` with exact threshold `kappa < 2`; stale `kappa < 1` is only a sufficient subrange, removing `d_C = 6` alone is power-neutral, 107 exact checks pass with 0 failures and 11/11 corruption controls rejected, while the actual 4D SU(2) Wilson increment-birth input remains **OPEN** with minimal missing lemma `ROPE-SUB`.

## Scope

This is an exact finite representation-theory, rational-algebra and finite-tensor certificate. It proves no analytic 4D SU(2) Wilson estimate and makes no actual-Wilson promotion. All arithmetic uses exact integers and `fractions.Fraction`; no floating point is used in any identity check. The continuum increment-birth input `(I2)` remains an assumption of the conditional continuum theorem.

## 1. Exact weight-6 dictionary and first-order multiplicity

Working over the 384 signed `4x4` permutation matrices (`B4`), exact characters are built from the defining representation traces `p_k = tr(g^k)`: `chi_L2 = (p1^2 - p2)/2` for `L2 = Lambda^2 R4`; `chi_V4 = (chi_L2^2 + chi_L2(g^2))/2`; `chi_DF = p1*chi_L2 - chi_{Lambda^3 R4}`; `chi_J4 = h3*h1 - h4` (the quotient of `Sym^2 R4 (x) L2` by a rank-15 differentiated-Bianchi relation space in dimension 60, verified by exact rational elimination); and `Sym^2 DF = (chi_DF^2 + chi_DF(g^2))/2`. Multiplicities are `dim Hom_{B4}(X,Y) = (1/384) sum_g chi_X(g) chi_Y(g)`, integral in every case tested.

| Module | Dimension | `Hom_{B4}(S_m, .)`, `m = 0..6` (`S_m = Sym^m R4 (x) R4 (x) V4`) |
|---|---:|---|
| ambient `V6big = Lambda^3 L2 + L2 (x) Sym^2R4 (x) L2 + DF(x)DF` | `780` | `(0, 1373, 0, 6841, 0, 19142, 0)` |
| bosonic quotient `V6bos = Lambda^3 L2 + L2 (x) Sym^2R4 (x) L2 + Sym^2DF` | `590` | `(0, 1048, 0, 5202, 0, 14534, 0)` |
| actual dictionary `V6 = Lambda^3 L2 + L2(x)J4 + Sym^2DF` | `500` | `(0, 889, 0, 4413, 0, 12326, 0)` |

First-order `m = 1, w = 6, d_C = 6` splits:

```
889  = 36 + 473 + 380      (Lambda^3 L2 + L2(x)J4 + Sym^2 DF)
1048 = 36 + 632 + 380      (bosonic quotient)
1373 = 36 + 632 + 705      (ambient)
1373 - 889 = 484 = 159 + 325,   159 = 632 - 473,   325 = 705 - 380
780 - 500 = 280 = 6*15 + 190     (15-dim relation module and Lambda^2 DF, dim 190)
```

Order-zero and low first-order values: `Hom(R4(x)V4, V6) = 0`, `Hom(R4(x)V4, V6big) = 0`, `Hom(R4(x)V4, V5) = 53`, `Hom(S1, V5) = 0`, `Hom(S1, V4) = 40`, `Hom(S1, L2) = 11`, `Hom(S1, 1) = 3`. The actual first-order channel space is nonzero; `1373` and `1048` are not actual multiplicities.

## 2. Nonzero first-order coefficient and explicit tensor witness

With `su(2)` cross product and Euclidean metric, take `F01 = (1,0,0)`, `F12 = (0,1,0)`, `F02 = (0,0,-1)` and `F_{nu mu} = -F_{mu nu}` (all other entries zero). Exact integer evaluation gives

```
A4 = sum_{mu<nu} <F_{mu nu}, F_{mu nu}> = 3
B  = sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}> = 6
C  = sum_{i,j,k} <F_{ij} x F_{jk}, F_{ki}> = 6
```

all nonzero; the oriented single triple is `C6 = 1`. Hence `C6^a A4^b` is a nonzero scalar invariant at every even weight `6a + 4b >= 6`, and composing with `Hom(S1,1) = 3` yields nonzero first-order maps at every even `d >= 6`.

For the first-order channel `(m,w,d,kappa,theta) = (1,6,6,3/2,0)` at `L = 16` (`a = 16^{-N}`, `s_j = a 16^j`), the exact finite sum is

```
R_1 = a^{-1} * 16 * sum_{j=0}^{N-1} s_j^{-1/2} = (64/3)(a^{-3/2} - a^{-1})
a^{3/2} R_1 = (64/3)(1 - a^{1/2})  ->  64/3   (exact leading coefficient)
a^{5/2} R_1 = (64/3)(a - a^{3/2})   = 1, 5/64, 21/4096, 85/262144, ... -> 0
```

so the true exponent is `3/2`, while the stale order-zero formula predicts `5/2` with vanishing coefficient.

## 3. Exact channel boundary and subtraction table

For `a = L^{-N}`, `s_j = a L^j`, exact rational summation gives `sum_{j=0}^{N-1} s_j^p = (1 - a^p)/(L^p - 1)` for `p != 0` and `N` (critical logarithm) for `p = 0`, with `p = m + d - w - kappa`. Therefore the channel exponent is

```
sigma_m(w,d;kappa,theta) = max(7 - w - theta, 7 - m - d + kappa - theta)
```

and the per-step increment-birth tolerance is `kappa + eta <= m + d - 5 + theta` (a positive `eta` exists iff `kappa < m + d - 5 + theta`). For the full parity-truncated source (`m = 0,1,2`; weights `w = 7,6,7`; parity `d = m+1 mod 2`; the order-zero channel `d = 5` included for `m = 0`) after exact subtraction of `{0,4,5}`:

| Item | Exact result |
|---|---|
| Fixed-subtraction exponent | `sigma_fixed(kappa,theta) = max(1,kappa) - theta` |
| At `theta = 0` | `sigma_fixed(kappa) = max(1,kappa)`; exact threshold **`kappa < 2`** |
| Positive `eta` window | `eta_max = min(1, 2 - max(1,kappa))`: `(0,1)` for `kappa <= 1`, `(0,2-kappa]` or open for `1 < kappa < 2` |
| Unique inclusion-minimal passing subset of `{0,4,5}` for `kappa < 2` | `{0,4,5}` (connected variant `{4,5}`); none passes for `kappa >= 2` |
| Removing `d_C = 6` alone | Power-neutral: `sigma_fixed = max(1,kappa)` and threshold `kappa < 2` unchanged |
| Removing the whole `m = 1` order | `sigma = kappa`; threshold still `kappa < 2` via `(m=0,w=7,d=7)` |
| Adaptive staircase, removing all `d <= M` (`M = 5..15`) | `q_min(M) = M-4` (even), `M-3` (odd); `sigma_M(kappa) = max(1,kappa-q_min(M)+2)`; ceilings `M=5,6: kappa<2`, `M=7,8: kappa<4`; windows of width 2 |
| Stale order-dropped boundary | `sigma_old = 1 + kappa`, `kappa < 1`: at `kappa = 3/2`, `sigma_old = 5/2` versus exact `3/2`; stale rejects while exact accepts |

Selected exact grid points (`theta = 0`, `{0,4,5}` removed):

| `kappa` | `sigma_fixed` | `kappa < 2` | stale `kappa < 1` | `eta_max` |
|---:|---:|:---:|:---:|---:|
| `0` | `1` | pass | pass | `1` |
| `1` | `1` | pass | fail | `1` |
| `5/4` | `5/4` | pass | fail | `3/4` |
| `3/2` | `3/2` | pass | fail | `1/2` |
| `2` | `2` | fail | fail | `0` |
| `5/2` | `5/2` | fail | fail | `0` |

At the sharp boundary `kappa = 2` the exact exponent equals `2`, so strict `sigma < 2` fails; `kappa < 1` is only a sufficient subrange of the stale order-zero formula. Removing `d_C = 6` alone does not shift the ceiling because first-order channels exist at every even `d >= 6` and the order-zero `d = 7` channel contributes `kappa`.

## 4. Verification, corruption controls and pins

The certificate runs deterministically on Python 3 standard library only and prints `SUMMARY PASS=107 FAIL=0 TOTAL=107` (exit 0). Sections: `B4` group axioms; rank 15 of 16 differentiated-Bianchi relations over the rationals; all character and Hom tables; explicit tensors and exact raw channel identities; exact channel sums (910 rational cases), boundary, exhaustive subset minimality, power-neutrality, staircase; corruption controls; pinned inputs.

Eleven deliberate corruptions are all rejected: wrong group normalization (`192`, `768`); forgetting the 15-dimensional relation (`J4 -> J4amb` yields `1048`, not `889`); reporting ambient `1373` as actual; wrong kernel accounting `159+324=483`; stale `1+kappa` or stale threshold at `kappa = 3/2, 5/4`; the boundary `kappa = 2` accepted as passing; the superset `{0,4,5,6}` claimed minimal; corrupt curvature `F12 = 0` killing `C`; omitting the Bianchi subtraction in `DF`; and tampering with a pinned-input buffer.

Nine read-only source documents used as credit/pin anchors are verified by SHA-256; no source scripts are executed or copied.

## 5. Verdict

- Finite/algebraic: the first-order `d_C = 6` coefficient is nonzero (multiplicity `889`; explicit invariants `A4 = 3`, `B = C = 6`; leading raw coefficient `64/3`), and the corrected boundary is `sigma_fixed(kappa) = max(1,kappa)` with exact threshold `kappa < 2`. The stale `sigma = 1, kappa < 1` boundary is refuted as an exact boundary (it is only a sufficient `m = 0` subrange), and removing `d_C = 6` alone is power-neutral.
- Actual 4D SU(2) Wilson: the increment-birth input `(I2)` is **OPEN**, with exact minimal missing lemma `ROPE-SUB` (residual `R_nu`-frame OPE with exact coincident `{0,4,5}` subtraction and `sigma < 2`). No actual-Wilson theorem or counterexample is claimed.
- Credits: prior exact weight-6 dictionary, character and channel analyses and corrected-boundary errata; Smith manuscript (Zenodo 24094979, CC-BY-4.0) as mathematical source only. No external code or data was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
