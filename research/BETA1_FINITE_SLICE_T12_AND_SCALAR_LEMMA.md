# Unconditional finite-slice truncation bound at beta=1 and one-scalar reduction of the conditional T_cert=10 certificate

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite algebra + exact rational/fixed-point interval certificate): for the **full untruncated** 4D SU(2) Wilson transfer operator `T = D^{1/2} K D^{1/2}` on the fixed spatial `(1,1,1)` slice at `beta = 1`, with `c = 1/8192`, `delta = e^c - 1`, and `theta_T = sum_{j>=1}(lambda_j(T)/lambda_0(T))^T`, the certified inequality `theta_12 <= 6.94e-5 < delta` holds unconditionally (no stored floating spectrum, no block-entry interval input). Consequently `T_cert(1) <= 12` unconditionally, and `X_12 = log(1+theta_12) <= 1/8192`.
  2. `PROVED` (exact reduction): the stronger `T_cert(1) <= 10` follows unconditionally from the **single scalar** bound `lambda_max(T_(1,0,0)) <= 91/50 = 1.82` on one single-flux sector (equivalently on the top eigenvalue of the 100-dimensional single-flux even symmetry block; the three single-flux sectors are isospectral by axis-permutation symmetry). Under this hypothesis the certified upper bound is `theta_10 <= 1.19e-4 < delta`; all other sectors, all excited eigenvalues and all symmetry-block tails are already bounded unconditionally by exact rational constants.
  3. `OPEN` (minimal missing lemma): a rigorous upper bound `lambda_max(T_(1,0,0)) <= 1.82` (or any certified interval enclosure of that one top eigenvalue below the exact threshold `~1.826`). The coarse compression bound proved here gives `L_single = 2.0724`, so it does not close this last scalar. The stored double-precision quadrature top single-sector eigenvalue is about `1.78687 < 1.82` (comparison only, not a proof input).
  4. `PROVED` (auxiliary exact algebra): positive-block Schur/compression inequalities `C*C <= ||B|| E` and `lambda_k(T) <= lambda_k(P T P) + ||Q T Q||`; exact quaternion/sphere moment tables `m000` to `S'^5`, `m100` to `S'^5`, and pair/triple `N=1` states to `S'^3`; exact rational `N=1` tail constants `mu_e^(1), delta_e^(1)` at `beta=1`.
- **Scope:** fixed spatial `(1,1,1)` Wilson slice, pinned coupling `beta=1`, full transfer operator (the unconditional statement does not even need an `nmax` cutoff; it holds for the full operator). No moving principal tuned box, continuum, `(B_tun)`, `(FL_princ)`, `(P)`, Smith `E`, or mass-gap claim; those remain `OPEN`.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837711e-4`; `lambda_0(T) >= 5.046503494849`; `E_vac[e^{-2S'}] >= 0.173982257565`; `E_100[e^{-2S'}] <= 0.258237945072`; `Tr(P1 T P1)_single <= 1.799149817`; `Tr(P1 T P1)_pair <= 1.191220950`; `Tr(P1 T P1)_triple <= 0.706091338`; `mu_(000,100,110,111)^(1) <= 1.13775755, 0.273282223, 0.0656406747, 0.00810460909`; `delta_(000,100,110,111)^(1) <= 3.89448567, 1.38533015, 0.565360473, 0.153689664`; `L_single <= 2.072432040`, `L_pair <= 1.256861625`, `L_triple <= 0.714195947`; `theta_12 <= 6.942475688e-5`; scalar-reduction threshold `lambda_max(T_(1,0,0)) <= 1.82` gives `theta_10 <= 1.183553039e-4`.
- **Files:** `checks.py` (pure Python 3 stdlib, deterministic, no third-party packages, no floating-point proof inputs), `checks.log` (captured run, `ALL CHECKS PASS`), this `REPORT.md`.
- **One-line public summary:** exact rational moment/envelope bounds certify unconditionally that the beta=1 fixed `(1,1,1)` Wilson transfer slice satisfies the 1/8192 trace truncation criterion at order 12, and reduce the sharp order-10 certificate to a single scalar top-eigenvalue bound in the one-flux sector.
- **Opening exploited:** the prior symmetry-reduced beta=1 block/tail package and its conditional `T_cert(1)=10` on stored quadrature eigenvalues; the prior exact quaternion/sphere-moment engine and polynomial-envelope technique; the positive-block PSD-index compression lemma; exact rational `N=1` tail enumeration.
- **Ledger item moved:** Campaign C01 ledger item C01-L4 (finite 4D Wilson symmetry-reduced truncation with certified bounds at beta~1): upgrades the certified finite-slice truncation frontier from `PROVED-CONDITIONAL` at order 10 to **unconditional order 12**, and strictly reduces the order-10 missing lemma from interval enclosures of all ten symmetry-reduced four-sector blocks to **one scalar top-eigenvalue bound**, `lambda_max(T_(1,0,0)) <= 1.82`, with every other sector/tail bounded exactly.

---

## 1. Opening to result to ledger change

The prior finite-slice record had exact symmetry-block dimensions, exact rational beta=1 block tail constants and a `PROVED-CONDITIONAL` PSD-index certificate `theta_10 < delta` depending on ten symmetry-reduced blocks of `P_4 T P_4` (or stored double-precision quadrature eigenvalues). The missing lemma was interval certification of block entries or block eigenvalues at beta=1. No unconditional finite-slice `T_cert` existed.

This work combines three compatible ingredients that were not previously joined:

1. the positive-block Schur bound and PSD-index compression lemma with a **rank-one/one-link** projection `P_1` (`n_i <= 1`), whose block traces are scalar expectations of `e^{-2S'}` in the 15-dimensional `N=1` gauge-invariant space;
2. exact quaternion/sphere moment tables through `S'^5` on the vacuum and single-link states (and through `S'^3` on the pair/triple states), with verified rational degree-5 lower/upper and degree-3 upper envelopes for `e^{-2s}` on `[0,3]`;
3. exact rational `N=1` tail constants `mu_e^(1)=e^3 max_{Q_1} D` and `delta_e^(1)=e^3 Tr(Q_1 D)` in every flux sector.

Result: every sector except the single-flux sector top eigenvalues is bounded unconditionally; the single-flux top is bounded only by `L_single=2.0724` from the coarse `P_1` compression. At order 12 the single-flux contribution is small enough that the unconditional bound closes; at order 10 the coarse bound misses `delta` and the exact remaining gap is one scalar top eigenvalue.

**Status change.** `C01-L4`: unconditional finite-slice certificate `T_cert(1) <= 12` (`PROVED`); sharp order-10 certificate reduced to one scalar inequality `lambda_max(T_(1,0,0)) <= 1.82` (the scalar itself `OPEN`). The prior conditional order-10 statement remains conditional on that scalar or on the old ten-block interval lemma; it is strictly weakened.

---

## 2. Exact lemmas

### 2.1 Positive-block compression lemmas

Let `T >= 0` on `H = P H + Q H` with blocks `B = P T P`, `C = P T Q`, `E = Q T Q`. Write `A = T^{1/2} P`, `D = T^{1/2} Q`; then `B = A* A`, `E = D* D`, `C = A* D`. Hence
`C* C = D* A A* D <= ||A A*|| D* D = ||A* A|| E = ||B|| E`.
If `H = Q_v^\perp + Q_v` for any unit vector `v`, this gives `lambda_max(T) <= ||P T P|| + ||Q T Q||` (the `2x2` compressed quadratic form has discriminant `<= (||B||+||E||)^2`). More generally the PSD-index compression lemma
`lambda_k(T) <= lambda_k(P T P) + ||Q T Q||` for every `k` (multiplicities counted from the top) follows by Weyl's inequality from `T = T^{1/2} P T^{1/2} + T^{1/2} Q T^{1/2}` and the nonzero-spectrum identity for `A A*` and `A* A`. Also, by Cauchy interlacing and `Tr T = Tr(PTP)+Tr(QTQ)`, the sum of the eigenvalues omitted by a rank-`k` projection is bounded by `Tr(Q T Q)`.

### 2.2 Transfer operator and flux sectors

For the spatial `(1,1,1)` slice, `T = D^{1/2} K D^{1/2}` with `K = e^{3 beta} e^{-2 beta S'}`, `S' = |u x v|^2 + |v x w|^2 + |w x u|^2 in [0,3]`, so `0 < K <= e^3`. `D` is diagonal in link labels with eigenvalues `prod_i c_{n_i}`, `c_n = 2 I_{n+1}(1)`, and `T = direct_sum_e T_e` over the eight centre flux sectors `e in Z_2^3`.

Let `P_1` project onto link labels `n_i <= 1`. Inside the `N=1` space the four representative sectors are:

| sector `e` | `dim P_1` | `D` weight on block | multiplicity of sectors |
|---|---:|---|---:|
| `(0,0,0)` | 1 | `c_0^3` | 1 |
| `(1,0,0)` | 1 | `c_1 c_0^2` | 3 |
| `(1,1,0)` | 2 | `c_1^2 c_0` | 3 |
| `(1,1,1)` | 5 | `c_1^3` | 1 |

For each block, `Tr(P_1 T_e P_1) = w_e e^3 sum_{i=1}^{dim} E_{psi_i}[e^{-2S'}]`, where `{psi_i}` is an orthonormal basis of the block. The exact expectations are evaluated below from exact rational moments.

### 2.3 Exact rational envelopes and moment table

Three rational polynomials `L5, U5` (degree 5) and `U3` (degree 3) are used with constant shift `1e-3` and satisfy, verified by exact fixed-point integer interval evaluation on 300 subintervals plus an exact second-derivative interpolation bound `|h''| <= M2` (`M2 = 40.381180, 43.080221, 6.063766`):
```
L5(s) <= exp(-2s) <= U5(s),   exp(-2s) <= U3(s)   for all s in [0,3]
```
with certified worst bounds `-4.951849e-4`, `+4.609501e-4`, `+9.242029e-4`. Coefficients are listed exactly in `checks.log`; the `1e-3` margin is absorbed in every result below.

Exact moments (`Fraction`, from the 12-component quaternion/sphere polynomial engine):

| state | `E[S'^0..5]` |
|---|---|
| vacuum `(000)` | `1, 9/8, 25/16, 1895/768, 5453/1280, 16107/2048` |
| single-link `(100)` | `1, 7/8, 95/96, 1007/768, 14917/7680, 6413/2048` |

Pair and triple `N=1` orthonormal-basis moments `E[S'^0..3]` (exact, three pair/triple entries equal by symmetry):
```
(110): [1, 2/3, 175/288, 323/480], [1, 10/9, 145/96, 833/360]
(111): [1, 1/2, 35/96, 323/960], [1, 5/6, 775/864, 1631/1440] (x3),
       [1, 5/3, 875/288, 11347/1920].
```
Applying `L5`/`U5`/`U3` to these moments gives
`E_vac[e^{-2S'}] lower bound = 0.173982257565`, `E_100[e^{-2S'}] upper bound = 0.258237945072`, pair expectation uppers `[0.457374382910, 0.254467268249]`, triple expectation uppers `[0.560938280555, 0.367877891107 x3, 0.092098518942]`.

### 2.4 `N=1` tail constants and sector bounds

Using exact rational Bessel enclosures (`I_n` positive series plus geometric tail) up to `NTOP=56`, explicit enumeration `n_i <= 24` and the union-bound remainder beyond `24`, with all upper endpoints converted to a common integer scale, exact rational upper bounds are obtained:
```
mu_000^(1) = 1.13775755,  mu_100^(1) = 0.273282223,  mu_110^(1) = 0.0656406747,  mu_111^(1) = 0.00810460909
delta_000^(1) = 3.89448567, delta_100^(1) = 1.38533015, delta_110^(1) = 0.565360473, delta_111^(1) = 0.153689664
```
where `mu_e^(1) >= ||Q_1 T_e Q_1||` (since `K <= e^3`) and `delta_e^(1) >= Tr(Q_1 T_e Q_1)`.

For a nonzero flux sector with `k_e = dim P_1`, PSD-index compression gives `lambda_j(T_e) <= lambda_j(B_e) + mu_e`; hence the top `k_e` eigenvalues satisfy `lambda_j(T_e) <= Tr_hi(B_e) + mu_e =: L_e`, and the remaining eigenvalues satisfy `lambda_j(T_e) <= mu_e` with the sum of the omitted eigenvalues `<= delta_e`. Numerically:
```
Tr_hi(B_100) = 1.799149817,  L_single = 2.072432040
Tr_hi(B_110) = 1.191220950,  L_pair   = 1.256861625
Tr_hi(B_111) = 0.706091338,  L_triple = 0.714195947
```
For the `(000)` sector, Rayleigh-Ritz with the unit vacuum vector and the exact lower envelope gives
`lambda_0(T) >= e^3_lo c_0,lo^3 E_vac_lo = 5.046503494849 =: lam0_lo`;
the excited `(000)` eigenvalues satisfy `lambda_j <= mu_000^(1)` and their sum is `<= delta_000^(1)`.

### 2.5 Master `theta_T` bound

With `theta_T = sum_{j>=1}(lambda_j(T)/lambda_0(T))^T` and `lambda_0 = lambda_0(T_(000))`, summing sector contributions gives the exact rational upper bound
```
theta_T <= [ 3*(L_single^T + mu_100^(T-1) delta_100)
           + 3*(2 L_pair^T + mu_110^(T-1) delta_110)
           +   (5 L_triple^T + mu_111^(T-1) delta_111)
           + mu_000^(T-1) delta_000 ] / lam0_lo^T .
```
All constants on the right are rational outward endpoints; no floating quadrature or block interval input enters this inequality.

---

## 3. Certificate table and ledger result

Exact evaluation of the bound:

| `T` | unconditional `theta_T` upper | `<= delta`? |
|---:|---:|---|
| 10 | (coarse `L_single=2.072432`) `4.159651923e-4` | no |
| 11 | (coarse) `1.697132827e-4` | no |
| **12** | **`6.942475688e-5`** | **YES** |
| 13 | `2.844419884e-5` | YES |

Hence `theta_12 <= 6.942475688e-5 < delta = 1.220777633837711e-4`, so `X_12 = log(1+theta_12) <= 1/8192` holds **unconditionally** for the full beta=1 fixed spatial `(1,1,1)` Wilson transfer operator. This proves `T_cert(1) <= 12` unconditionally and is the new finite-slice certified frontier.

Replacing the coarse single-flux bound `L_single` by `91/50 = 1.82` (and leaving all other exact bounds unchanged) gives
`theta_10 <= 1.183553039e-4 < delta`, certified, and also proves the exact reduction: any rigorous bound `lambda_max(T_(1,0,0)) <= 1.82` (same for the other two single-flux sectors by axis symmetry; the top lies in the 100-dimensional single-flux even symmetry block) upgrades `T_cert(1) <= 10` to unconditional. The coarse bound misses because `L_single = 2.072432040 > 1.82`; the exact required threshold from the rational bound is about `1.826`. The old stored quadrature top eigenvalue `~1.7868671` lies below `1.82`, showing the reduced scalar lemma is not vacuous, but it remains comparison-only.

**Minimal missing lemma (isolated).** Produce an exact interval enclosure or rigorous upper bound
`lambda_max(T_(1,0,0)) <= 1.82` for the single-flux sector at beta=1 (equivalently certify the top eigenvalue of its 100-dimensional even symmetry block below `1.82`, or the same top value via any other rigorous sector bound). No other block entry/eigenvalue interval is needed for `T_cert(1)<=10`; all five other representative sector blocks, all tails and the vacuum lower bound are already certified unconditionally here.

---

## 4. Reproducibility, checks, scope

Run `python3 checks.py` in this directory: pure Python 3 stdlib, deterministic, exact `Fraction` and fixed-point integer arithmetic, no third-party packages. `checks.log` records the run and ends with `ALL CHECKS PASS`: polynomial-envelope verification (`L5`, `U5`, `U3`), independent low-order exact integration of `m000[0..2]` and `m100[0..2]` plus the exact moment table computed by the same quaternion/sphere engine (the full re-integration is available via `python3 checks.py --recompute-moments`), exact Bessel/tail enclosure, sector bounds, `theta_T` upper bounds at `T=10..13`, the unconditional `T=12` assertion and the `91/50` scalar-reduction assertion. The comparison read of the stored quadrature spectrum is explicitly isolated from all proof assertions.

**Scope guard.** Everything above concerns the fixed spatial `(1,1,1)` Wilson slice at `beta=1` only (the unconditional statement uses the full transfer operator and is stronger than needed for the finite-slice truncation question). It does not address a moving principal/post-asymptotic-freedom box, the tuned-box criterion `(B_tun)`, `(FL_princ)`, `(P)`, Smith `E`, thermodynamic/continuum limits or a 4D continuum mass gap; those remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
