# report - Opening 16: Direct `X_avg` via `(LD)+(SC)` - erratum, counterexample extensions, and aspect constants

**Slot:** report (B3 Breach-Constructive/Adversarial, Opening 16). **Date:** 2026-12-23.
**Scope:** sector/layer route `(LD)+(SC) ⇒ (X_avg)` of report (`research/XAVG_DIRECT.md`), with inputs report..100 (Opening 11), report/167/169 (aspect), and report (long-correlation testbed).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `ERRATUM`, `QUOTE`.

---

## 0. Verdict at a glance

1. **`ERRATUM` + `PROVED`: report's long-correlation massive-Gaussian `(SC)` failure does not exist asymptotically.** For the exact model of report Part B (`N=2V` cycle, `Q=m²I+Δ_cycle`, `m²=1/V²`, `F=Σ_y c_y`, aligned cube length `V`, `n'=2V`, `ρ=1/2`), the exact discrete solution gives `||g||²=D(V)` and layer norms `D(V-2r)-D(V-2r-2)` with
   \[
   D(\ell)=\frac1{m^2}\Big[\ell-\frac{2q(1-q^\ell)}{(1-q)(1+q^{\ell+1})}\Big],\qquad q=e^{-\alpha},\quad \cosh\alpha=1+\frac{m^2}{2}.
   \]
   Exact `Fraction` values at `V=4,8` reproduce report's `C_sec=4966/697`, `56239527991347215/4978174337955682`; floats to `V=65536` converge to
   \[
   \boxed{\ \lim_{V\to\infty}C_{\rm sec}=\frac{4f'(1)}{(1-\rho)f(1)},\quad f(x)=x-2\tanh(x/2),\ }
   \]
   which at `ρ=1/2` is `8 f'(1)/f(1) = 22.5487055974…` (not `3.3√V`). Thus this witness is bounded, `V`-uniform, and report §0(5)/§3.2's claim “`≈3.3√V`, hence no `n'`-uniform `(SC)` constant in the long-correlation regime” is **refuted for its own witness**. `PROVED`.
2. **`NUMERICAL` (full first chaos):** full first-chaos generalized optimum over all linear `F` and all `N=2V` cube translates coincides with `F=Σ c_y` (normalized eigenvector overlap `1.0000` for `V=2..16`) and stays bounded by the same limit `22.5487`; no first-chaos observable produces growth. All-chaos boundedness is `OPEN`, but the claimed counterexample mechanism is dead.
3. **`PROVED` hidden-block extension:** hidden-block `(SC)` counterexample saturates `λ=1`, `C_sec=n'` for **every aspect ratio `L=m n` with `m≥2`** and in **`d=2`**, not just minimal 1D; exact Fraction checks `d=1 m=2,3,4`, `d=2 m=2,3`, `n=2,3,4`. Coarse toy law (non-Wilson).
4. **`PROVED` local full-support counterexample with bounded aspect:** a strictly positive **nearest-neighbour** 1D Gaussian Gibbs law with period-`n` weak seams (`W` internal, `ε>0` seam, `L=2n`, cube `n`, aspect `2`, range `1`) has `C_sec→2n` as internal conductance `W→∞` for every fixed `n` (limiting block-constant covariance gives `λ=1` on the two aligned cubes, `g_x→0` on shifted cubes). Hence `C_sec` can be made arbitrarily large while range `=1`, aspect `=2`, full support; no `(SC)` bound follows from locality + full support + bounded aspect alone. `PROVED` (finite-dimensional continuity) + `NUMERICAL` table `n=3..8`; breaks 1-step translation invariance (period `n` seams), essential here.
5. **`PROVED`: aspect constants settled for the product benchmark and unnormalized implication.** (i) Product single-link covering constant `C_sec^(1)=n'M_e/T→2(d+1-ρ)/(1-ρ)` is **independent of torus aspect** `L≥n'+4` (local depth histogram has no `L`). (ii) The unnormalized `(SC)⇒(G_Σ)` aspect factor `(bL/n')^d` is **asymptotically sharp on product measures**: `k` same-direction links with disjoint `T`-sets (spacing `n'+1` in path direction, `n'` in others) give `k~ (2L/(n'+1))(2L/n')^{d-1}~(bL/n')^d` and achieve `C_sec (bL/n')^d n'^{d-1}` with ratio `→1` as `n'→∞` (exact packing/ratio checks for `d=1,2,4`; `0.9960` at `n'=2000`). (iii) No-bypass factor `(bL/n')^d` is sharp on product measures because the full-support ANOVA character has `||A||=|X'|` (`T(x)` proper, exact count check); minimal-torus values `(2+8/n')^4≤256→16` unchanged.
6. **`NUMERICAL` product singleton-max check in 4D:** exhaustive over all `16,383` relative pairs at `n'=4, L=8` (v7 base-in-cube geometry, `ρ=1/2`): no pair beats single-link ratio `79/20=3.95`. General `d≥2` singleton-max remains **OPEN**/conjecture.
7. **Actual 4D SU(2) Wilson:** no unconditional `(LD)`, `(SC)`, `(X_avg)`, or `(BL)` at `β_W>0` or along tuning; no breakthrough claim is made. Remaining pair: general-layer `(LD)` (`Δ_{x,r}D_xΔ_{x,r}` / `(LLD)`/`(D2-op)`) and Wilson-specific mixing for `(SC)`.

---

## 1. Exact erratum: long-correlation periodic massive Gaussian (report Part B)

### 1.1 Exact Gaussian reduction (`PROVED`)

Take `N=2V` coarse sites on a cycle, precision `Q=m²I+Δ_cycle`, `m²=1/V²`, covariance `C=Q^{-1}`. Let `S={0,…,V-1}` (cube length `V`, depth `min(j,V-1-j)`), `F=Σ_i c_i`. For a coordinate set `A`, residual coefficient `v=1-k` satisfies `Cv=w` with `w` supported on `S` and `(Qw)_i=1` on `S`, `w=0` outside `S`. On interval length `ℓ`:
\[
w_i=\frac1{m^2}\Big[1-\frac{q^i+q^{\ell+1-i}}{1+q^{\ell+1}}\Big],\qquad
D(\ell):=\sum_{i=1}^\ell w_i=\frac1{m^2}\Big[\ell-\frac{2q(1-q^\ell)}{(1-q)(1+q^{\ell+1})}\Big],
\]
`q=e^{-α}`, `cosh α=1+m²/2`. Then `||g||²=D(V)`; layer `r=0,…,V/2-1` has squared norm `D(V-2r)-D(V-2r-2)`; `C_sec=2V·Σ_r ρ^r norm_r / D(V)`. Exact `Fraction` matrix inversion reproduces report (`V=4`: `||g||²=2624/305`, `C_sec=4966/697=7.124821…`; `V=8`: `||g||²=1035166208/19460545`, `C_sec=56239527991347215/4978174337955682=11.297219…`), formula matches within `10^{-9}` (`checks.py`).

### 1.2 Asymptotic limit (`PROVED`)

`α=1/V+O(V^{-3})`, `D(ℓ)=V²[ℓ-2V tanh(ℓ/(2V))+O(1)]` for `ℓ=xV`. Thus `D(V)=V³f(1)+O(V²)`, `f(x)=x-2 tanh(x/2)`, and fixed `r`: `D(V-2r)-D(V-2r-2)=2V²f'(1)+O(rV)+O(V)`. Summing `Σ_rρ^r` gives `2V²f'(1)/(1-ρ)+O(V)`, hence `C_sec→4f'(1)/((1-ρ)f(1))`. Numerically `f(1)=0.0757656855…`, `f'(1)=0.2135522670…`, `8f'(1)/f(1)=22.5487055974…` (`ρ=1/2`). Table (`src/long_corr_gauss.py`, `logs/long_corr_gauss.log`):

| `V` | 4 | 8 | 16 | 24 | 64 | 256 | 1024 | 4096 | 16384 | 65536 | `∞` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `C_sec(ρ=1/2)` | 7.1248 | 11.2972 | 15.4899 | 17.4723 | 20.4657 | 22.0075 | 22.4121 | 22.5145 | 22.5401 | 22.5466 | **22.5487** |

The growth to `V=24` (`≈3.3√V`) is a finite-size transient. `C_sec` stays below `23`, `O(1)` in `V`, not `√V`. report §0(5), §3.2's “no `n'`-uniform `(SC)` constant in the long-correlation regime” is **ERRATUM**.

### 1.3 Full first-chaos check (`NUMERICAL`)

On `L=N=2V`, summing all `N` cube translates `T(x)={x,…,x+V-1}`, exact linear Gaussian projections in Cholesky coordinates (`src/long_corr_allF.py`), generalized top eigenpair `(Q1,Q0)`: for `V=2,4,6,8,10,12,14,16` top eigenvector overlap `1.0000` with `F=Σ c_y` and `C_sec_first=4.0000,7.1248,9.4868,11.2972,12.7107,13.8344,14.7432,15.4899`, matching the single-vector table. First chaos uniformly bounded by `22.5487…`. Higher chaos uniform boundedness is **OPEN**.

---

## 2. Hidden-block `(SC)` counterexample: arbitrary aspect and dimension

**Theorem (`PROVED`, coarse toy law; not Wilson).** Let `d≥1`, `L=m n`, integer `m≥2`, torus `Z_L^d`, blocks of side `n` (`m^d` blocks), independent Rademacher `Z_b`, `c_site=Z_{block(site)}`, `F=Σ_b Z_b`. Cube `T(x)=∏_j{x_j,…,x_j+n-1}`, depth `min_j min(p_j,n-1-p_j)`. Then for every `ρ∈(0,1)`, aspect `m≥2`, `n≥1`: aligned cubes (`x_j∈{0,n,2n,…}`) have `T(x)` one block, exterior reveals all other `Z`'s, shell `0` (`∂T`) lies in block and reveals its `Z`, so `g_x=Δ_{x,0}F` and `Δ_{x,r}F=0` for `r≥1`; non-aligned cubes have exterior intersecting every block (a block side `n` disjoint from exterior would be contained in shifted cube of same side `n`, forcing alignment), so `g_x=0`. Hence `Q_0=Q_1=m^d`, `λ=1`, `C_sec=n'·λ=n'` (toy `n'=2n`) saturates the trivial cap for every aspect/dimension. Exact `Fraction` verification (`src/hidden_island_ext.py`, `logs/hidden_island_ext.log`): `d=1 m=2,3,4 n=2,3,4` all `Q0=Q1`, `λ=1`; `d=2 m=2,3 n=2,3` all `Q0=Q1`, `λ=1` (`Q0=4` resp. `9`). Extends report to arbitrary aspect and 2D; non-Wilson/non-full-support; aspect/dimension do not rescue generic `(SC)`.

---

## 3. Full-support nearest-neighbour Gaussian Gibbs family with bounded aspect

**Definition.** On `Z_{2n}` (`L=2n`, cube length `n`, aspect `2`, `n'=2n`), let `Q(W)` be precision of a 1D Gaussian Markov chain with mass `m_0²=1`, internal conductance `W` on `2(n-1)` edges inside blocks `B_0={0,…,n-1}`, `B_1={n,…,2n-1}`, conductance `ε>0` on seams `(n-1,n)`, `(2n-1,0)`. `Q(W)` positive definite: strictly positive, nearest-neighbour (range 1), full support, period-`n` (two blocks).

**Limit theorem (`PROVED` via finite-dimensional continuity).** For fixed `n`, as `W→∞`: `Q(W)^{-1}` converges to rank-2 block-constant covariance `C_∞` (Schur complement from `m_0²` per site and seam `ε`); all Gaussian projection matrices and quadratic forms on the fixed `L`-dimensional linear space depend continuously on `C(W)` (ratios of determinants/cofactors); in the limit aligned cubes `T(0)=B_0`, `T(n)=B_1`: exterior reveals only other block constant, shell `0` (two endpoints) equals block constant and reveals it, so `g_x=Δ_{x,0}F`; shifted cubes exterior meets both blocks so `g_x=0`. Thus `λ=1`, `C_sec=2n`. Therefore `lim_{W→∞}C_sec(n,W,ε)=2n` for every `n,ε>0`; choosing `W=W_n` large gives `C_sec→∞` with **range 1, full support, bounded aspect 2** (`W_n` grows; breaks 1-step translation invariance, essential here). Numeric (`src/weakseam_gauss.py`, `logs/weakseam_gauss.log`, full linear optimum and `F=Σ c_i`, `m_0²=1`, `ε=1`):

| `n` (`n'=2n`) | `W=1` | `10` | `100` | `1000` | limit target |
|---:|---:|---:|---:|---:|---:|
| 3 (6) | 5.4615 | 5.7847 | 5.9653 | 5.9963 | 6 |
| 4 (8) | 6.5714 | 7.2402 | 7.8310 | 7.9804 | 8 |
| 5 (10) | 7.3214 | 8.3731 | 9.5237 | 9.9387 | 10 |
| 6 (12) | 7.8484 | 9.2411 | 10.9919 | 11.8532 | 12 |
| 8 (16) | 8.4086 | 10.3527 | 13.1980 | 15.4618 | 16 |

(`ε=0.2` table in log approaches same limits slightly faster.) No uniform `(SC)` constant follows from locality + full support + bounded aspect alone; stationarity/translation invariance or uniform mixing bound on couplings is required. Gaussian coarse toy, not actual Wilson.

---

## 4. Aspect constants settled

1. **Product single-link covering constant (`PROVED`, exact Fractions).** In v7 base-in-cube geometry, `T=(n'+1)n'^{d-1}` and `G_r=(n'-2r-1)(n'-2r)^{d-1}` are local and contain no torus aspect `L` (legal `L≥n'+4`). Hence `M_e=T-(1-ρ)Σ_{r≥1}G_rρ^{r-1}`, `C_sec^(1)=n'M_e/T→2(d+1-ρ)/(1-ρ)`, independent of aspect. At `ρ=1/2`: `d=1,2,4 → 6,10,18`. Exact values (`d=4`: `79/20, 6.9774, 10.4913, 15.5306, 17.3365` at `n'=4,8,16,64,256`) in `logs/aspect_settle.log` §1.
2. **Unnormalized `(SC)⇒(G_Σ)` factor `(bL/n')^d` asymptotically sharp on product measures (`PROVED` asymptotic + exact packing checks).** From `(SC)` and `||g_x||²≤||F||²`, `|X'|=(bL)^d`: `Σ_{x,r}ρ^r||Δ_{x,r}F||² ≤ C_sec (bL/n')^d n'^{d-1}||F||²`. Take product ANOVA component on `k` same-direction coarse links with pairwise disjoint `T(x)`: path direction cube-start interval length `n'+1`, others `n'`; parity-compatible `u`-spacing `n+1` (direction `0`) and `n=n'/2` (others, `n'=2n`) gives
   \[
   k(n',L)=\Big\lfloor\frac{L}{n+1}\Big\rfloor\Big\lfloor\frac{L}{n}\Big\rfloor^{d-1},\qquad
   k\sim\frac{2L}{n'+1}\Big(\frac{2L}{n'}\Big)^{d-1}\sim\Big(\frac{bL}{n'}\Big)^d
   \]
   (`b=2`). On this component `N_A=kT`, `M_A=kM_e`, `||F_A||=1`, ratio `kM_e/n'^{d-1}~C_sec(bL/n')^d`. Exact `Fraction` checks: ratios `0.8789, 0.8965, 0.8998` at `L=128,512,4096` (`n'=8`, tending to parity constant `0.9`), and `k/(2L/n')^4=0.9960` at `n'=2000,L=10010`; `n'→∞` gives ratio `→1`. No smaller aspect exponent/constant valid for `(SC)⇒(G_Σ)`.
3. **No-bypass factor sharp (`PROVED`).** On product measures full-support ANOVA character `F=∏_{all links}c_e` has `g_x=F` for every cube `x` whenever `T(x)` omits at least one link (true for `4L^4>(n'+1)n'^3` at legal `L≥n'+4`; checked `n'=4..1024`). Hence `⟨F,AF⟩=|X'|`, `||A||=|X'|`, and `C_∂≤B(bL/n')^d` sharp; minimal torus `L=n'+4`, `b=2` gives `(2+8/n')^4∈(16,256]`, max `256` at `n'=4`, limit `16`.
4. **H2/dyadic consumer constants unchanged** (`PROVED-CONDITIONAL`, earlier working reports/096): `B_dir=C_L²q²C_sec/(1-ρ)`, `K=B_dir+800√(B_dir/ϖ)`, `C_B≤1+K/√n'` for `n'≥K²`, dyadic product `≤exp((2+√2)K/√N_1)`; `ϖ=1-α_4` only in `|β_W|<64/357`.
5. **4D product singleton-max (`NUMERICAL` extension / `OPEN` proof).** Exhaustive all `16,383` relative pairs in v7 geometry `d=4,L=8,n'=4,ρ=1/2` gives max at singleton `79/20`; no pair beats it (`logs/pair_cover_search.log`). General `d=4` multi-link singleton-max remains **OPEN**; single-link values are certified lower bounds only.

---

## 5. Status table

| Item | Result | Label |
|---|---|---|
| report long-correlation Gaussian exact `D(ℓ)` formula; exact `V=4,8` Fractions reproduced | §1.1, `checks.py` | `PROVED`/`QUOTE` |
| Limit `C_sec→4f'(1)/((1-ρ)f(1))=22.5487056…` at `ρ=1/2`; kills `≈3.3√V` claim | §1.2, table, `logs/long_corr_gauss.log` | `PROVED` / `ERRATUM` to report §0(5),§3.2 |
| First-chaos optimum over all linear `F`, all cube translates = `F=Σ c_y`; bounded by 22.55 | `src/long_corr_allF.py` | `NUMERICAL` |
| Higher chaos boundedness in same Gaussian | not proven | `OPEN` |
| Hidden-block `(SC)` saturation `C_sec=n'` for all aspects `m≥2`, all `d` | Theorem §2; exact `d=1,2` Fractions | `PROVED` (toy) / `COUNTEREXAMPLE` |
| Weak-seam nearest-neighbour Gaussian: `lim_{W→∞}C_sec=2n`, bounded aspect 2, range 1, full support | §3; table + continuity proof | `PROVED` (toy) + `NUMERICAL` table |
| Product single-link constant and aspect independence | §4.1 | `PROVED` |
| `(SC)⇒(G_Σ)` aspect factor `(bL/n')^d` asymptotically sharp on product measures | §4.2, packing checks | `PROVED` asymptotic |
| No-bypass factor `(bL/n')^d` sharp; minimal `(2+8/n')^4≤256→16` | §4.3 | `PROVED` |
| 4D product singleton-max (all subsets) | exhaustive pairs `n'=4`; general not proved | `NUMERICAL`/`OPEN` |
| Actual 4D SU(2) Wilson `(LD)` general layers, `(SC)` uniform, `(X_avg)`, `(BL)` | unchanged; report pair remains | `OPEN` |
| No top-tier/a candidate result/Clay claim | - | - |

---

## 6. Reproducibility (`the working archive`, pure Python 3 stdlib)

- `checks.py` → `logs/checks.log`: **78 PASS / 0 FAIL** (exact Fraction reproductions, limit, hidden-block `d=1,2`, aspect packing, weak-seam assertions).
- `src/long_corr_gauss.py` → `logs/long_corr_gauss.log`: exact matrix Fractions `V=4,8`; interval formula; floats to `V=65536`; limit.
- `src/long_corr_allF.py` → `logs/long_corr_allF.log`: full first-chaos generalized eigen `V=2..16`; overlap `1.0000`.
- `src/hidden_island_ext.py` → `logs/hidden_island_ext.log`: exact hidden-block `(SC)` `d=1,2`, aspects `m=2,3,4`.
- `src/weakseam_gauss.py` → `logs/weakseam_gauss.log`: weak-seam Gaussian `C_sec` vs `W`, `n=2..8`, `ε=1,0.2`.
- `src/aspect_settle.py` → `logs/aspect_settle.log`: single-link tables, sparse packing ratios, no-bypass checks.
- `src/pair_cover_search.py 4 8 2 1 2` → `logs/pair_cover_search.log`: exhaustive 16,383-pair 4D product search.
Run from `the working archive`: `python3 checks.py > logs/checks.log` etc.

---

## 7. Credit, external context, and limitations

- Primary internal inputs: `research/XAVG_DIRECT.md` (report), `the working archive` (Opening 11), `the working archive` (aspect), `the working archive` (long-correlation model exact fractions/tables). Erratum corrects report §0(5)/§3.2 only; its single-link geometry/other certificates stand.
- External context surveyed in `the working archive` (used only for context; no external estimate enters any proof): Shoal `https://shoal.club/shoal/yang-mills-mass-gap` issues #8, #11; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (cite only, no licence, do not copy); rStation papers #2/#11 forced-Hessian/Bakry-Émery windows `β_W<1/8`, `β_W<9/56` are unrefereed/no explicit licence, `CLAIMED` comparators only, not used; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)); Grover arXiv:2611.07400; Piazza-Shen arXiv:2610.35286; others as report §7. None closes 4D Wilson `(LD)/(SC)/(X_avg)/(BL)`; Clay problem remains **OPEN**.
- Limitations: new counterexamples are coarse/Gaussian/toy laws, not 4D SU(2) Wilson; weak-seam construction requires `W_n→∞` (not uniform in `n`) and breaks 1-step translation invariance; all-chaos `(SC)` for report Gaussian and general `d=4` product singleton-max remain `OPEN`; no Lean/kernel checks.

_End of report report._

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
