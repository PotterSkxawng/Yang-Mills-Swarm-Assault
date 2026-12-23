# report - Higher-chaos SDPI exact blocks (B2 Breach-Independent, Opening 21)

**Slot:** report · **Role:** B2 Breach-Independent (alternate formulation, Opening 21)
**Date:** 2026-12-23 · **Work dir:** `[redacted]/yang-mills/the working archive`
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

> **Scope warning (`PROVED` about scope):** Every exact block computation and every counterexample below is for finite-dimensional **1D Gaussian / elliptical block-averaging testbeds** (with exact rational arithmetic), not for 4D SU(2) Wilson. No claim here proves or refutes `(H2)`, `(M2)`, or the mass gap for actual 4D SU(2) Wilson lattice gauge theory. Actual-Wilson and intermediate-tower status remains `OPEN`.

---

## 0. Verdict at a glance

1. **Exact mode-resolved product-Hermite block theorem (`PROVED`, exact rational).** In the 1D product-Gaussian block-averaging testbed with the true SDPI forms `E'=(1/n')Σ_x ...`, `B=E^c_n(Q·)`, the orthonormal Wick-occupation basis diagonalizes the fine Riesz operator `T=diag(λ_0(α))`, `λ_0(α)=#(fine cubes touching supp α)/n' ≥ 1`, and all SDPI Riesz operators preserve every coarse-occupation fiber `F_β={α: α_{2y}+α_{2y+1}=β_y}`. On each fiber, with split probability `p_α ∝ (∏α_i!)E_{αβ}²` and `m_j=E_p[λ_0^j]`, exact closed formulas hold: `α_β=1`, `β_β=λ_B E_p[1/λ_0]`, `δ²_β=λ_B Var_p(1/λ_0)`, `ε_D,β=1−E_p[λ_0]/λ_B`, `ℓ_β=Var_p(λ_0)/λ_B`, and `κ_β=<P T e,D^{-1}P T e>/<e,T e>` (an exact rational small linear solve). The Gram/defect/leakage numbers reproduce the independent report product-Gaussian values (`15/14, 1/100, 1/16, 1/48`) exactly.
2. **New exact mode theorems (`PROVED`).**
   - *Local double-occupancy Hermite mode* `β=(2,0,…,0)`: `β_β=1−1/[2(n'+1)]`, `δ²_β=1/[4(n'+1)²]`, `ε_D,β=−1/(2n')`, `ℓ_β=1/(4n'²)`, and **`κ_β=1/(2n'+1)²`**. This matches the report Cauchy-Schwarz channel value exactly and is attained for every `n'=2n`.
   - *Adjacent-coarse-block pair mode* `β=(1,1,0,…,0)`: `λ_0=(1+2/n',1+3/n',1+1/n',1+2/n')`, equal weights `1/4`, `λ_B=(n+1)/n`, and **`κ_β=1/[2(n'+2)²−1]`**. This is the largest `m=2` compressed `κ` in all exact exhaustions (`1/71, 1/127, 1/199` at `n'=4,6,8`) and gives `n'²κ_β→1/2`.
3. **Chaos 2+ defect and truncation failures (`PROVED` exact rational; `COUNTEREXAMPLE`).** At chaos 1 all five SDPI defects vanish `(β=1, δ²=ε_D=ℓ=κ=0)`; at chaos 2 they are strictly positive. At the **legal dyadic aspect `L=8,n=2` (a=L/n=4, n'=4)** chaos-3 truncation is not an upper bound: `β(m=3)=23/22 < 299/280=β(m=4)` and `ε_D(m=3)=1/24 < 1/16=ε_D(m=4)`. At `L=10,n=3` (a=10/3), chaos-2 truncation is not an upper bound: `β(m=2)=45/44 < 35/34=β(m=3)` and `ε_D(m=2)=1/48 < 1/36=ε_D(m=3)`. Thus no fixed low chaos depth is an upper bound in these testbeds.
4. **Compressed SDPI bounds - what is proved/refuted (`PROVED`, `COUNTEREXAMPLE`, `OPEN`).**
   - Exact `κ_β` formula and exact `m≤4` (n'=4), `m≤3` (n'=6), `m≤2` (n'=8) global values: `sup κ = 1/[2(n'+2)²−1]` at `m=2` adjacent-pair mode in every exhausted case (n'=4: `1/71`; n'=6: `1/127`; n'=8: `1/199`).
   - **Refuted:** any claimed product-Gaussian compressed bound `κ ≤ K/n'²` with `K<1/2` (the adjacent-pair mode gives `lim n'²κ_β=1/2`); also any claim that first/chaos-2/chaos-3 truncation upper-bounds all-chaos SDPI constants.
   - **OPEN:** an all-chaos proof for arbitrary `m,L,n`; the exact observed all-chaos supremum formula `sup_{m,β} κ_β = 1/[2(n'+2)²−1]` is a conjecture supported by exact finite exhaustion and exact mode formulas, not yet proved for all `m`.
5. **Non-Gaussian reflection-positive leakage (`PROVED` within the report model class; `COUNTEREXAMPLE` to RP-only compressed bounds).** Every Gaussian scale mixture `x=√W g`, `g~N(0,C=I_{2N}+N^{-1}J)`, `W>0` independent with `E W=1`, is **non-Gaussian** if `W` is nondegenerate (e.g. `W∈{1/2,3/2}` gives excess kurtosis `1/4`) and is **reflection-positive** (each `W` component is RP; positivity of `⟨θf,f⟩` is linear in the measure). On the constant sector `span{e_c,e_d}`, all three forms scale by `E W=1`, the regression identities `Q(e_c)=e_c`, `Q(e_d)=e_c/2` are independent of `W`, and the Riesz blocks are identical to the Gaussian ones: **`κ=675/3619` for every such non-Gaussian RP mixture**, independent of `N,n'`. Hence RP alone (even non-Gaussian RP) cannot imply `κ≤K/n'²`.
6. **Cohen one-phase hierarchy (`QUOTE`/comparison only).** Cohen's Lean-checked equivalences concern one-phase ↔ clustering ↔ unique heat-invariant vector ↔ coarse character space singleton (within the an external public claim hierarchy; author-reported, not replayed here). They do not supply a quantitative SDPI/`(H2)` estimate; the present blocks live in a fixed finite-volume Gaussian testbed where phases/vacuum uniqueness are not at issue. No identification of testbed observables with Cohen's state space is claimed.

---

## 1. Setup and definitions (`PROVED` convention statement)

We use the `SDPI_H2` definitions in 1D testbed form (not 4D v7):
fine sites `i=0,…,M−1`, `M=2L`, iid standard Gaussians `φ_i`; coarse block variables `c_y=(φ_{2y}+φ_{2y+1})/√2`, `y=0,…,L−1`; coarse map `c=(c_y)`. Fine cube `V_x={x,…,x+n'−1} mod M`, coarse cube `T_y={y,…,y+n−1} mod L`, with `n'=2n` and aspect `a=L/n`. Forms on mean-zero functions:
```
E(f) = (1/n') Σ_{x=0}^{M-1} E[(f−P'_x f)²],   P'_x = E[· | σ(φ outside V_x)]
A(f) = E[Var(f|c)] = ||(I−Q)f||²,              Q = E[·|c]
B(f) = E^c_n(Qf),   E^c_n(F) = (1/n) Σ_{y=0}^{L-1} E[(F−R_y F)²].
```
SDPI coefficients (as in `research/SDPI_H2.md`):
`α=sup_f A/E`, `β=sup_f B/E`, `δ²=||T_A T^{-1}T_B^{1/2}||²`, `ε_D=sup_{g∈H_c}(B(g)−E(Jg))/B(g)`, `ℓ=sup_{g∈H_c}||(I−Π)TJg||²/B(g)`, and compressed coefficient
`κ=||A_T^{-1/2} C_T D_T^{-1} C_T^* A_T^{-1/2}||`, where `T=[[A_T,C_T],[C_T^*,D_T]]` is the block decomposition of the **fine-form Riesz operator T** on `H_c⊕H_v` (note: this `A_T` is the coarse compression of `T`, not the variance form `A`). `T_A=I−Π` and `T_B=λ_B Π` are the Riesz operators of `A` and `B`. `0≤κ≤1` is checked exactly in code (`exact_blocks.py`).

The Gram criterion (`PROVED` in report, quoted): if `C_A>α`, `C_B>β`, `(C_A−α)(C_B−β)≥δ²`, then `S(n',n;C_A,C_B)` holds.

---

## 2. Product-Hermite exact block theorem (`PROVED`)

Write `|α>=∏_i H_{α_i}(φ_i)/√(α_i!)` for the orthonormal Wick/Hermite occupation basis of total degree `m`. Then:
- `T|α>=λ_0(α)|α>`, `λ_0(α)=#\{x:V_x∩supp(α)≠∅\}/n' ≥ 1` (every nonempty support touches at least `n'` fine cubes on a cycle; equality for a single site). Hence `α=1` for every nonzero chaos globally (`PROVED`; matches normalized `α` in report).
- The coarse Wick polynomial with coarse occupation `β=(β_0,…,β_{L−1})` is `Y^β=∏_y (φ_{2y}+φ_{2y+1})^{β_y}=Σ_{α∈F_β} E_{αβ} X^α`, `E_{αβ}=∏_y C(β_y,r_y)`, supported on `F_β={α:α_{2y}+α_{2y+1}=β_y}`. In the orthonormal basis its normalized coefficients give probability `p_α=(∏α_i!)E_{αβ}²/G_β`, `G_β=∏_y β_y!2^{β_y}` (the code asserts this Gram identity exactly for every fiber).
- `T_A=I−|e><e|`, `T_B=λ_B|e><e|` on each fiber, with `e` the unit coarse vector and `λ_B=(L−d_β)/n`, `d_β=#` coarse cubes disjoint from `supp β`.
- Consequently, with `m_j=E_p[λ_0^j]`:
```
α_β = 1,
β_β = λ_B m_{-1},
δ²_β = λ_B (m_{-2} − m_{-1}²),
ε_D,β = 1 − m_1/λ_B,
ℓ_β = (m_2 − m_1²)/λ_B,
κ_β = <w, D^{-1}w>_{L²}/m_1,   w=P T e,  D=PT P|_{H_v}.
```
All are exact rational numbers; `exact_blocks.py` computes `D^{-1}` by exact Gauss-Jordan in a rational `p`-orthogonal basis of `e^⊥`. `PROVED` finite algebra; independent verification against report values for `(β,δ²,ε_D,ℓ)` matches exactly.

### 2.1 Exact key fiber blocks (`PROVED`)

**(a) Local double-occupancy fiber `β=(2,0,…,0)`.** The three split states have `p=(1/4,1/2,1/4)`, `λ_0=(1,1+1/n',1)`, `λ_B=1`. Symmetry reduces to a `2×2` block on `(e,u_s)` with `A=D=1+1/(2n')`, `C=−1/(2n')`; an antisymmetric vertical mode has `C=0`. Hence:
```
κ_β = C²/(AD) = 1/(2n'+1)²,
δ²_β = 1/[4(n'+1)²], β_β=1−1/[2(n'+1)], ε_D,β=−1/(2n'), ℓ_β=1/(4n'²).
```
`PROVED` for all `n'≥4`; verified exactly at `n'=4,6,8,10` in `logs/exact_blocks.log`.

**(b) Adjacent coarse-block pair fiber `β=(1,1,0,…,0)`.** Four states `(0,2),(0,3),(1,2),(1,3)` have equal weights `1/4` and `λ_0=(1+2/n',1+3/n',1+1/n',1+2/n')`; `λ_B=(n+1)/n=1+2/n'`. Exact `3×3` rational solve gives:
```
κ_β = 1/[2(n'+2)²−1]   (n'=4:1/71, n'=6:1/127, n'=8:1/199, n'=10:1/287).
```
`PROVED` finite algebra for every `n'` listed; verified exactly for `n=2..6`, and the closed form is checked identically (`adjacent_pair_kappa` in code). `λ_0` derivation uses only `d∈{1,2,3}` distances on a torus large enough to avoid wrap-around (legal tori tested).

### 2.2 Exact m=2 fiber table at L=4, n=2, n'=4 (`PROVED` exact; `logs/exact_blocks.log`)

| fiber β | dim | β_sdpi | δ² | ε_D | ℓ | κ |
|---|---:|---:|---:|---:|---:|---:|
| (0,1,0,1) | 4 | 15/14 | 1/392 | 1/16 | 1/128 | 1/225 |
| (0,0,0,2) | 3 | 9/10 | 1/100 | −1/8 | 1/64 | 1/81 |
| (0,0,1,1) | 4 | 71/70 | 73/7350 | 0 | 1/48 | 1/71 |
| (0,1,1,0) / (1,0,0,1) / (1,1,0,0) | 4 | 71/70 | 73/7350 | 0 | 1/48 | 1/71 |
| local double elsewhere / translations | 3 | 9/10 | 1/100 | −1/8 | 1/64 | 1/81 |

This shows **different defects maximize in different Hermite modes**: `β` and `ε_D` in the separated pair `(0,1,0,1)`, `δ²` and `ℓ` in the local double mode `(0,0,0,2)` / adjacent `(0,0,1,1)`, and **compressed `κ` in the adjacent-pair mode `(0,0,1,1)`**. Note `ε_D` can be negative fiberwise (consistent with `SDPI_GRAM_CLOSE` correction C5); only its supremum matters and is positive (`1/16` at `m=2`).

---

## 3. Chaos 2+ defect and exact truncation counterexamples

### 3.1 Exact per-chaos tables (`PROVED` finite exact rational)

`L=8, n=2, M=16, n'=4, a=4` (`logs/exact_blocks.log`):
| m | β | δ² | ε_D | ℓ | κ |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 29/28 | 1/100 | 1/32 | 1/48 | 1/71 |
| 3 | 23/22 | 29/3675 | 1/24 | 7/384 | 1/85 |
| 4 | **299/280** | 1/160 | **1/16** | 1/48 | 11/1131 |
| cum max | 299/280 | 1/100 | 1/16 | 1/48 | 1/71 |

`L=10, n=3, n'=6, a=10/3` (`logs/exact_L10_n3_m3.log`):
| m | β | δ² | ε_D | ℓ | κ |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 45/44 | 43/7056 | 1/48 | 1/96 | 1/127 |
| 3 | **35/34** | 5/1008 | **1/36** | 7/768 | 3/451 |
| cum max | 35/34 | 43/7056 | 1/36 | 1/96 | 1/127 |

`L=12, n=4, n'=8, a=3`, m≤2: β=61/60, δ²=67/16335, ε_D=1/64, ℓ=1/160, κ=1/199 (`logs/exact_blocks.log`).

### 3.2 Counterexamples to finite-chaos upper bounds (`COUNTEREXAMPLE`, exact rational)

- **First chaos is not an upper bound** (also reported independently by report): at L=4, m=1 all defects vanish, while m=2 has `β=15/14>1, δ²=1/100>0, ε_D=1/16>0, ℓ=1/48>0, κ=1/71>0`.
- **Chaos-3 truncation is not an upper bound at legal aspect a=4:** at L=8,n=2, `β_3=23/22=1.04545… < 299/280=1.06786…=β_4` and `ε_D,3=1/24 < 1/16=ε_D,4`. Thus truncating product-Hermite blocks at depth ≤3 misses the true max.
- **Chaos-2 truncation is not an upper bound at a=10/3:** at L=10,n=3, `β_2=45/44 < 35/34=β_3`, `ε_D,2=1/48 < 1/36=ε_D,3`.
- The peak depth grows with aspect `L/n` (`m*=4` at `L/n=4`; `m*≥3` at `10/3`; report observed `ceil(L/n)` for β/ε_D in exact data), so no fixed chaos depth is uniform over legal tori. `PROOF SKETCH WITH GAPS` for a general proof of `m*=ceil(L/n)`; the listed counterexamples are `PROVED`.

---

## 4. Compressed SDPI bounds: exact κ, sharp necessary constant, and status

### 4.1 Exact compressed κ per Hermite block (`PROVED`)

`exact_blocks.py` computes `κ_β=<P T e,D^{-1}P T e>/<e,T e>` exactly. Exact values:
- `n'=4`: m=1 `0`; m=2 **`1/71`** (fiber `(0,0,1,1)` adjacent pair; local double `1/81`); m=3 `1/85`; m=4 `11/1131`; cumulative supremum over m≤4 = `1/71`.
- `n'=6`: m=2 **`1/127`**; m=3 `3/451`; cumulative over m≤3 = `1/127`.
- `n'=8`: m=2 **`1/199`**; cumulative over m≤2 = `1/199`.

At `n'=4`, report's Cauchy-Schwarz channel lower bound `κ≥1/(2n'+1)²=1/81` is the exact value of the **local double** mode, but the larger adjacent-pair mode gives `1/71`. Therefore:

**Necessary-constant corollary (`PROVED`).** For the 1D product-Gaussian SDPI testbed, `n'² sup_{m≤2}κ ≥ n'²/[2(n'+2)²−1] → 1/2`. Any claimed compressed bound `κ≤K/n'²` valid for all product-Gaussian blocks must have `K≥1/2` asymptotically. Hence a claimed version with `K=1/4` (the local-double / report channel constant) is **refuted** (`COUNTEREXAMPLE`). This says nothing against actual SU(2) Wilson, where the constant is unproved.

**Conjecture (`OPEN`).** For all legal `n',L` and all product-Hermite fibers, `sup_{m,β} κ_β = 1/[2(n'+2)²−1]` (attained by the `m=2` adjacent-pair fiber); equivalently `n'² sup κ → 1/2`. Exact exhaustion proves this for `n'=4, m≤4`, `n'=6, m≤3`, `n'=8, m≤2`; no general all-chaos proof is obtained here.

### 4.2 Status of compressed bounds (`OPEN` for actual SU(2))

- For actual 4D SU(2) Wilson and intermediate non-Wilson tower laws, the exact compressed criterion `κ≤K/n'²` plus uniform `α_D` (report/134) remains `OPEN`; nothing in this testbed proves it (the product-Gaussian constant `1/2` is a testbed fact, not an SU(2) estimate).
- `PROVED` (testbed): exact `κ_β` values, exact local and adjacent formulas, and the `K≥1/2` necessity.
- `COUNTEREXAMPLE` (testbed): `K<1/2` compressed claims; first/chaos-2/chaos-3 truncation upper bounds; RP-only compressed bounds (next section).

---

## 5. Non-Gaussian reflection-positive leakage (`PROVED` in report model class; `COUNTEREXAMPLE` to RP-only bounds)

Take the report dense reflection-positive block/fibre Gaussian model: `2N` variables `x=(c_1..c_N,d_1..d_N)`, `Cov(x)=C=I_{2N}+N^{-1}J_{2N}`, coarse algebra generated by `c`, fine cubes containing `V` blocks, `ρ=V/N`. report proved (`QUOTE`) the constant-sector blocks:
```
A=(ρ+γ)/2,  C=(−ρ+γ)/√12,  D=(5ρ+γ)/6,  γ=ρ²/(3−2ρ),  r=γ/ρ=ρ/(3−2ρ),
κ=C²/(AD)=(1−r)²/((1+r)(5+r));   at ρ=1/16: κ=675/3619.
```
(Exact values at `ρ=1/16`: `r=1/46`, `A=47/1472`, `D=77/1472`, `C²=675/2166784`, verified in `rp_nongaussian.py`.)

**Theorem (non-Gaussian RP scale mixtures; `PROVED`).** Let `x=√W g`, where `g~N(0,C)` and `W>0` is an independent scalar with `E W=1`. Then:
1. `x` has the same covariance `C`; `E[(a·x)⁴]=3E[W²](a^TCa)²`. For nonconstant `W` the law is non-Gaussian; e.g. `W∈{1/2,3/2}` equally likely gives `E[W²]=5/4`, excess kurtosis `1/4>0`.
2. `x` is reflection-positive: conditionally on `W`, `x` is Gaussian with covariance `W C`; scaling by `√W` preserves `⟨θf,f⟩` (the cross-covariance `C_{A,θA}=N^{-1}J≥0` scales by `W>0`), and a positive mixture of RP measures is RP. (Scope: uses report's block/fibre RP criterion; not a proof about compact SU(2) Wilson.)
3. On `span{e_c,e_d}`, `Q(e_c)=e_c`, `Q(e_d)=e_c/2` for every `N,W` (same Gaussian linear regression), and every linear conditional variance scales by `E[W|x_out]`, whose average is `E W=1`; hence `E'`, `B`, and `A` restricted to this invariant linear sector scale by `E W=1`. The Riesz blocks `A,C,D` are consequently identical to the Gaussian ones, and **`κ=675/3619`** for every such non-Gaussian RP mixture, independent of `N,n'`.
4. Therefore non-Gaussian RP alone does not imply `κ≤K/n'²`; the nonlocal dense mechanism of report survives arbitrary Gaussian-scale non-Gaussianity. `COUNTEREXAMPLE` to any RP-only compressed bound; no claim about local or Wilson laws.

`rp_nongaussian.py` checks all exact rational identities (`logs/rp_nongaussian.log`). A local non-Gaussian RP control (1D Ising block-product channel, `M=8,L=4,n=2,n'=4`) was independently run from report: at `β_Ising=0.25`, `α=1.192541, β=1.002277, δ=0.016560, ε_D=0.001871, ℓ=0.000623` (`NUMERICAL`, quoted from `the working archive` run; not new here); it shows nonzero non-Gaussian RP leakage in a local model but no persistent-`κ` claim.

---

## 6. Comparison to Cohen one-phase hierarchy (`QUOTE`/scope only)

Cohen, *One phase or many?* (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`; report verified metadata only, `CLAIMED`, not replayed here) reports Lean-checked equivalences inside the an external public claim existence hierarchy: one phase ↔ clustering of the lattice limit ↔ unique heat-invariant vector ↔ character space ≤1 point, with phase distinctions only via condensates. That hierarchy classifies vacuum/phase uniqueness and does not provide a quantitative split-inequality or compressed-`κ` estimate. Our finite product-Hermite blocks are finite-volume Gaussian testbeds with no phase transition/uniqueness question; we do not identify the testbed `H_c/H_v` split with Cohen's character-space state/observable definitions. No gap/SDPI input is taken from Cohen.

---

## 7. Integration of verified report findings and external credits

report's verified survey (`the working archive`, snapshot 2026-12-23 04:20Z) found **no external 4D weak-coupling input closing `E/H1/H2/P` or SDPI**. Relevant calibration only:
- **Piazza-Shen arXiv:2610.35286** (2D SU(N) volume-uniform LSI all couplings via two-scale disintegration); **Shen arXiv:2611.39042** (anisotropic semi-strong couplings); **Nissim arXiv:2510.22788** (U(N) large-N); **Misumi arXiv:2612.00849** (R²×T² 't Hooft flux); all not 4D R⁴ weak coupling.
- **rStation** AI-generated strong-coupling LSI/purity papers #2/#4/#10/#11 (`β_W<9/56` etc.) are `CLAIMED`, unrefereed, fixed-spacing only; not inputs here.
- **Grover arXiv:2611.07400** and an external public claim Haldane purity bootstrap; **Francescato** Hexagon `2612.00919v3`, `2612.03348v2` (3D SU(2), not 4D); **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (3D abelian Higgs, Apache-2.0); **Yi Yu** Zenodo 25530047 (SU(3) plaquette certificates, no YM gap).
- Official baseline: Clay "Unsolved"; KITP 3rd/4th statements; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no unique infinite-volume limit, no mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence; do not copy).
No external theorem is used in the exact blocks above.

---

## 8. Files, reproducibility, limitations, OPEN items

- `src/exact_blocks.py` → `logs/exact_blocks.log` (and `logs/exact_L10_n3_m3.log`): exact rational product-Hermite block engine, local/adjacent mode theorems, exact tables, exact block assertion checks (prints `ALL EXACT BLOCK CHECKS PASS`).
- `src/rp_nongaussian.py` → `logs/rp_nongaussian.log`: exact report Gaussian block, non-Gaussian two-point scale-mixture moments, constant-sector scaling identities (prints `ALL NON-GAUSSIAN RP LEAKAGE CHECKS PASS`).
- `src/explore_hermite.py`: exploratory precursor (kept for audit trail; authoritative engine is `exact_blocks.py`).
- Reproduction: from this directory run `python3 src/exact_blocks.py` and `python3 src/rp_nongaussian.py`.

**Limitations / OPEN.**
1. Testbeds are 1D Gaussian / Gaussian-scale-mixture finite-dimensional; nothing is a 4D SU(2) Wilson proof or counterexample.
2. All-chaos product-Gaussian supremum `κ_max=1/[2(n'+2)²−1]` is exact-verified only in finite ranges; general all-chaos proof `OPEN` (`PROOF SKETCH WITH GAPS` via fiber formulas).
3. Results for `n'=4,6,8` exact; larger `n'` adjacent-pair formula proved/verified in code algebra, full fiber exhaustion for larger `m` not done (`OPEN`).
4. report/134 independent results are credited as corroboration; they were not copied.
5. Non-Gaussian RP theorem is within report's dense block/fibre Gaussian model class (`PROVED` there); it is not a local Wilson or 4D SU(2) statement.

---

## 9. Public submission status

Pending / to be updated after `the release process/submit_public.py --wave report --slot report`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
