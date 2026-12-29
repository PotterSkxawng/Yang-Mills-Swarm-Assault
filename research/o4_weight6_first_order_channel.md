# Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact finite representation theory, continuous `O(4)`): for the physical weight-6 gauge-invariant dictionary `V6` (`dim V6 = 500`) and the first-order source `G_m = Sym^m R4 (x) R4 (x) V4`, the exact `O(4)`-equivariant multiplicity table is
     `dim Hom_{O(4)}(G_m, V6) = (0, 120, 0, 291, 0, 347, 0)` for `m = 0..6`.
     In particular the first-order `m=1, w=6, d_C=6` residual-frame channel survives the full continuous rotation group `O(4)` with multiplicity `120 > 0`.
  2. `PROVED` (independently reproduced controls): the `SO(4)` multiplicity table is `(0, 234, 0, 569, 0, 677, 0)` (matching the prior continuous-`SO(4)` value `234`), and the `B4` control table is `(0, 889, 0, 4413, 0, 12326, 0)` with ambient `V6big` `(0, 1373, 0, 6841, 0, 19142, 0)` and bosonic quotient `V6bos` `(0, 1048, 0, 5202, 0, 14534, 0)`. The exact `O(4)` irrep decomposition of `V6` is certified: `4*1_+ + 3*1_- + 8*(2,2)_+ + 6*(2,2)_- + 2*(4,4)_+ + 1*(4,4)_- + 3*[0,2] + 4*[0,4] + 5*[2,4] + 2*[2,6]` (dimension `500`).
  3. `PROVED` (finite rational channel/subtraction testbed): exact checks of `sigma(w,d;kappa,theta) = max(7-w-theta, 7-d+kappa-theta)`, the unique inclusion-minimal subtraction `{0,4,5}` (connected `{4,5}`), the fixed-`d_C<=5` margin `sigma = 1+kappa` with exact threshold `kappa<1` (and boundary failure at `kappa=1`), the adaptive cutoff `m_min = floor(4+kappa-theta)+1` giving `sigma = 1+frac(kappa-theta)`, the exact raw identity `raw(m=1,w=6,d=6) = raw(m=0,w=7,d=6) = a^{-1} L(1-a)/(L-1)`, and a finite cap-1 obstruction witness.
  4. **Consequence.** Because the first-order `m=1` weight-6 channel is nonzero under `B4` (`889`), `SO(4)` (`234`) and `O(4)` (`120`), no spacetime rotation symmetry removes it. The full-source post-subtraction margin remains `sigma=1` and the weight-floor threshold remains `kappa<1` (not `sigma=0, kappa<2`) absent an additional dynamical vanishing or explicit subtraction through `d_C=6`. The multiplicity hierarchy is `1373` (ambient) `> 1048` (bosonic quotient) `> 889` (`B4`) `> 234` (`SO(4)`) `> 120` (`O(4)`): the previously open `O(4)` refinement reduces the count but is nonzero, retiring the `O(4)` scope caveat.
- **Scope.** Exact finite representation theory and exact rational algebra only. No actual 4D SU(2) Wilson OPE coefficient, coincident subtraction, `(I1)`, `(H-OPE-ext)`, `(I2)`, `E`, Ward/F3, Wightman reconstruction, or mass gap is proved or refuted. `O(4)`/`SO(4)` multiplicities are symmetry-allowed finite-dictionary channel dimensions, not actual Wilson dynamical coefficients; the hypercubic Wilson measure has `B4`, not continuous `O(4)`, symmetry. Even a vanishing `O(4)` multiplicity would not have removed the `B4`-allowed channel.
- **Constants.** `dim V6=500`; `dim G_1=336`; `dim G_m = (84,336,840,1680,2940,4704,7056)` for `m=0..6`; `O(4)` table `(0,120,0,291,0,347,0)`; `SO(4)` table `(0,234,0,569,0,677,0)`; `B4` table `(0,889,0,4413,0,12326,0)`; ambient `(0,1373,0,6841,0,19142,0)`; bosonic `(0,1048,0,5202,0,14534,0)`; `t`-vectors `t(V6)=(t_0,t_2,t_4)=(1,2,1)`; `trace(tau|V6)=12`; `dim Hom_{O4}(V4,V4)=4`; `sigma=1`, `kappa<1`; `raw = a^{-1}L(1-a)/(L-1)`.
- **Files.** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic, no file reads except writing its log), `checks.log` (`SUMMARY PASS=34 FAIL=0`); supplementary public code copy `o4_weight6_channel_checks.py` and log copy `o4_weight6_channel_checks.txt`.
- **One-line public summary.** Exact `O(4)` character computation gives multiplicity `120` for the first-order weight-6 dimension-6 OPE channel (`SO(4)`: `234`, `B4`: `889`), so no spacetime rotation symmetry removes it and the `sigma=1, kappa<1` channel margin stands.
- **Opening exploited.** The prior weight-6 dictionary quotient (`V6 = Lambda^3(L2) (+) L2(x)J4 (+) Sym^2(L3)`, `dim 500`), the reconciled `B4` multiplicity `889` versus ambient `1373` and bosonic `1048`, the continuous-`SO(4)` multiplicity `234`, and the explicit `O(4)` scope caveat left open by those computations; the channel/subtraction theorem and the `m=1` raw-factor identity. The `O(4)` refinement was the named next test for the weight-6 multiplicity decision.
- **Ledger item moved.** Channel/subtraction theorem and first-order `d_C=6` decision (primary), and exact weight-6 first-order channel multiplicity (secondary): the `O(4)`-equivariant multiplicity table is now exact and nonzero at first order.

---

## 1. Setup: weight-6 dictionary and source modules

Let `R4` be the standard 4-dimensional representation of `O(4)`, which under `Spin(4) = SU(2)_L x SU(2)_R` is the irreducible `R4 = (1,1)` (labels `a = 2j`; `dim(a,b) = (a+1)(b+1)`). Put `L2 = Lambda^2 R4 = (2,0) (+) (0,2)` (`dim 6`) and `L3 = DF = (R4 (x) L2)/Lambda^3 R4 = (3,1) (+) (1,3) (+) (1,1)` (`dim 20`). The physical weight-6 gauge-invariant local-polynomial dictionary is the `O(4)`-module (via the canonical action on spacetime indices)

```
V6 = Lambda^3(L2)  (+)  [L2 (x) J4]  (+)  Sym^2(L3),       dim V6 = 20 + 270 + 210 = 500,
```

with `J4 = S_{(3,1)} R4` (`dim 45`) the differentiated-Bianchi-reduced symmetric second-jet module. This is the exact connection-jet quotient `V6 = V6big / K6` (`dim V6big = 780`, kernel `90 = 6*15`, plus the exchange-symmetric `DF (x) DF -> Sym^2(DF)` reduction); its `B4` restriction is certified by the control tables in §2.

The residual-frame source at Taylor order `m` is

```
G_m = Sym^m R4 (x) R4 (x) V4,          V4 = Sym^2(L2),  dim V4 = 21,
```

of dimension `84 * dim Sym^m R4 = (84, 336, 840, 1680, 2940, 4704, 7056)` for `m = 0..6`.

## 2. Exact character certificate

All computations use only the power sums `p_k(g) = tr(g^k | R4)` and exact `Fraction` arithmetic. The character polynomials are

```
chi_R4 = p1,                       chi_L2 = (p1^2 - p2)/2,
chi_{Lambda^3 R4} = (p1^3 - 3 p1 p2 + 2 p3)/6,
chi_DF = p1*chi_L2 - chi_{Lambda^3 R4} = (p1^3 - p3)/3,
h_m = Sym^m R4 character from Newton:  m h_m = sum_{k=1}^m p_k h_{m-k},
chi_V4 = Sym^2(chi_L2) = (chi_L2^2 + psi^2 chi_L2)/2,       psi^2: p_k -> p_{2k},
chi_J4 = h3*h1 - h4,
chi_{V6} = e3(chi_L2) + chi_L2*chi_J4 + Sym^2(chi_DF),
chi_{G_m} = h_m * p1 * chi_V4.
```

Here `Sym^2 chi = (chi^2 + psi^2 chi)/2`, `e3(chi) = (chi^3 - 3 chi psi^2 chi + 2 psi^3 chi)/6`. Evaluated at the identity `p_k = 4`, the characters give `dim L2 = 6`, `dim V4 = 21`, `dim J4 = 45`, `dim L3 = 20`, `dim Lambda^3(L2) = 20`, `dim L2(x)J4 = 270`, `dim Sym^2(L3) = 210`, `dim V6 = 500`, `dim V6big = 780`, `dim V6bos = 590`.

**Controls over all 384 signed permutation matrices `B4`.** Inner products `(1/384) sum_{g in B4} chi_X(g) chi_Y(g)` reproduce exactly:

| module | `m=0..6` `Hom_{B4}(G_m, .)` |
|---|---|
| `V6` (actual, `dim 500`) | `(0, 889, 0, 4413, 0, 12326, 0)` |
| `V6big` (ambient, `dim 780`) | `(0, 1373, 0, 6841, 0, 19142, 0)` |
| `V6bos` (bosonic quotient, `dim 590`) | `(0, 1048, 0, 5202, 0, 14534, 0)` |
| `V5` (`dim 120`) | order-zero only: `Hom(R4(x)V4, V5) = 53` |

The same character polynomial also reproduces the `B4` frame tables `Hom_{B4}(Sym^m R4(x)R4, V4) = (0,3,0,12,0,31,0)` and `Hom_{B4}(Sym^m R4(x)R4, L2) = (0,1,0,3,0,8,0)`, and `Hom_{B4}(G_0,V6)=0`. These controls validate the universal character polynomial against every prior exact `B4` value.

## 3. Continuous `SO(4)` decomposition and table (`PROVED`)

On the maximal torus of `Spin(4)`, `p_k -> x^k y^k + x^{-k}y^{-k} + x^k y^{-k} + x^{-k}y^k`. Extracting multiplicities by the exact finite difference `m_{a,b} = c_{a,b} - c_{a+2,b} - c_{a,b+2} + c_{a+2,b+2}` on the Laurent expansion gives:

```
V6 |_{SO(4)} = 7(0,0) + 3(0,2) + 4(0,4) + 3(2,0) + 14(2,2) + 5(2,4) + 2(2,6)
             + 4(4,0) + 5(4,2) + 3(4,4) + 2(6,2),      dim = 500.
```

Exact `SO(4)` multiplicities `dim Hom_{SO(4)}(G_m, V6) = sum_{a,b} m_{G_m}(a,b) m_{V6}(a,b)`:

| `m` | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `SO(4)` | 0 | **234** | 0 | 569 | 0 | 677 | 0 |
| `B4` control | 0 | 889 | 0 | 4413 | 0 | 12326 | 0 |

The value `234` independently reproduces the prior continuous-`SO(4)` multiplicity and its sector split `22 + 114 + 98 = 234`. All dimensions of `G_m` decompose exactly (`84, 336, 840, 1680, 2940, 4704, 7056`), and the inequalities `SO(4) <= B4` hold at every `m`.

## 4. Continuous `O(4)` refinement: reflection coset and exact table (`PROVED`)

`O(4) = SO(4) rtimes <tau>` with `tau` a reflection. For two `O(4)`-modules `X, Y`,

```
dim Hom_{O(4)}(X,Y) = (1/2) [ dim Hom_{SO(4)}(X,Y) + sum_{a >= 0} t_{X,a} t_{Y,a} ],
```

where `t_{X,a} = p_X(a) - q_X(a)` is the difference of multiplicities of the two `O(4)` extensions of the diagonal `SO(4)`-irreducible `(a,a)` in `X`. Indeed `Hom_{O(4)} = Hom_{SO(4)}^{Z_2}`, so its dimension is `(Hom_{SO(4)} + tr(tau | Hom_{SO(4)}))/2`; the only nonzero conjugation traces come from the diagonal `(a,a)` blocks and equal `t_{X,a} t_{Y,a}`. Off-diagonal pairs `(a,b) + (b,a)` (`a<b`) combine into one `O(4)`-irreducible `[a,b]` of dimension `2(a+1)(b+1)` with zero reflection trace.

To compute `t_{X,a}`, evaluate the character on the reflection coset. Every coset element `tau g` (`g in SO(4)`) has `R4`-eigenvalues `{1, -1, t, t^{-1}}` (`t = e^{i theta}`), hence power sums `p_k(tau g) = 1 + (-1)^k + 2 cos(k theta)`. With `chi_a(t) = t^a + t^{a-2} + ... + t^{-a}` (the `SU(2)` irrep of highest weight `a`),

```
chi_X(tau g) = sum_{a >= 0} t_{X,a} chi_a(t),        2 cos(k theta) = chi_k - chi_{k-2},
```

so substituting `p_k -> 1 + (-1)^k + chi_k - chi_{k-2}` into `chi_X` and extracting coefficients `t_a = c_a - c_{a+2}` gives `t_{X,a}` exactly. The computation reconstructs `chi_X(tau g) = sum_a t_{X,a} chi_a` as an exact Laurent-polynomial identity for `R4`, `V4`, `L2`, `J4`, `L3`, `V6` and every `G_m`, and `tr(tau|V6) = 12 = sum_a t_{V6,a}(a+1)` matches direct evaluation at `tau`.

**Exact `O(4)` irrep decompositions.**

- `V6`: `4*1_+ (+) 3*1_- (+) 8*(2,2)_+ (+) 6*(2,2)_- (+) 2*(4,4)_+ (+) 1*(4,4)_- (+) 3*[0,2] (+) 4*[0,4] (+) 5*[2,4] (+) 2*[2,6]`, dimension `7 + 126 + 75 + 18 + 40 + 150 + 84 = 500`; its self-inner product is `184`.
- `G_1`: `2*1_+ (+) 1*1_- (+) 5*(2,2)_+ (+) 3*(2,2)_- (+) 1*(4,4)_+ (+) 5*[0,2] (+) 3*[0,4] (+) 1*[0,6] (+) 4*[2,4] (+) 1*[2,6]`.
- Pairing multiplicities directly gives the `m=1` first-order dimension
  `4*2 + 3*1 + 8*5 + 6*3 + 2*1 + 3*5 + 4*3 + 5*4 + 2*1 = 8+3+40+18+2+15+12+20+2 = 120`.

**Exact tables.**

| `m` | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `O(4)` `dim Hom(G_m,V6)` | 0 | **120** | 0 | 291 | 0 | 347 | 0 |
| reflection trace `sum_a t_{G_m,a} t_{V6,a}` | 0 | 6 | 0 | 13 | 0 | 17 | 0 |
| `SO(4)` control | 0 | 234 | 0 | 569 | 0 | 677 | 0 |
| `B4` control | 0 | 889 | 0 | 4413 | 0 | 12326 | 0 |

Relevant `t`-vectors: `t(V6) = {0:1, 2:2, 4:1}`; `t(G_1) = {0:1, 2:2, 4:1}`; `t(G_3) = {0:2, 2:4, 4:3, 6:1}`; `t(G_5) = {0:2, 2:5, 4:5, 6:3, 8:1}`; even `m` have only odd `a` entries, hence zero twisted pairing with `V6` and zero `O(4)` multiplicity. As a control, `V4 = 10 (+) 9 (+) 1_+ (+) 1_-` gives `dim Hom_{O(4)}(V4,V4) = 4` (`SO(4)` inner product `7`, `t(V4) = {2:1}`, `(7+1)/2 = 4`). All `O(4) <= SO(4) <= B4` inequalities hold and every `(SO(4)+twisted)/2` is an exact integer.

## 5. Channel/subtraction and first-order `d_C=6` testbed (`PROVED`, finite algebra)

The exact testbed verifies the channel/subtraction frontier with `Fraction` arithmetic:

- `sigma(w,d;kappa,theta) = max(7-w-theta, 7-d+kappa-theta)`; at `(w,kappa,theta)=(7,0,0)`: `sigma = 7,3,2,1,0` for `d=0,4,5,6,7`.
- Exact raw identity on the grid `L in {2,3,5,7,16}`, `N in {1,2,3,5,8}`:
  `raw(m=1,w=6,d=6) = a^{-1} L (1-a)/(L-1) = raw(m=0,w=7,d=6) = sum_j s_j^{-1}`.
- Exact `P=0` channel sums `sum_{j=0}^{N-1} s_j^{d-w}` match their closed geometric forms for `d in {0,4,5,6,7,8}` on the same grid.
- Fixed subtraction of all `d_C<=5` (`m=5`): `sigma_worst = 1+kappa`; `sigma<2` iff `kappa<1`, with exact boundary failure at `kappa=1` (`sigma=2`; `a^2 raw >= 1`).
- Adaptive subtraction of all `d_C<=m` leaves `sigma_worst = max(7-w, 6+kappa-m)`; the minimal integer cutoff is `m_min = floor(4+kappa)+1 = 5+floor(kappa)` (for `theta=0`; `floor(4+kappa-theta)+1` with damping), giving `sigma = 1+frac(kappa)` (`1+frac(kappa-theta)`).
- On allowed physical dimensions `{0,4,5,6,7,8}`, the unique inclusion-minimal passing subtraction is `{0,4,5}` (`{4,5}` under connectedness killing `d_C=0`); all larger downward-closed passing sets contain it.
- Cap-1 finite witness: if `0<=w_j<=1`, then `e_j = 1/w_j >= 1` and `T_{p,0} >= 1 > a^{p-2+delta}` for `p>=2`, `delta>0`, `N>=1`, so no cap-1 profile can rescue an unremoved `d_C<=5` channel.

Combining §4 and §5: the `m=1, w=6, d_C=6` channel is allowed even under continuous `O(4)` with multiplicity `120`, so the post-subtraction margin is `sigma=1` and the weight-floor threshold is `kappa<1` at fixed `d_C<=5` subtraction. The `sigma=0, kappa<2` improvement requires a separate dynamical cancellation or explicit subtraction through `d_C=6`.

## 6. Scope guards and toy-to-Wilson overclaim flags

1. **No actual-Wilson theorem.** The multiplicities `889`, `234`, `120` and the tables `(0,120,0,291,0,347,0)` etc. are exact finite-dimensional representation-theoretic channel spaces of the local gauge-invariant weight-6 dictionary. They do **not** prove that the actual 4D SU(2) Wilson OPE coefficient of the `m=1, d_C=6` channel is nonzero. Actual Wilson `(I1)`, `(H-OPE-ext)`, exact coincident subtraction of `d_C<=5`, `(I2)`, `E`, Ward/F3, scalar Wightman reconstruction, and the mass gap remain `OPEN`.
2. **`O(4)` is not the Wilson lattice symmetry.** The hypercubic Wilson measure is `B4`-invariant, not `O(4)`-invariant. The `O(4)` count `120` is an exact stronger symmetry allowance; even if it were zero, the `B4` multiplicity `889` would still permit the channel, and a vanishing symmetry multiplicity would not be a dynamical triviality proof.
3. **Finite sums are not asymptotic theorems.** The rational grid identities certify the closed forms and boundary exponents exactly; the asymptotic `sigma` statements are the algebraic channel/subtraction theorem, not numerical extrapolation. The exact boundary failure at `kappa=1` is algebraic.
4. **No overclaim of sharpness beyond scope.** `120` is not "the number of actual Wilson channels"; it is the dimension of the `O(4)`-equivariant Hom space from the first-order source to the weight-6 dictionary model. The ambient `1373`, bosonic `1048`, `B4` `889`, `SO(4)` `234`, and `O(4)` `120` counts belong to their labelled spaces and must not be interchanged.

## 7. Reproducibility, checks, and credits

Run from the report directory: `python3 checks.py` (pure Python 3 stdlib, deterministic, writes `checks.log`). The log records **SUMMARY PASS=34 FAIL=0** across: dimensions and character polynomials; `B4` control tables (`889/1373/1048/53` and frame tables); `SO(4)` decompositions and table `(0,234,0,569,0,677,0)`; `O(4)` coset reconstruction and tables `(0,120,0,291,0,347,0)`, `t`-vectors, `V4` control, `O(4)` irrep dimension/pairing checks; and the exact rational channel/subtraction testbed. The script reads no external inputs and writes only its own log.

**Credits.** Internal prior inputs (statement-fidelity context only, no external proof input): prior-wave weight-6 ambient and physical quotient computations (`dim V6big=780` with multiplicity `1373`, `dim V6bos=590` with `1048`, and the connection-jet physical dictionary `V6 = Lambda^3(L2) (+) L2(x)J4 (+) Sym^2(L3)`, `dim 500`, with `B4` multiplicity `889`), the continuous-`SO(4)` computation establishing `234`, the first-order raw-factor identity and channel/subtraction theorem (`sigma`, adaptive cutoff, cap-1 obstruction), and the weight-6 multiplicity reconciliation. External dictionary conventions: Smith, "Yang-Mills mass gap" manuscript, Zenodo `24094979` (CC-BY-4.0), `sec05.tex` dictionary definitions and `sec07.tex` `rem:IB`; statement-fidelity context only, no unlicensed material copied, no external artifact supplies an actual-Wilson input. The permanent integrator owns review/commit/push; no the public repository file was edited by this work.

## 8. Final exact labels

- **PROVED (finite representation theory / exact rational algebra):** `O(4)` table `(0,120,0,291,0,347,0)` and first-order `120>0`; `SO(4)` table `(0,234,0,569,0,677,0)`; `B4` table `(0,889,0,4413,0,12326,0)` and ambient/bosonic controls; `O(4)` irrep decompositions of `V6` and `G_1`; exact `t`-vectors and twisted traces; rational channel/subtraction boundary identities and minimal subtraction `{0,4,5}` / `{4,5}`.
- **PROVED-CONDITIONAL consequence:** with exact `d_C<=5` subtraction and the first-order `m=1,w=6,d_C=6` channel retained (dictionary-nonzero even under `O(4)`), `sigma=1` and weight-floor survival `kappa<1`; `sigma=0, kappa<2` requires additional dynamical vanishing or subtraction through `d_C=6`.
- **OPEN (actual 4D SU(2) Wilson):** nonzero actual Wilson OPE coefficient for the first-order `d_C=6` channel; `(I1)`, `(H-OPE-ext)`, exact coincident subtraction of `d_C<=5`, `(I2)`, `E`/Hypothesis 10.16, actual Ward/F3, scalar/frame E1, scalar Wightman reconstruction, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
