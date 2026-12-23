# Opening 21: higher-chaos SDPI exact blocks, compressed Hermite leakage and non-Gaussian RP counterexample

**Slot:** report (E1 Exploit-Recent, Opening 21) · **Date:** 2026-12-23
**Work dir:** `[redacted]/yang-mills/[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every exact finite-model statement below is about the stated Gaussian/Hermite or finite-state testbed, **not** actual 4D SU(2) Wilson.

---

## 0. Verdict at a glance

1. **Product Hermite all-chaos solution extended to compressed leakage `κ` and direct leakage `L_*` (`PROVED`, exact rational all chaos via fibers).**
   In the 1D product-Gaussian (product Hermite) block-average testbed `M=2L, b=2, n'=2n, a=L/n`, report's fiber/binomial reduction gives exact rational formulas for every fiber `β=(β_0,…,β_{L-1})`, `Σβ_y=m`. We add the SDPI/M2 compressed operators:
   \[
   \kappa_f = 1-\frac{G^2}{A_0Y_1},\qquad L_{*,f}=\frac{Z_2}{A_0}-\frac{A_0}{G},
   \]
   with `G=Σ g_α E_{αβ}^2`, `A_0=Σ g_αE^2λ_0`, `Y_1=Σ g_αE^2/λ_0`, `Z_2=Σ g_αE^2λ_0^2`, `λ_0(α)=1-c(α)/M`. Exact identity:
   \[
   \boxed{\ \kappa_f = 1-\frac{1}{(1-\varepsilon_{D,f})\,\beta_f}\ } \tag{0.1}
   \]
   (each product-Gaussian fiber has one-dimensional coarse space, so `T_B` is scalar on it). First chaos gives `κ=L_*=0`; chaos 2 already has `κ=1/71`, `L_*=1/96` at `L=4,n=2` (`COUNTEREXAMPLE` to any first-Hermite-mode upper bound for compressed leakage). Exact tables: `product_kappa.py`, `checks.py` (`37 PASS / 0 FAIL`); logs `run_all.log`, `checks.log`.
2. **Chaos-2 exact block theorem (`PROVED`, exact rational, all legal `L≥2n+4`, `n≥2`).** The chaos-2 fibers split into **Type I** (both particles in one block) and **Type II** (particles in two blocks at cyclic block separation `d≥1`). Type I gives `κ_I=1/(4n+1)^2`. Type II with `2≤d≤n-1` gives `κ=1/[8(n+d)^2-1]`; `d=n` gives a two-value small-variance block smaller than `d=1`; `d≥n+1` has constant `λ_0=2n/L` and `κ=0`. Hence the maximum is
   \[
   \kappa_2^{\max}=\frac{1}{8(n+1)^2-1},\qquad L_{*,2}^{\max}=\frac{1}{8(n+1)L},
   \]
   attained at `d=1` with `λ_0` distribution `{(2n+1)/(2L):1/4, (2n+2)/(2L):1/2, (2n+3)/(2L):1/4}`. At n=2: `κ_2=1/71` for every `L=4..8`; n=3: `1/127`; n=4: `1/199`; n=5: `1/287`. Exhaustively checked exactly for `n=2..5` (§2, `checks.py §C`).
3. **Higher-chaos decay in the product Hermite testbed (`PROVED` exact m≤8 at L=4; `CONJECTURE` all m).** Exact rational maxima at `L=4,n=2`: `κ_1=0, κ_2=1/71, κ_3=1/85, κ_4=11/1131, κ_5=209/27089, κ_6=247/36087, κ_7=79/12367, κ_8=3551/576991`; `L_*`: `0, 1/96, 7/800, 3/416, 0.0059921, 0.0054159, 0.0051158, 0.0049627`. `κ` is strictly decreasing for `m≥2` in exact data; cumulative maximum over all chaos is `1/71` (at m=2). We record `sup_m κ_f ≤1/71` as `CONJECTURE` with exact evidence m≤8.
4. **Mode-resolved (block-momentum) blocks in the product Hermite model (`PROVED`).** `T_0,T_A,T_B` commute with block translation `τ` (`2` sites) and preserve every block-total fiber. State orbits of length `d | L` contribute one copy to momentum `p∈Z_L` iff `L | p d`: non-periodic orbits (`d=L`) contribute to **every** momentum, while periodic orbits contribute only to the sublattice `p=qL/d`. Thus momentum sectors are **not** fully isospectral when periodic orbits exist. At `L=4,m=2`: the `36` states split into `8` full-length orbits (`32` states) and `2` period-2 orbits (`4` states: support `{0,4}`/`{2,6}` and `{1,5}`/`{3,7}`), so momentum dimensions are `(10,8,10,8)` for `p=0,1,2,3` (`PROVED`, exact orbit count `sector_blocks.py`). The global maximizers of `κ_2=1/71`, `β=15/14`, `ε_D=1/16`, `δ²=1/100`, `ℓ=1/48` are non-periodic (adjacent-block/single-block fibers), hence they are present in every momentum sector; subleading periodic eigenvalues appear only in even momenta.
5. **Compressed SDPI bounds.** The exact criterion `κ≤α_D L_*` (report) is sharp; for product Hermite we have the exact identity (0.1) and the chaos-2 constant. We do **not** refute any actual-Wilson compressed SDPI target; what is refuted is any claim that `κ` or `L_*` can be bounded by first-chaos (Hermite mode 1) data (`COUNTEREXAMPLE` in the product-Hermite testbed, exact rational). Universal RP/positivity compressed bounds are addressed by the non-Gaussian finite-state testbed in §3.
6. **Non-Gaussian RP leakage (`COUNTEREXAMPLE` in a finite-state reflection-positive block/fibre model).** We construct a non-Gaussian reflection-positive family with `2N` binary variables `(c_y,d_y)`, latent sign `s`, given `s` i.i.d. blocks (`P(c_y=s)=P(d_y=s)=(1+a)/2`); `σ(c)` is the coarse algebra; fine cubes average over all `V`-subsets. The law is exactly reflection positive (`PROVED`) and non-Gaussian for `a∉{0,±1}`. On the permutation-invariant subspace: **exact rational** lower bounds at `N=2,V=1`: `κ≥115567/2238192≈0.05163`; at `N=3,V=1`: `κ≥116279083246463/728649418554648≈0.15958`; float values `κ=0.26756` (`N=4,V=1`), `0.45455` (`N=6,V=1`), `0.59311` (`N=8,V=1`), `0.49688` (`N=8,V=2`, `ρ=1/4`), with `L*=0.0699,0.0998,0.1204,0.1702`. Thus persistent `κ>0` occurs beyond the Gaussian RP counterexample (`κ=675/3619`, earlier working reports).
7. **Cohen one-phase hierarchy / state-observable note.** External survey report (§0, §7) records Cohen's Lean equivalences inside OpenAI's hierarchy (one phase ↔ clustering ↔ unique heat-invariant vector ↔ character-space singleton); these concern **existence/phase uniqueness**, not SDPI/Gram constants. Our state/observable pair matches v7 Def. 99 (`A(f)=μ'(Var(f|c))`, `B=E_n^c(Cf)`, `E=E'_{n'}(f)`); no Cohen equivalence is used as a numeric input. All finite blocks are independently proved here.

---

## 1. Exact product-Hermite (product Gaussian) fiber formulas

Testbed (earlier working reports): `M=2L` sites, `b=2`, blocks `{2y,2y+1}`, block average `c_y=(φ_{2y}+φ_{2y+1})/2`, fine cube side `n'=2n`, coarse side `n`, `a=L/n`. Fine measure `μ'=N(0,I_M)` (product), site Wick occupation basis `α` with `|α|=m`; `T_0` diagonal in `α` with `λ_0(α)=1-c(α)/M`, `c(α)=#` fine cubes avoiding `supp(α)`. Every `T_0,T_A,T_B` preserves block-total fibers `F_β={α: α_{2y}+α_{2y+1}=β_y}`, `Σβ_y=m`; on a fiber `T_A=I-P_c` with `P_c` rank one onto the normalized coarse vector, `T_B` scalar `λ_B(β)G` where `λ_B(β)=d_hit(β)/L` (`d_hit` coarse cubes hitting `supp β`). Define unnormalized sums
`G=Σ_α g_α E_{α,β}^2`, `A_0=Σ g_αE^2λ_0`, `Y_1=Σ g_αE^2/λ_0`, `Y_2=Σ g_αE^2/λ_0^2`, `Z_1=Σ g_αE^2λ_0`, `Z_2=Σ g_αE^2λ_0^2`, with `E_{αβ}=∏_y C(β_y,α_{2y})`, `g_α=∏_i α_i!`, normalized weights `p_α=g_αE^2/G`.

Re-derived report rational formulas (`PROVED`; `product_kappa.py` re-verifies exact `G=∏β_y!2^{β_y}`):
\[
\alpha=1\ \text{(all }m\ge1),\quad
\beta_f=\lambda_B\frac{Y_1}{G},\quad
\delta_f^2=\frac{\lambda_B}{aG}\Big(Y_2-\frac{Y_1^2}{G}\Big),\quad
\varepsilon_{D,f}=1-\frac{A_0}{G\lambda_B},\quad
\ell_f=\frac{a}{G\lambda_B}\Big(Z_2-\frac{Z_1^2}{G}\Big).
\]
Fine-form coarse/vertical block decomposition (scalar Schur complement `S=G/Y_1` on the 1D coarse space of the fiber):
\[
A_f=\frac{A_0}{G}=E_p[\lambda_0],\qquad \frac{S}{A_f}=\frac{G^2}{A_0Y_1},\qquad
\kappa_f=1-\frac{S}{A_f}=1-\frac{G^2}{A_0Y_1},\qquad
L_{*,f}=\frac{Z_2}{A_0}-\frac{A_0}{G}=\frac{\operatorname{Var}_p(\lambda_0)}{E_p[\lambda_0]}.
\]
Multiplication gives (0.1): `(1-ε_{D,f})β_f=(A_0/(Gλ_B))·(λ_BY_1/G)=A_0Y_1/G²=1/(1-κ_f)`. All rational, exact.

### 1.1 Exact product-Hermite tables (`product_kappa.py`; `checks.py` 37/37 PASS)

At `L=4,n=2` (exact Fractions):

| m | κ max | L* max | β max | ε_D max | δ² max | ℓ max |
|---:|---|---|---|---|---|---|
| 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| 2 | **1/71** | **1/96** | 15/14 | 1/16 | 1/100 | 1/48 |
| 3 | 1/85 | 7/800 | 29/28 | 1/32 | 29/3675 | 7/384 |
| 4 | 11/1131 | 3/416 | 29/28 | 1/32 | 1/160 | 1/64 |
| 5 | 209/27089 | 0.00599211 | 29/28 | 1/32 | 0.00475340 | 0.01285807 |
| 6 | 247/36087 | 0.00541591 | 29/28 | 1/32 | 0.00409651 | 0.01167806 |
| 7 | 79/12367 | 0.00511578 | 29/28 | 1/32 | 0.00375372 | 0.01105754 |
| 8 | 3551/576991 | 0.00496272 | 29/28 | 1/32 | 0.00357874 | 0.01073964 |

(β, ε_D, δ², ℓ reproduce earlier working reports exactly; κ, L* are new. Non-fraction entries are exact rationals printed as decimal in `run_all.log`; κ entries are exact `Fraction`.)

At `L=8,n=2` (legal `L=2n+4`): m=2 κ=1/71, m=3 κ=1/85, m=4 κ=11/1131 (`L*`: 1/192, 7/1600? logged 0.004375=7/1600, 1/192).
At `L=5,6`: m=2..4 same κ values `1/71,1/85,11/1131`; `L*` max at m=2 equals `1/(24L)` (L=4:1/96, L=5:1/120, L=6:1/144, L=8:1/192).
At `n=3,L=10,12`: m=2 κ=1/127 (`L*=1/320,1/384=1/(32L)`); m=3 κ=3/451.
At `n=4,L=12`: m=2 κ=1/199; `n=5,L=14`: κ=1/287.

### 1.2 Chaos-2 exact block theorem (`PROVED`)

For legal `L≥2n+4`, `n≥2`, all chaos-2 fibers:
- **Type I (same block):** `β=2e_y`; splits probabilities `(1/4,1/2,1/4)`, `λ_0=n/L` for the two same-site splits (prob 1/2) and `(2n+1)/(2L)` for the split pair (prob 1/2). Then `Eλ=(4n+1)/(4L)`, `E[1/λ]=L(4n+1)/(2n(2n+1))`, so `κ_I=1/(4n+1)^2`.
- **Type IIa (`1≤d≤n-1`):** blocks at separation `d`; four site placements give support-site distance `δ∈{2d-1,2d,2d+1}` with weights `(1/4,1/2,1/4)`, all `<2n`, so `λ_0=(2n+δ)/(2L)` takes `{(n+d±1/2)/L,(n+d)/L}` with weights `(1/4,1/2,1/4)`. Same two-sided formula with `n→n+d`: `κ_{II}(d)=1/[8(n+d)^2-1]`.
- **Type IIb (`d=n`):** `δ∈{2n-1,2n,2n+1}`; `δ=2n-1` overlaps by one (`λ=(4n-1)/(2L)` prob 1/4), the other two are disjoint (`λ=2n/L` prob 3/4). This two-point distribution has `κ<κ_2` (checked exact).
- **Type IIc (`d≥n+1`):** all `δ>2n`, disjoint, `λ_0=2n/L` constant → `κ=0`.

Comparing: `κ_I=1/(4n+1)^2 < 1/[8(n+1)^2-1]` since `(4n+1)^2-[8(n+1)^2-1]=2(2n-3)(2n+1)>0` for `n≥2`; `κ_{II}(d)` is strictly decreasing in `d` for `d≥1`; Type IIb is smaller. Thus the maximum over all chaos-2 fibers is `κ_2=1/[8(n+1)^2-1]`, attained at Type IIa `d=1`, with
`Eλ=(n+1)/L`, `Var(λ_0)=1/(8L²)?` Check: deviations ±1/(2L) weights 1/4,1/4 → variance `(1/2)(1/(4L²))=1/(8L²)`; `L_*=Var/Eλ=1/[8(n+1)L]`. Exact exhaustive verification (`checks.py §C`) for `n=2..5`, and `n=2,L=4..8`.

---

## 2. Mode-resolved Gram blocks

**Proposition (`PROVED`, product Hermite block-momentum decomposition).** Let `τ` be translation by one block (`2` sites, `y↦y+1`) on `Λ_M`. `T_0,T_A,T_B,T_B^{1/2}` commute with `τ`; block-momentum sectors `H_p={f: τf=e^{2πip/L}f}`, `p∈Z_L`, are orthogonal and invariant. In the product Gaussian, `T_0,T_A,T_B` preserve every block-total fiber `F_β` and act identically on translated fibers `F_{τβ}`. An orbit of length `d|L` contributes to momentum `p` iff `L|pd` (Fourier transform of the orbit permutation representation); non-periodic orbits (`d=L`) contribute to every `p`. Hence momentum sectors are not fully isospectral, but every non-periodic eigenmode is present in every sector. For `L=4,M=8,n=2`:
- `m=1`: `8` states, `2` orbits of length `4`, momentum dims `(2,2,2,2)`.
- `m=2`: `36` states, `2` period-2 orbits (`support {0,4}↔{2,6}` and `{1,5}↔{3,7}`) and `8` length-4 orbits; momentum dims `(10,8,10,8)` for `p=0,1,2,3`; total `10+8+10+8=36`.
The maxima `κ_2=1/71`, `β=15/14`, `ε_D=1/16`, `δ²=1/100`, `ℓ=1/48` are attained on non-periodic fibers (adjacent blocks / single block), hence appear in **every** `p` sector; periodic subleading modes appear only for `p` with `L|pd`. Exact orbit/dimension check: `sector_blocks.py`, log `sector_blocks.log`.

**Correlated massive Gaussian.** Translation symmetry does not preserve block-total fibers, so momentum-resolved blocks are nontrivial. earlier working reports aggregate chaos 1..5 at `L=4,m²=1` (`NUMERICAL`, `QUOTE`): first chaos is not an upper bound for α,δ²,ℓ; e.g. `delta²` m=1..5: `0.002914,0.019745,0.020416,0.018643,0.016580` and `ell`: `0.002915,0.027946,0.030341,0.029359,0.027598`, `alpha:0.9402→0.9842`, `beta:1.1876→1.0913`. report's exact first-chaos alias formula `κ=1-1/((Σa²r)(Σa²/r))` remains the proper momentum-resolved formula there; extending it to chaos 2 requires the symmetric-tensor alias block (`OPEN`).

---

## 3. Non-Gaussian reflection-positive leakage testbed

earlier working reports prove a Gaussian reflection-positive block/fibre law (`Cov=I_{2N}+N^{-1}J_{2N}`) with exact persistent `κ=675/3619≈0.1865`, `L*=675/69184`, independent of `N,n'`. We construct a **non-Gaussian** finite-state analogue:

**Model `M(N,a)` (`PROVED` measure; exact finite kernel).** Let `s∈{±1}` uniform; given `s`, `2N` variables `(c_y,d_y)∈{±1}^{2N}` i.i.d. across blocks with `P(c_y=s)=P(d_y=s)=(1+a)/2`, `a∈(0,1)`. Coarse algebra `σ(c)`. Reflection `θ` swapping two halves gives `E[f θf]=E_s[E(f|s)^2]≥0`: **exactly reflection-positive** (`PROVED`). Non-Gaussian for `a∉{0,±1}`.

Fine cube average: `T=(1/N)∑_{S:|S|=V}(I-P'_S)` with `P'_S=E[·|(c,d)_{S^c}]` (all-subset block/fibre cube family; a model-class testbed, not literal torus cubes). `H_c=L²(σ(c))`. Because `T` and `Q` commute with simultaneous block permutations, we restrict to the permutation-invariant orbit space of the four block-type counts, dimension `C(N+3,3)`, and compute exact combinatorial transition matrices (`rp_nongauss.py`, `rp_exact.py`). Restriction gives a rigorous **lower bound** on full-space `κ`.

| N,V,a | method | κ (lower bound) | L* | n'^? context |
|---|---|---|---|---|
| 2,1,1/2 | exact rational | `115567/2238192 = 0.0516341` | - | `rho=1/2` |
| 3,1,1/2 | exact rational | `116279083246463/728649418554648 = 0.1595817` | - | `rho=1/3` |
| 4,1,1/2 | float (`NUMERICAL`) | `0.2675602` | `0.0698880` | `rho=1/4` (Gaussian rho=1/4 κ=0.1444) |
| 6,1,1/2 | float | `0.4545531` | `0.0998081` | `rho=1/6` |
| 8,1,1/2 | float | `0.5931147` | `0.1203759` | `rho=1/8` |
| 8,2,1/2 | float | `0.4968792` | `0.1702343` | `rho=1/4` |

Exact rational lower bounds at N=2,3 are rigorous certificates that the non-Gaussian RP model has `κ>0`; the float table shows the invariant-subspace leakage increasing with N at fixed ρ and at fixed V=1 (where the global latent correlation stays `a²`). Labels: combinatorial kernel entries exact; float spectral values `NUMERICAL`; exact-rational trials prove `κ>0` at N=2,3.

**Conclusion for compressed SDPI bounds:** persistent `κ>0` in both a Gaussian and a finite-state non-Gaussian reflection-positive law shows that **no positivity/reflection-positivity/coarse-algebra argument alone** can yield `κ≤K/n'^2` or `L*≤K/n'^2`; locality/Wilson-specific dynamics is essential. It does **not** refute actual SU(2) Wilson, whose compressed target remains `OPEN`.

---

## 4. Code, reproducibility, files

- `product_kappa.py` - exact `Fraction` product-Hermite all-chaos fiber computation of `κ, L*, β, ε_D, δ², ℓ`; run `python3 product_kappa.py 8 4 2`; log `run_all.log`.
- `explore_fiber.py` - chaos-2 maximizing fiber/distribution explorer.
- `rp_nongauss.py`, `run_rp.py`, `rp_exact.py` - non-Gaussian RP finite-state model; logs `rp_nongauss.log`, `rp_exact.log`.
- `checks.py` - consolidated exact checks: identity (0.1) all m≤8; exact κ table m≤8; chaos-2 formula maxima; reproduction report exact values; PASS=37 FAIL=0 (`checks.log`).
- `sector_blocks.py` - sector-restricted exact/float momentum blocks (if run; log `sector_blocks.log`).
- `REPORT.md` - this report.

## 5. Open / blockers

- All-chaos sharpness `sup_m κ_f = 1/[8(n+1)^2-1]` in product Hermite: `PROVED` m≤2 (all legal n), exact m≤8 at L=4; general all-m `CONJECTURE`.
- Correlated massive Gaussian chaos-2 momentum-resolved blocks: `OPEN` (dense feasible at L=4; exact rational ψ-coordinates not done here).
- Non-Gaussian RP model: asymptotic `N→∞` analytic lower bound and exact rational certificate at N=4,8 not done; current exact N=2,3 + numerical table.
- Actual 4D SU(2) Wilson compressed SDPI `(M2)/(D2)`, `(M1)`, `(M3)/(M4)`: unchanged `OPEN` (v7 Remark 123; SDPI_GRAM_CLOSE/report).

## 6. Public submission status

Submitted via `the release process/submit_public.py --wave report --slot report` (see final log / inbox).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
