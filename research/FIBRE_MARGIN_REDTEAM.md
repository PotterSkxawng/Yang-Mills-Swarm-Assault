# report - R1 Red-Team: Opening 14 (R2 fibre margin α_D and λ_min(D_block))

**Slot:** report · **Role:** R1 Red-Team · **Date:** 2026-12-23 · **Work dir:** `[redacted]/yang-mills/the working archive`

---

## 0. Verdict card

1. **Definitions (fixed; `PROVED`/`QUOTE`).** On the fine torus with coarse map `c`, `U F=F∘c`, `Q=UU^*`, `P=I−Q`, `L'=n'^{-d}\sum_x(I−P'_x)` and block decomposition `L'=[[A,C],[C^*,D]]` on `H_c⊕H_⊥`, the vertical/fibre block is `D_block=P L'P|_{H_⊥}`, and `α_D:=‖D_block^{-1}‖=1/λ_min(D_block)`. The sharp capacity/C_A threshold (free `C_B`) is `α_S:=1/λ_min(S_V)`, `S_V:=D_block−C^*A^{-1}C≤D_block`.
2. **Exact separation `α_D≤α_S` (`PROVED`).** Since `S_V≤D_block`, `λ_min(S_V)≤λ_min(D_block)` and hence `α_S≥α_D`. **Red-team correction:** the report table column called `alpha` (0.940171, 0.961863, 0.974454, 0.980464 for massive chaos m=1..4) is `α_S=1/λ_min(S_V)` (the sharp Schur threshold, computed by its Schur-complement/Lanczos routine), **not** `α_D=1/λ_min(D_block)`. Direct computation (§2) gives `α_D=(0.940171, 0.953498, 0.966349, 0.973027)`, differing by 0.77-0.88% at m=2..4 (strictly `α_D<α_S` for m≥2; equality at m=1, where `λ_min(D)=λ_min(S_V)=117/110`). report's `alpha` must not be quoted as `λ_min(D_block)` or as `α_D` without this correction. Similarly report's label `C_A^min=1/λ_min(D)` is a **necessary lower threshold** (and denominator bound), not the exact `C_A^min`; report already found exact `C_A^min=1` vs `1/λ_min(D)=0.9446` on 2D Z2 at m=0.5.
3. **Exact Gaussian m≤4 computations (`NUMERICAL` + exact rational checks).**
   - **Product scalar Gaussian chaos m=1..4:** `λ_min(D_block)=1.00000000`, `α_D=1` at every tested m (L=4, M=8, n'=4, a=2). For m≤4 full-space dim 330 (coarse 35, fibre 295) Lanczos; `PROVED` exact for scalar product measure **any** chaos m, any n',L: `L'≥I` on mean-zero by ANOVA, so `D_block≥I`; equality is attained by a vertical linear combination of single-site Hermite monomials (exact rational equality vectors for L=2,n'=2,m=1,2: `<v,Tv>=||v||²=2,4`, `Pv=0`). This is a scalar theorem, not a Wilson theorem.
   - **Massive scalar Gaussian m²=1, chaos m=1..4** (`λ_min(D_block)`, `λ_min(S_V)`, `α_D`, `α_S`): m=1 `(1.063636,1.063636,0.940171,0.940171)`; m=2 `(1.048770,1.039649,0.953498,0.961863)`; m=3 `(1.034823,1.026215,0.966349,0.974454)`; m=4 `(1.027720,1.019925,0.973027,0.980464)`. All `λ_min(D_block)>1`; it decreases toward 1 with chaos and with n' (`C_A^min=0.94017→0.97922` for n=2..6, report table → `λ_min(D)=1.0636→1.0212`), bounded below by 1 in all computed massive/product rows.
   - **L-uniformity now actually tested (`NUMERICAL`):** report's script prints a "fixed n'=4 varying L" header but `break`s immediately without running (lines 315-320). We ran it: at n'=4, L=4,6,8,10,12, `C_A^min` is `0.94017094` at m²=1 (8-digit constant), `0.88196326` at m²=0.25, and `0.856941→0.858981` at m²=0.1 (drift <0.24%); `λ_min(D_block)≈1.064-1.167>1`, no L decay.
4. **2D Z2 gauge exact block operator (`NUMERICAL`; 4×2→2×1, n'=2, exact orbit sums):** `λ_min(D_block)=1/C_A^min` is `1.0000` (m=0), `1.0016` (0.2), `1.0587` (0.5), `1.2596` (0.8), `1.3144` (0.90), `1.3287` (0.95), `1.3332` (0.99), monotonically increasing toward `4/3` as m=tanhβ→1; `C_A^min(0.99)=0.7501`, `κ=0.249899`, `L_*=0.333154`, `R_coh=4`. No n'/L decay in the tested toy (only one torus size), and the finite-group limit does not vanish; a continuous-group weak-coupling trial does have vanishing quadratic fluctuations (§0.5).
5. **Wilson trial and vMF/compression lower bound.**
   - **Wilson V2/single-plaquette flat-face trial (`PROVED` finite algebra, report):** in the invariant 3D degree-2 sector `T=[[s,−u,0],[−u,s,0],[0,0,1]]`, `s=1+1/(2n')`, `u=1/(2n')`, so `D_block=diag(s,1)`, `λ_min(D_block)=1` exactly and `α_D=1`, uniformly in n'. `S_V=diag(s−u²/s,1)` with `s−u²/s=(1+2u)/(1+u)>1`, hence `λ_min(S_V)=1` (from the second coordinate) and `α_S=α_D=1` in this trial; the fibre margin survives the flat-face channel without n'-loss.
   - **vMF / one-plaquette variance (`PROVED` exact series / `PROOF SKETCH WITH GAPS` for Wilson):** for the SU(2) von Mises-Fisher law with `E[χ_{1/2}]=2I_2(B)/I_1(B)` (report identity), the exact large-B series for `c=cosθ=χ_{1/2}/2` is `E[c]=1−3/(2B)+3/(8B²)+…`, `Var(c)=3/(2B²)−3/(4B³)+…` (exact Fraction computation; §4). Thus gauge-invariant quadratic fluctuations of a single plaquette/link have variance `Θ(B^{-2})`, not `Θ(B^{-1})`. A single-plaquette test function whose vertical projection has bounded norm gives `⟨f,L'f⟩≤(1+O(1/n'))Var(c)`, i.e. `λ_min(D_block)≲C/β_W²→∞` decay at weak coupling if `B∝β_W|Σ|` (convention-dependent; `B=β_W|Σ|/2` or `4β_W|Σ|`; the `B^{-2}` rate is convention-independent up to constant). **Consequence:** no lower bound `λ_min(D_block)≥λ_0` uniform over all `β_W∈(0,∞)` can hold for continuous SU(2) Wilson; a β-uniform positive fibre margin is **false-by-scaling / `PROOF SKETCH WITH GAPS`** (not an actual-Wilson theorem), while a fixed-β bound `λ_min(D_block)≥c(β_W)>0` remains `OPEN`. The vMF Bakry-Émery/curvature route cannot supply a uniform-in-β bound either: the vMF Hessian `B cosθ` changes sign at `θ=π` (report/NONABELIAN_TESTBEDS), and the curvature/BE window has a hard ceiling `β_W≈1/3` (SC_MIXING_OPT quote). Single-link Poincaré tensorization is known false (two-bit counterexample report; LSI dead report).
6. **Block counterexample catalogue (`PROVED` exact, abstract/non-Wilson):**
   - **S1** (`A=1,C=1/n',D=1/n'²`): weighted `(W)` holds with `K=1`, but `λ_min(D)=1/n'²→0`, `α_D=n'²→∞`, `κ=1`; moreover `S_V=D−C²/A=0`, `α_S=∞`; refutes any implication `(W)⇒M2` without uniform fibre margin.
   - **S2** (`A=1,C=1,D=n'²`): M2 holds `κ=1/n'²`, `λ_min(D)=n'²`, `α_D=1/n'²→0`, but weighted quotient `n'²C²/A=n'²→∞`; shows `(W)` is strictly stronger than M2 unless `D_block` also has an upper/τ bound.
   - **RP all-to-all Gaussian** (`Cov=I+N^{-1}J`, ρ=1/16): constant-sector `A=47/1472`, `D=77/1472≈0.05231`, `C²=675/1472²`, so `λ_min(D)≤77/1472`, `α_D≥1472/77≈19.117`; `S_V=2/47`, `α_S≥47/2=23.5>α_D`; `κ=675/3619>0` persists as n'→∞, `(W)` fails. Finite fibre gap does not rescue leakage; positivity/RP alone insufficient.
   - **Hidden-holonomy locally-Haar laws** (report, `QUOTE`): `C_A^min=∞`, i.e. exact Schur threshold diverges; full-support nonlocal non-Wilson; no actual SU(2) Wilson counterexample.
   - **Frozen-plus-Haar mixtures** (`PROOF SKETCH`): concentrating on deterministic/zero-fibre configurations plus `ε` Haar makes `λ_min(D_block)=O(ε)→0`; illustrates no measure-class theorem, not Wilson.
   - **Legal-tower realization of S1** (a non-Wilson legal tower with `(W)` holding but `α_D→∞`): `OPEN`; report hidden-holonomy law is the closest support-level obstruction.
7. **Uniformity verdict.** **n', L at β=0: `PROVED`** (`λ_min(D_block)≥1` for product Haar on any compact group/torus, any gauge-invariant vertical space). **Fixed β>0, uniform in n',L: `OPEN`** for actual 4D SU(2) Wilson; supported by exact/NUMERICAL Σ1-Σ4 but no proof. **Uniform in β over (0,∞): refuted in weak-coupling scaling (`PROOF SKETCH WITH GAPS`)**, with `λ_min(D_block)` expected `≲C/β_W²→0`, so `α_D=O(β_W²)` is β-dependent and must be tracked explicitly in any consumer such as `κ≤α_D K/n'²` or dyadic summability. Along dyadic tuning `β_W,k` must satisfy `α_D(β_W,k)/n_k'²` summable (automatic at fixed strong-coupling window, or if `β_W,k` grows slower than `n_k'`).
8. **External adaptation (only rigorously transferable mechanism; external results are `CLAIMED`, not verified here).** Piazza-Shen arXiv:2610.35286 (2D SU(N) volume-uniform LSI for all β) uses an exact two-scale disintegration/local-conditional decomposition; transferable *shape* is decomposition of the fibre form into local conditional terms plus a compatibility inequality. It gives no 4D estimate, no block fibre margin, and its LSI is stronger/different; extending it to `D_block` requires a uniform local two-scale fibre inequality not present in 4D Wilson (`OPEN`). Nissim arXiv:2510.22788 (U(N) large-N 't Hooft regime gap/unique infinite volume) transfers no finite-N (N=2) fibre-margin bound; large-N factorization does not control `λ_min(D_block)` at weak coupling (`NO-BEARING` as input; cite and credit as external context only). Credits: Piazza & Shen, arXiv:2610.35286; R. Nissim, arXiv:2510.22788; report external survey.

---

## 1. Exact setting and Hilbert-space identities (`PROVED`)

Let `μ'` be any gauge-invariant probability law on the fine torus, `c` the straight-path block map, `U F=F∘c`, `Q=E_{μ'}[·|c]=UU^*`, `P=I−Q`, `P'_x` the fine-cube exterior conditional expectation, `|X'|` the number of cube translates and `c_0=|X'|/n'^d` (`=(L/n)^4` in 4D dyadic `b=2`, `n'=2n`). Put
`L'=n'^{-d}\sum_x(I−P'_x)=c_0\,(I−K')`, `K'=|X'|^{-1}\sum_xP'_x`.
Then `0≤L'≤c_0 I` (average of orthogonal projections times `c_0`), so on `H_⊥=Ran P`,
`0<D_block=P L'P|_{H_⊥}≤c_0 I`, hence `α_D=1/λ_min(D_block)≥1/c_0>0` always and `λ_min(D_block)≤c_0`. Writing `T_ours=a T_avg` in the 1D Gaussian model (`a=M/n'=L/n=c_0`), all earlier working reports values convert by this factor.

Blocks: `L'=[[A,C],[C^*,D_block]]`. The Schur complement of `L'−αP` on the coarse block is `S_c(α)=A−C^*(D_block−αI)^{-1}C`; `S(...,C_A,C_B)` requires `α=1/C_A<λ_min(D_block)` and `S_c(α)⪰C_B^{-1}L_c`. The vertical Schur complement is `S_V=D_block−C^*A^{-1}C`; `λ_min(S_V)≤λ_min(D_block)` and `α_S:=1/λ_min(S_V)≥α_D` (`PROVED`; exact Fraction checks in `checks.py` §A-B; S1 gives `λ_min(D)>0`, `λ_min(S_V)=0`, so `α_S=∞`, the extreme separation).

## 2. Exact Gaussian chaos m≤4 (`NUMERICAL`; exact rational validation)

Model: 1D torus L=4 blocks, M=8 fine sites, block average `a=2`, cube `n'=4`; exact projectors and chaos-m operators from `the working archive` (copied locally); `T_avg=(1/M)\sum_x(I−P'_x)`, `T_ours=a T_avg`. We computed matrix-free Lanczos `λ_min(D_block)`, `λ_min(S_V)` in the G-whitened vertical complement (`d=295` at m=4). Scaling reproduces report's `alpha` to all digits (validation). Table (`logs/gauss_small.log`, `logs/gauss_m4.log`):

| model | chaos m | dim / coarse / fibre | `λ_min(D_block)` | `λ_min(S_V)` | `α_D` | `α_S` |
|---|---:|---:|---:|---:|---:|---:|
| product | 1 | 8 / 4 / 4 | 1.00000000 | 1.00000000 | 1.00000000 | 1.00000000 |
| product | 2 | 36 / 10 / 26 | 1.00000000 | 1.00000000 | 1.00000000 | 1.00000000 |
| product | 3 | 120 / 20 / 100 | 1.00000000 | 1.00000000 | 1.00000000 | 1.00000000 |
| product | 4 | 330 / 35 / 295 | 1.00000000 | 1.00000000 | 1.00000000 | 1.00000000 |
| massive m²=1 | 1 | 8 / 4 / 4 | 1.06363636 (=117/110) | 1.06363636 | 0.94017094 (=110/117) | 0.94017094 |
| massive m²=1 | 2 | 36 / 10 / 26 | 1.04877009 | 1.03964924 | 0.95349782 | 0.96186287 |
| massive m²=1 | 3 | 120 / 20 / 100 | 1.03482315 | 1.02621532 | 0.96634869 | 0.97445436 |
| massive m²=1 | 4 | 330 / 35 / 295 | 1.02772022 | 1.01992510 | 0.97302747 | 0.98046415 |

`α_S` values are exactly report's table; `α_D` differs for m=2..4. All massive `λ_min(D_block)>1`, monotonically decreasing toward 1 with chaos, and `α_D<1`. `n`-scan from report (first chaos, n=2..6, n'=2n): `C_A^min=1/λ_min(D_block)` increases `0.94017,0.96915,0.97922` (m²=1), `0.88196→0.95678` (m²=0.25), `0.85699→0.94526` (m²=0.1), so `λ_min(D_block)` decreases toward 1 from above; bounded ≥1 in every tested row. L-scan (fixed n'=4, L=4..12) in `logs/l_vary.log`: `C_A^min` independent of L to 8 digits at m²=1 (`0.94017094`), `0.88196326` at m²=0.25; m²=0.1 drifts `0.856941→0.858981` (<0.24%); small masses m²=0.01..1e-4 stay `0.833-0.842` for L≥4 (`logs/l_vary_smallmass.log`), no L decay.

## 3. 2D Z2 gauge exact block operator (`NUMERICAL`; exact orbit sums)

Fine 4×2 torus (16 links, 512 gauge orbits of size 128), coarse 2×1 straight-path b=2, cube n'=2, exact weights `m^{#defects}` etc. from `the working archive` (copied and run; `logs/z2_highm.log`; report m≤0.8 values reproduced). `λ_min(D_block)=1/C_A^min`:

| m=tanhβ | 0 | 0.2 | 0.5 | 0.8 | 0.90 | 0.95 | 0.99 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `λ_min(D_block)` | 1.0000 | 1.0016 | 1.0587 | 1.2596 | 1.3144 | 1.3287 | 1.3332 |
| `C_A^min` | 1.0000 | 0.9984 | 0.9446 | 0.7939 | 0.7608 | 0.7526 | 0.7501 |

Monotone increasing in m toward `4/3` (m=0.99 within 0.0002 of 4/3), `κ(0.99)=0.249899`, `L_*=0.333154`, `R_coh=4.00000`. The τ→∞ (β→∞) finite-group limit keeps a positive fibre gap (`=4/3` empirically), unlike the continuous weak-coupling scaling of §4; this is a toy torus, not 4D Wilson.

## 4. Wilson trial, vMF variance, and vMF/compression audit

**V2 flat-face Wilson trial (`PROVED` finite algebra, report):** in the invariant 3D degree-2 sector `T=[[s,−u,0],[−u,s,0],[0,0,1]]`, `s=1+1/(2n')`, `u=1/(2n')`; `D_block=diag(s,1)`, `λ_min(D_block)=1` for all n'; `S_V=diag(s−u²/s,1)`, `λ_min(S_V)=1`; hence `α_D=α_S=1` in this trial (no n'-loss in the fibre margin).

**vMF single-link/one-plaquette variance (`PROVED` exact series):** For SU(2) vMF density `∝exp(B ReTr UV)` one has `E[χ_{1/2}]=2I_2(B)/I_1(B)`, `E[χ_1]=3I_3(B)/I_1(B)` (report). Writing `c=cosθ=χ_{1/2}/2`, exact Fraction Bessel asymptotic expansions give
`E[c]=I_2/I_1=1−3/(2B)+3/(8B²)+…`, `E[c²]=(1+3I_3/I_1)/4=1−3/B+9/(2B²)+…`, and `Var(c)=3/(2B²)−3/(4B³)+…` (`checks.py` §D PASS). Thus single-plaquette/vMF gauge-invariant quadratic fluctuations are `Θ(B^{-2})`; an operator bound by `Var(c)` gives `λ_min(D_block)≲Cβ_W^{-2}` at weak coupling (PROOF SKETCH WITH GAPS for the vertical-projection norm; exact variance PROVED). Uniform `β_W` lower bounds fail; `α_D` can grow like `β_W²`, so consumer inequalities must carry this β-factor. The vMF curvature/BE route cannot be uniform in β either (vMF Hessian `B cosθ` sign change near `θ=π`; Bakry-Émery fails for large B; small-field charts give δ-dependent constants only; SC_MIXING_OPT ceiling `β_W≈1/3`; LSI dead report; Poincaré non-tensorization two-bit lemma report). A valid fixed-β lower bound via vMF-conditional compression is **not proved** (`OPEN`).

## 5. Counterexample catalogue and quantifier traps

All abstract block entries exact Fractions in `checks.py` §A-B:

| family | `A` | `C` | `D_block` | `λ_min(D)` | `α_D` | `λ_min(S_V)` / `α_S` | `(W)` / `κ` | verdict |
|---|---|---|---|---|---|---|---|---|
| S1 | 1 | `1/n'` | `1/n'²` | `1/n'²→0` | `n'²→∞` | `0` / `∞` | `(W)` holds K=1; `κ=1` | `COUNTEREXAMPLE` to `(W)⇒M2` without fibre margin |
| S2 | 1 | 1 | `n'²` | `n'²` | `1/n'²` | `n'²−1` | `(W)` quotient `n'²→∞`; `κ=1/n'²` | `COUNTEREXAMPLE` to converse without `D` upper control |
| RP Gaussian | 47/1472 | `√675/1472` | 77/1472 (const. mode) | `≤1/19.117` | `≥1472/77` | `2/47` / `≥47/2` | `κ=675/3619` persists; `(W)` fails | `COUNTEREXAMPLE` in RP/nonlocal class; fibre gap finite does not save leakage |
| hidden holonomy | - | - | - | exact threshold ∞ (report quote) | - | ∞ | non-Wilson full-support | `QUOTE`, non-Wilson |
| frozen+εHaar | - | - | - | `O(ε)→0` | - | - | - | `PROOF SKETCH`, no measure-class theorem |

Quantifier traps found: (i) `α_D` vs `α_S` (report `alpha` is `α_S`, not `α_D`); (ii) exact `C_A^min` is `α_S`, not `1/λ_min(D_block)` (report nomenclature; report exact Z2 value 1 vs 0.9446); (iii) opening-card R2 equates `α_D≤a_0` with `λ_min(A)≥ε_∥` ("A(g)≥ε∥||g||²"), which are independent quantities: S1 has `A=1` while `λ_min(D)→0`, S2 has `A=1,D=n'²`, and coarse A can be small (λ_min(A) is the separate `A(g)≥c||g||²` gap flagged in report/089); (iv) `D_block≤c_0I` gives only `α_D≥1/c_0`, not an upper bound on `α_D`; Cheeger on the full cube kernel loses `c_0=(L/n)^4` even at β=0 (report) and must not be used to claim the fibre margin; (v) report's `minS=0` (product m=4) refers to the BL operator `S`, not to `D_block` (our exact product m=4 `λ_min(D_block)=1`); (vi) report L-variation loop never executed.

## 6. Uniformity summary and what remains OPEN

| question | status | evidence |
|---|---|---|
| `λ_min(D_block)≥1` at β=0 product Haar (any compact group, any d, gauge-invariant) | `PROVED` | ANOVA/Peter-Weyl: `L'≥I` on mean-zero; compression ⇒ `D_block≥I`; equality scalar product Gaussian all chaos |
| scalar product Gaussian `λ_min(D_block)=1` exact all m,n',L | `PROVED` + exact checks | §0.3, §2, `checks.py` §C (80/80 PASS) |
| massive 1D Gaussian chaos m≤4, n'≤12, L≤12 bounded >1 | `NUMERICAL` | tables §2 |
| 2D Z2 gauge 4×2 toy all tested m∈[0,0.99] bounded ≥1, limit 4/3 | `NUMERICAL` | table §3 |
| fixed β>0, all n',L, actual 4D SU(2) Wilson lower bound | `OPEN` | no proof/counterexample; Gaussian/Z2 trials consistent with ≥c>0 |
| uniform in β on (0,∞) for continuous Wilson | refuted by weak-coupling scaling `λ_min(D_block)≲C/β_W²` (`PROOF SKETCH WITH GAPS`); exact vMF variance `3/(2B²)` `PROVED` | §4 |
| legal non-Wilson tower with `(W)` holding but `α_D→∞` (Kill test) | `OPEN` (S1 abstract exists; hidden-holonomy report `QUOTE` threshold ∞) | §5 |
| vMF/compression valid fixed-β lower bound | `OPEN`; curvature route dead beyond `β_W~1/3`; Poincaré tensorization false | §4, earlier working reports/report quote |
| external 2D two-scale / large-N transfer to 4D fibre margin | `OPEN`/`NO-BEARING` | §0.8; external claims not verified |

**Bottom line.** The fibre margin `α_D=1/λ_min(D_block)` is a genuinely distinct, strictly smaller threshold than the sharp Schur threshold `α_S=1/λ_min(S_V)` (`α_D≤α_S`), and report's `alpha` column must be relabelled `α_S`. Exact and numerical checks give `λ_min(D_block)≥1` at product baseline and in all Gaussian chaos m≤4, massive 1D L/n scans, and 2D Z2 toy scans; the Wilson V2 flat-face trial also has `λ_min(D_block)=1`. However no actual-Wilson n',L-uniform lower bound is proved, vMF curvature/Poincaré cannot prove one uniformly in β (single-plaquette variance is `3/(2B²)`), and a β-uniform positive fibre margin is expected false at weak coupling. Abstract S1/S2 and RP Gaussian sharpen the fibre-gap quantifiers; actual 4D SU(2) Wilson `(H2)`/M2 and the fibre margin remain `OPEN` (no breakthrough claim is made).

## 7. Files, reproducibility, submission

- `REPORT.md` - this report.
- `checks.py` → `logs/checks.log` (**80 PASS / 0 FAIL**, exact Fractions + numeric log assertions; `python3 checks.py`).
- `src/gauss_redteam.py` → `logs/gauss_small.log`, `logs/gauss_m4.log` - matrix-free Lanczos `λ_min(D_block)` and `λ_min(S_V)` on 1D Gaussian chaos m=1..4 (reuses report model operators, cached).
- `src/l_vary.py` → `logs/l_vary.log`, `logs/l_vary_smallmass.log` - fixed n'=4 L-scan (patched local copy of `check_1d_gaussian.py`; original report loop skipped this).
- `src/z2_gauge_block.py` → `logs/z2_highm.log` - 2D Z2 gauge 4×2 exact block op at m=0.90,0.95,0.99.
- `src/{linalg,model,fastops,reduced_constants,check_1d_gaussian}.py` - local copies from earlier working reports with attribution (no edits to source slots).
- Public submission: via `the release process/submit_public.py --wave report --slot report --theme block` (integrator reviews/applies; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
