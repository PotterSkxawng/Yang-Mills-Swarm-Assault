# report - C11 Bridge/Consumer 1: Fibre-margin Gram closure, weighted `n^{-2}` transfer, and Wall-II consumer constants

**Slot:** report (Campaign C11, Bridge/Consumer 1) · **Wave:** report
**Labels:** `PROVED` (finite-dimensional Hilbert-space algebra / exact rational certificates under displayed hypotheses), `PROVED-CONDITIONAL` (tower/consumer propagation on explicitly named open inputs), `ERRATUM`, `NUMERICAL` (quoted testbed values), `OPEN` (actual 4D SU(2) Wilson inputs).

---

## 0. Bottom line

1. **Sharp fibre-margin-only Gram closure (`PROVED`, new).** Let `D=D_block`, `α_D=∥D^{-1}∥`, `α_SDPI=∥(T^{-1})_{vv}∥`, `κ=∥A^{-1/2}CD^{-1}C^*A^{-1/2}∥`, `β_0=∥A^{-1/2}B_cA^{-1/2}∥`, `δ²=∥D^{-1}C^*S^{-1}B_c^{1/2}∥²`. If only the fibre margin `α_D≤u-m` (`m>0`) is known, then `κ<1/r` with `r:=u/m` suffices for
   \[
   \boxed{\ C_B^{\rm fib}:=\frac{\beta_0}{1-r\kappa}=\frac{\beta_0}{1-(u/m)\kappa}\ }
   \]
   to satisfy the coarse/fine Gram criterion, with no separate bound on `α_SDPI`. In dyadic units `u=u_0+m`, `u_0=1+a`, `β_0≤1+K_0/n`, `κ≤K_1/n`:
   \[
   \boxed{\ C_B^{\rm fib}(n)=\frac{1+K_0/n}{1-rK_1/n},\qquad r=1+\frac{u_0}{m},\quad n>rK_1.\ }
   \]
   The bound is **exact on scalar blocks** (attained at `α_D=u-m`, `κ=K_1/n`). It requires only the fibre margin `α_D≤1+a`, not the exact SDPI margin `α_SDPI≤u-m`.

2. **The two-`α` gap costs nothing at leading exponential order (`PROVED`).** Comparing with report's closure `C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))` (which assumes the stronger `α_SDPI≤u-m`), with `x=K_1/n`:
   \[
   C_B^{\rm fib}-C_B^*=\beta_0\,\frac{r(r-1)x^2}{(1-rx)(1-x)}\ge0,\qquad
   \frac{C_B^{\rm fib}}{C_B^*}=\frac{1-x}{(1-rx)(1+(r-1)x)}=1+O(x^2).
   \]
   First-order constant `K_∞=K_0+rK_1` and the entire leading optimizer (`K_1^*=n_0(1-a)^2/[4(1+a)]`, boundary/interior `m^*`, `ϖ_max`) are **identical** to report / R9 `/4`; the fibre-only route pays only an explicit `O(K_1^2/n_0^2)` product factor and the shifted validity threshold `n>rK_1` (vs `n>K_1`). Rare exact product ratio bound: for `x≤1/(2r)`, `log(C_B^{fib}/C_B^*)≤r(3r-2)x²/2`, so along a dyadic tower with `n_0≥2rK_1`,
   `log(Γ_fib/Γ_star)≤(2r(3r-2)/3)(K_1²/n_0²)`.

3. **Weighted-coherence `(W)` branch is a sharp `n^{-2}` closure (`PROVED` new algebra; consumer constants).** If `(W)_{K_W}` (`W=∥A^{-1/2}CC^*A^{-1/2}∥≤K_W/n'^2`, `n'=2n`) and `α_D≤u_0=1+a`, then `κ≤u_0K_W/(4n²)=:K_2/n²`. Theorem 1 then gives
   \[
   \boxed{\ C_B^W(n)=\frac{1+K_0/n}{1-rK_2/n^2}\quad(n^2>rK_2),\qquad K_2=\frac{u_0K_W}{4}.\ }
   \]
   The leading exponent is `2K_0/n_0+2rK_2/n_0²`; equivalently the unweighted optimizer with `K_1^{\rm eff}=2K_2/(3n_0)`. The exact threshold is
   `K_2^*=3n_0^2(1-a)^2/[8(1+a)]`, which is `4(1+K_0/n_0)` times the report `n^{-2}` threshold `3n_0^2(1-a)^2/[32(1+K_0/n_0)(1+a)]`.

4. **Consumer constants and certified tables delivered (`PROVED-CONDITIONAL` for Wilson).** For every certified level `j` of a dyadic tower `n_j=2^j n_0` (`n_{j-1}` coarse side), suppose `α_D,j≤1+a`, `β_0,j≤1+K_0/n_{j-1}`, and either (i) `κ_j≤K_1/n_{j-1}` or (ii) `(W)_{K_W,j}` with `K_2=u_0K_W/4`. Then the products are rigorously bounded:
   - (i) if `n_0≥2rK_1`: `logΓ_k≤2(K_0+rK_1)/n_0+(4/3)r²K_1²/n_0²`;
   - (ii) if `n_0²≥2rK_2`: `logΓ_k≤2K_0/n_0+2rK_2/n_0²`.
   Cor. 102 then yields `BP(n_k,ϖ)` with `ϖ=min(1/2,1/u)/Γ_k` and gaps `m_*^{Cor102}=16ϖ/(625e²ℓ)`, `m_*^{\rm imp}=ϖ/(16e²ℓ)` (`ℓ=n_0a_0`), conditional on quoted `(H1)` and Def. 44/Theorem A′ inputs. Representative certified values (`a=0,K_0=0,n_0=2,r=2`): `K_1=1/4` → `logΓ≤0.5833`, `ϖ_cert≥0.2790`, leading `ϖ=0.3033`; `K_1=1/2` → `logΓ≤1.3333`, `ϖ_cert≥0.1318`, leading `ϖ=e^{-1}/2=0.18394`; weighted product-Gaussian `K_W=1/4` (`K_2=1/16`) → `logΓ≤0.0625`, `ϖ_cert≥0.4697`, leading `ϖ=0.47959`; Wilson flat-face `K_W=1/64` (`K_2=1/256`) → `ϖ_cert≥0.49805`.

5. **Erratum (`ERRATUM`, no constant change).** report §2 writes `β=β_0/(1-κ)` as an "exact Schur identity". For general blocks only the inequality `β≤β_0/(1-κ)` holds; equality is scalar/aligned. Exact counterexample (2-channel block, rational): `A=D=I_2`, `C=\mathrm{diag}(1/2,0)`, `B_c=\mathrm{diag}(0,1)` gives `T>0`, `κ=1/4`, `β_0=β=1<4/3=β_0/(1-κ)`. report's proof only uses the inequality, so all its constants survive.

6. **Actual 4D SU(2) Wilson remains `OPEN`.** All analytic inputs for actual Wilson/intermediate tower laws (`α_D≤1+a` uniformly, `β_0≤1+K_0/n`, `κ≤K_1/n` or `(W)_{K_W}`, `(H1)`, intermediate-law uniformity, Def. 44 limit/regularity) remain `OPEN`. No a Clay-level result/a candidate result or Clay claim.

---

## 1. Setup and quoted block identities

Let `T=[[A,C],[C^*,D]]>0` on `H_c⊕H_v` (`D=D_block`), `S:=A-CD^{-1}C^*>0`, `B_c≥0` coarse, and define
\[
\alpha_D=\|D^{-1}\|,\quad \alpha_{\rm SDPI}=\|(T^{-1})_{vv}\|=\frac1{\lambda_{\min}(D-C^*A^{-1}C)},\quad
\kappa=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
\]
\[
\beta_0=\|A^{-1/2}B_cA^{-1/2}\|,\quad \beta=\|S^{-1/2}B_cS^{-1/2}\|,\quad
\delta^2=\|D^{-1}C^*S^{-1}B_c^{1/2}\|^2.
\]
Quoted (all re-verified exactly where rational in `checks.py §A-C`):
- **Two-`α` sandwich** (report): `α_D≤α_SDPI≤α_D/(1-κ)`.
- **Master Cross Lemma** (report): `δ²≤α_D β κ/(1-κ)`; also `≤α_Dβ_0κ/(1-κ)²`.
- **Schur comparison** (report): `β=β_0/(1-κ)` **only in scalar blocks**; in general `β≤β_0/(1-κ)` because `(I-K)^{-1}≤(1-κ)^{-1}I`, `K=A^{-1/2}CD^{-1}C^*A^{-1/2}` (`∥K∥=κ`). This is the report wording erratum.
- **Gram lemma** (report Lemma B / report §1, report §2): if `C_A>α_SDPI` and `C_B≥β+δ²/(C_A-α_SDPI)`, then the split inequality `S(n',n;C_A,C_B)` holds.

---

## 2. Theorem 1: sharp fibre-margin-only Gram closure (`PROVED`)

**Theorem 1.** Let `m>0`, `u>m`, `r:=u/m`, and assume `α_D≤u-m` and `κ<1/r`. Then
\[
u-\alpha_{\rm SDPI}\ge u-\frac{\alpha_D}{1-\kappa}\ge u-\frac{u-m}{1-\kappa}
=\frac{m(1-r\kappa)}{1-\kappa}>0,
\]
and
\[
C_B^{\min}(u):=\beta+\frac{\delta^2}{u-\alpha_{\rm SDPI}}
\le\beta\,\frac{m(1-\kappa)}{m-u\kappa}
\le\frac{\beta_0}{1-\kappa}\cdot\frac{m(1-\kappa)}{m(1-r\kappa)}
=\frac{\beta_0}{1-r\kappa}=:C_B^{\rm fib}.
\]
Hence `C_B^{\rm fib}` suffices for the Gram criterion `S(n',n;u,C_B^{\rm fib})`.

*Proof.* Use `δ²≤α_Dβκ/(1-κ)` and `u-α_SDPI≥u-α_D/(1-κ)≥m(1-rκ)/(1-κ)`; then
`δ²/(u-α_SDPI)≤[α_Dβκ/(1-κ)]/[(m-uκ)/(1-κ)]=α_Dβκ/(m-uκ)`. Adding `β` gives
`β[1+α_Dκ/(m-uκ)]=β[m-uκ+α_Dκ]/(m-uκ)`. With `m=u-α_D`, `m-uκ+α_Dκ=m(1-κ)`. Finally `β≤β_0/(1-κ)`. ∎

**Sharpness (`PROVED`, `checks.py §A`).** For any rational/invariant data `α_D=u-m>0`, `β_0>0`, `0<κ<1/r`, take the scalar block
`T=[[A,C],[C,D]]` with `A=1`, `D=1/α_D`, `C²=κD`, `B_c=β_0` (rational if `κ/α_D` is a rational square; rational-invariant identity valid generally). Then `T>0`, `α=α_D/(1-κ)`, `β=β_0/(1-κ)`, `δ²=α_Dβ_0κ/(1-κ)²` and
`C_B^{\min}(u)=β+δ²/(u-α)=β_0/(1-rκ)=C_B^{\rm fib}` exactly. Random rational scalar-block grids and two-channel direct sums in `checks.py §A` verify the inequality with exact `Fraction` arithmetic.

**Dyadic form.** If `α_D≤u_0=1+a`, choose `u=u_0+m`, `r=1+u_0/m`; then `α_D≤u-m=u_0` holds. With `β_0≤1+K_0/n`, `κ≤K_1/n` and `n>rK_1`:
\[
C_B^{\rm fib}(n)=\frac{1+K_0/n}{1-rK_1/n},\qquad n(C_B^{\rm fib}(n)-1)\downarrow K_\infty:=K_0+rK_1.
\]

---

## 3. Comparison with the sharp SDPI closure (`PROVED`)

Under the stronger hypothesis `α_SDPI≤u-m`, report gives
`C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))=(1+K_0/n)(1+(r-1)x)/(1-x)` with `x=K_1/n`. Comparing:
\[
C_B^{\rm fib}-C_B^*=\beta_0\frac{r(r-1)x^2}{(1-rx)(1-x)},\qquad
\frac{C_B^{\rm fib}}{C_B^*}=\frac{1-x}{(1-rx)(1+(r-1)x)}\ge1.
\]
For `x≤1/(2r)`, using `-log(1-z)≤z+z²/(2(1-z))`, `-log(1+z)≤-z+z²/2`, `log(1-x)≤-x-x²/2`:
`log(C_B^{fib}/C_B^*)≤r(3r-2)x²/2`. Summing over `n_{j-1}=2^{j-1}n_0` (`Σx²=4K_1²/(3n_0²)`) gives
\[
\log\frac{\Gamma_{\rm fib}}{\Gamma_*}\le\frac{2r(3r-2)}{3}\frac{K_1^2}{n_0^2}\qquad(n_0\ge2rK_1).
\]
Thus the fibre-only route changes the leading constant `K_∞=K_0+rK_1` by zero and changes the finite product by at most the explicit factor above; the validity threshold shifts from `n>K_1` to `n>rK_1` (a start-level cost, absorbed into `Γ_pre` or a later restart).

**Comparison with report.** report's uniform constant `K_new=K_0+2K_1+4u_0K_1/m=K_0+(4r-2)K_1` has first-order slope `4r-2` vs our sharp `r`; `C_B^{fib}(n)≤1+K_new/n` holds for `n≥rK_new/(3r-2)` (verified on a rational grid in `checks.py §B`).

**Weighted-coherence `n^{-2}` branch (`PROVED`).** For `(W)_{K_W}` with `n'=2n`, `W=∥A^{-1/2}CC^*A^{-1/2}∥≤K_W/n'^2`, the sharp sandwich (`W/τ≤κ≤α_DW`, report) gives `κ≤α_DK_W/(4n²)≤u_0K_W/(4n²)=:K_2/n²` when `α_D≤u_0=1+a`. Theorem 1 with `κ≤K_2/n²` (same proof replacing `n` by `n²`) gives
\[
C_B^W(n)=\frac{1+K_0/n}{1-rK_2/n²}\qquad(n²>rK_2),
\]
sharp on scalar blocks. Its leading objective equals the unweighted objective with `K_1^{\rm eff}=2K_2/(3n_0)`: since `2K_1^{\rm eff}r/n_0=(4/(3n_0²))rK_2`. Hence the exact threshold is `K_2^*=3n_0²(1-a)²/[8(1+a)]`, `4(1+K_0/n_0)` times report's `n^{-2}` threshold. The exact per-step bound improves report's `(1+K_0/n)(1+(2K_1+4uK_1/m)/n²)` to the rational geometric-series form above.

---

## 4. Exact optimizers and consumer constants (`PROVED` algebra)

Along `n_j=2^j n_0`, take `u=u_0+m`, `u_0=1+a`, `r=1+u_0/m`. The leading unweighted objective is
\[
\Phi(m)=\min\!\Big(\tfrac12,\tfrac1{u_0+m}\Big)\exp\!\Big(-\frac{2(K_0+rK_1)}{n_0}\Big).
\]
- **Boundary** (`a<1`, `K_1≤K_1^*:=n_0(1-a)²/[4(1+a)]`): `m^*=1-a`, `u^*=2`,
  `K_∞=K_0+2K_1/(1-a)`, `ϖ_max=½ exp[-(2/n_0)(K_0+2K_1/(1-a))]`.
- **Interior** (`K_1>K_1^*` or `a≥1`): `c=2K_1u_0/n_0`, `m^*=(c+√(c²+4cu_0))/2`, `u^*=u_0+m^*`,
  `K_∞=K_0+K_1+K_1u_0/m^*=K_0+n_0m^*/(2u_0)`,
  `ϖ_max=(1/u^*)e^{-2K_0/n_0-m^*/u_0}`.
  At `K_0=0,K_1=1,n_0=2,a=0`: `m^*=φ`, `u^*=φ²`, `K_∞=φ`, `ϖ_max=e^{-φ}/φ²=0.0757393348`.
- **Weighted branch**: identical formulas with `K_1→K_1^{\rm eff}=2K_2/(3n_0)`; boundary threshold `K_2^*=3n_0²(1-a)²/[8(1+a)]`.

All formulas were checked in `checks.py §D` against 70-digit `Decimal` and independent golden-section maximisation (max relative error `<1e-20`), and exact rational boundary identities.

**Rigorous finite products.** If `n_0≥2rK_1`, then `t_j:=rK_1/n_{j-1}≤1/2` and `-log(1-t_j)≤t_j+t_j²`, `log(1+K_0/n)≤K_0/n`, so
\[
\log\Gamma_k^{fib}\le E_{fib}:=\frac{2(K_0+rK_1)}{n_0}+\frac{4}{3}\frac{r^2K_1^2}{n_0^2}.
\]
If `n_0²≥2rK_2`, then with `s_j:=rK_2/n_{j-1}²≤1/2` and `-log(1-s_j)≤s_j+s_j²≤(3/2)s_j`:
\[
\log\Gamma_k^{W}\le E_W:=\frac{2K_0}{n_0}+\frac{2rK_2}{n_0^2}.
\]
Cor. 102 gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/u)/Γ_k`, hence certified `ϖ≥min(1/2,1/u)e^{-E}` and gaps `m_*^{Cor102}=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)`.

**Certified table (`checks.py §E`, exact partial products to 160-260 levels with rigorous tail/bound; `ℓ=n_0` for `m_*^{imp}`).**

| branch | `K_0` | `K_1` or `K_2` | `n_0` | `r` | `log Γ` numeric | rigorous `E` | `ϖ_cert` | leading `ϖ` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| fibre `K_1` | 0 | 1 | 4 | 2 | 1.242062 | 1.333333 | 0.131799 | 0.183940 |
| fibre `K_1` | 0 | 1/2 | 2 | 2 | 1.242062 | 1.333333 | 0.131799 | 0.183940 |
| fibre `K_1` | 0 | 1/4 | 2 | 2 | 0.548915 | 0.583333 | 0.279018 | 0.303265 |
| fibre `K_1` | 1 | 1 | 4 | 2 | 1.705474 | 1.833333 | 0.079940 | 0.111565 |
| weighted `K_2` | 0 | 1/16 | 2 | 2 | 0.042198 | 0.062500 | 0.469707 | 0.479595 |
| weighted `K_2` | 0 | 1/256 | 2 | 2 | 0.002606 | 0.003906 | 0.498051 | 0.498700 |
| weighted `K_2` | 1 | 1/16 | 2 | 2 | 0.911075 | 1.062500 | 0.172795 | 0.176433 |

**Budget inversion (`a=0,K_0=0,n_0=2`, leading; `checks.py §F`).** Max `K_1` for target `ϖ_max`: `0.11157` (`ϖ=0.4`), `0.34657` (`0.25`), `0.5` (`e^{-1}/2=0.18394`), `0.83253` (`0.1`), `2.41532` (`0.01`), `4.26349` (`0.001`), `6.23965` (`0.0001`). For the weighted branch `K_2^max=(3n_0/2)K_1^max=3K_1^max` at `n_0=2` (`1.5` at the boundary target).

**Fibre-margin testbed inputs.** `α_D=1` for product Gaussian (all chaos), product Haar, 2D Z2 `4×2` `m=0`; exact first-chaos massive scalar `λ_min=117/110` gives `α_D=110/117<1`; top-step strong-coupling `λ_min≥0.72476,0.80149,0.80904` gives `α_D≤1.3798,1.2477,1.2360` (`a=0.3798,0.2477,0.2360`), lowering `K_1^*` at `n_0=2` to `0.1394,0.2268,0.2361`. These are testbed/fixed-window values only, not all-`β_W` Wilson theorems.

---

## 5. Consumer bridge and dependence map

| Edge | Statement | Status |
|---|---|---|
| C11 Thm 1 → mass-gap routeI SDPI | `α_D≤1+a`, `β_0≤1+K_0/n`, `κ≤K_1/n`, `n>rK_1` ⇒ `C_B^{fib}(n)`; exact scalar sharp; feeds N6 fixed-margin Gram closure (report) and Cor. 102 (`(H2)_diag`) | `PROVED-CONDITIONAL` |
| C10 coherence → C11 Thm 2 → SDPI | `(W)_{K_W}` + `α_D≤1+a` ⇒ `κ≤u_0K_W/(4n²)=K_2/n²` ⇒ `C_B^W(n)`, leading `K_1^eff=2K_2/(3n_0)`; uses report sharp sandwich and report/398 coherence/`W` bridge | `PROVED-CONDITIONAL` |
| C11 Thm 1/2 → Cor. 102 → gap chain | product bounds `E_fib`, `E_W`; `BP(n_k,ϖ)`; `m_*^{Cor102}=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)`; then mass-gap routeI `BP_loc`/pinning and Theorem A′/B2 continuum gap (separate Def. 44 inputs) | `PROVED-CONDITIONAL` |
| C11 testbeds → C14/C15/C24 | product Gaussian/all-chaos `λ_min=1`; product Haar `≥1`; 2D Z2 finite toy `≥1`; hidden-mode/flat-fibre/RP counterexamples `λ_min=0`/persistent `κ`; certified exact rational checks | `PROVED`/`NUMERICAL` (testbeds) |
| C11 → C12/C13/C22 | fibre-margin-only closure supplies N6/N7 alternatives; `(W)↔M2` fibre factor `W/τ≤κ≤α_DW`; two-`α` separation example `α_D=1<α_SDPI=50/41` shows fibre margin alone cannot be substituted into exact SDPI threshold; Thm 1 handles the difference at fixed cost `O(x²)` | `PROVED` algebra |

**Named missing lemmas for actual 4D SU(2) Wilson:** uniform `α_D≤1+a` (equivalently `λ_min(D_block)≥1/(1+a)`) at all `β_W`, legal tori, tower rungs and intermediate non-Wilson laws; uniform `β_0≤1+K_0/n`; `κ≤K_1/n` or weighted `(W)_{K_W}` with uniform constants; `(H1)` `BP(n_0,½)`; Def. 44 diagonal limit/nontriviality/uniform regularity; `Γ_pre`/start-level control. All `OPEN`.

---

## 6. Files, reproducibility, credits

- `checks.py` - pure Python 3 stdlib (`fractions`, `decimal`, `math`, `random` fixed seed); **718 PASS / 0 FAIL**; sections A (exact block identities, sharpness, random scalar/two-channel grids), B (exact `C_B^{fib}` vs `C_B^*`, `K_new` comparison, `β` erratum block), C (two-`α` separation/witness), D (exact thresholds, optimizer vs golden section), E (product bounds, weighted branch, comparison to report threshold), F (testbed `α_D`/budgets, budget inversion).
- Reproduce: `cd the working archive && python3 checks.py > checks.log 2>&1`.
- Internal lineage/read-only inputs: report (two-`α` sandwich, consumer audit, threshold errata), report (Master Cross Lemma, `K_new`, audit), report (sharp `/4` closure/optimizer, report old closure), report (sharp `W/τ≤κ≤α_DW` and `(W)↔M2`), report/125/129 (fibre-margin spectra, S1/S2, hidden-mode/RP, strong-coupling top-step bound), report (report ledger), report (external survey).
- External context only (no mathematical input to the algebra): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence from lattice, no unique infinite-volume limit and no mass gap); Alpöge-Sussman (cite only, no licence; no files copied); KITP statements 3/4; Clay problem status unsolved; bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; strong-coupling only); Piazza-Shen arXiv:2610.35286 (2D LSI, context only).

**Final labels:** Theorems 1-2, scalar sharpness, comparison identities, exact thresholds, product bounds and exact checks are `PROVED` (finite-dimensional Hilbert algebra / exact rational arithmetic). Tower-to-Wall-II/Cor.102 propagation is `PROVED-CONDITIONAL`. report `β=β_0/(1-κ)` wording is `ERRATUM`. Actual 4D SU(2) Wilson fibre margin, `(W)`, `(H2)_diag`, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
