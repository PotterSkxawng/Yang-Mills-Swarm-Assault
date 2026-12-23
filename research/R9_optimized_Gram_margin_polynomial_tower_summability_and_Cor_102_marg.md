# report - S Scout: Opening 20 (R9 optimized Gram margin and tower summability)

**Slot:** report · **Opening 20 / R9** · **Role:** S Scout · **Date:** 2026-12-23
**Labels:** `PROVED` (exact algebra/finite check under displayed hypotheses), `PROVED-CONDITIONAL` (consumer/conditional on explicitly named open inputs), `QUOTE`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** R9 optimizes only the conditional Gram criterion of `SDPI_GRAM_CLOSE` Prop. 3; its primitive inputs `(M1)` `β_0≤1+K_0/n`, `(M2)` `κ≤K_1/n` (or `K_1/n²`), the fixed `α`-margin `(M3)` with `C_A^0>1`, and uniformity on **all intermediate non-Wilson tower laws** `(M4)` remain unproved for actual Wilson. No mass gap, no Wall-II closure, no breakthrough claim is made.

2. **R9 optimization is exact and independently replicated (`PROVED` algebra; 155/155 checks).** With `α≤1+a` (`a≥0`), `β_0≤1+K_0/n`, `κ≤K_1/n`, `u:=C_A^0=1+a+m`, `K(m)=K_0+2K_1+4uK_1/m`, and dyadic `n_j=2^j n_0`, the exact maximizer of
   \[
   \varpi(m)=\min(1/2,1/u)\exp(-2K(m)/n_0)
   \]
   is given by `K_1^*=n_0(1-a)^2/[16(1+a)]` for `0≤a<1`:
   - **Boundary regime** `K_1≤K_1^*` (`a<1`): `m^*=1-a`, `u^*=2`, `K^*=K_0+2K_1+\dfrac{8K_1}{1-a}` (`=K_0+10K_1` at `a=0`), `\varpi_{\max}=\frac12\exp(-2K^*/n_0)`.
   - **Interior regime** `K_1>K_1^*` or `a≥1`: `c=\dfrac{8K_1(1+a)}{n_0}`, `m^*=\dfrac{c+\sqrt{c^2+4c(1+a)}}{2}`, `u^*=1+a+m^*`, `K^*=K_0+2K_1+\dfrac{n_0m^*}{2(1+a)}`, `\varpi_{\max}=\dfrac{1}{u^*}\exp\!\big(-2(K_0+2K_1)/n_0-m^*/(1+a)\big)`.
   - Example `K_0=0,K_1=1,n_0=2,a=0`: `m^*=2+2\sqrt2`, `u^*=3+2\sqrt2`, `K^*=2+m^*=4+2\sqrt2=6.828427`, `\varpi_{\max}=1.857378\times10^{-4}`, i.e. `8.182297×` the naive `C_A^0=2` value `2.269996×10^{-5}`.

3. **Two errata in report (R9 source report) + one scope correction.**
   - `ERRATUM 1`: report eq. (3.8) and summary item 3 print boundary `K=K_0+2K_1+4K_1(1+a)/(1-a)` and "`K=K_0+6K_1` at `a=0`"; both omit the `+4K_1` from `u=1+a+m`, so they are wrong as printed. The true boundary formula is `K_0+2K_1+8K_1/(1-a)` (`K_0+10K_1` at `a=0`). report's numerical table/checks used the true formula (`K=1.25` at `K_1=1/8`, `K=1.0` at `K_1=0.1`), so only the displayed formula/text is wrong.
   - `ERRATUM 2`: validity of Prop. 3 needs `n≥\max(4,K_0+2K_1)`, not merely `\max(4,2K_1)`; `β≤2` (equivalently `β≤1+(K_0+2K_1)/n`) requires `n≥K_0+2K_1` (also noted in report). This changes the start level `j_start` when `K_0>4` (e.g. `K_0=10,K_1=1,n_0=2`: `j_start=4`, not `2`; `K_0=6,K_1=0,n_0=2`: `j_start=3`, not `2`). report table rows have `K_0∈{0,1}` and are unaffected. For `K_1=1,n_0=2` (`j_start=2`), the table's `1.857e-4` is the unabsorbed formula value; a certified tower must either absorb level `j=1` into `Γ_{\rm pre}` or restart at `n_0'=4`, which gives `\varpi_{\max}=6.416e-3` and `m_*^{\rm imp}=1.357e-5` (vs `7.855e-7` unabsorbed) at twice `ℓ`.
   - `SCOPE`: literal Cor. 102 has the official gap constant `m_*=16\varpi/(625e^2ℓ)`; the `m_*^{\rm imp}=\varpi/(16e^2ℓ)` used in report eq. (2.4) is the repaired-Theorem-A′/B2 improvement, larger by `625/256=2.44140625`. Both must be labelled.

4. **Polynomial tower summability (`PROVED`).** For `n_j=n_0(j+1)^q` (`j=0,1,\dots`) and `C_{B,j}≤1+K n_{j-1}^{-p}=1+K n_0^{-p}j^{-pq}`, `\prod_{j\ge1}C_{B,j}` is uniformly bounded in depth **iff `pq>1`**; at `pq=1` it diverges like `k^{K/n_0^p}` and at `pq<1` faster (power/exponential in `k^{1-pq}`). For `pq>1`, `\Gamma_\infty≤\exp(K n_0^{-p}\zeta(pq))≤\exp(Kn_0^{-p}\,pq/(pq-1))` (the last inequality is elementary). Dyadic `n_j=2^jn_0` has every `p>0` summable with prefactor `1/(1-2^{-p})`.

5. **New exact extension to arbitrary summable towers (`PROVED` algebra).** For any increasing tower define `σ:=n_0\sum_{j≥1}1/n_{j-1}` (dyadic `σ=2`; polynomial `q>1` `σ=ζ(q)`). Then the exact optimizer has `K_1^*=n_0(1-a)^2/[8(1+a)σ]`, `c=4σ(1+a)K_1/n_0`, same `m^*` formula, `K^*=K_0+2K_1+n_0m^*/[σ(1+a)]`, `\varpi_{\max}=\frac{1}{u^*}\exp(-σ(K_0+2K_1)/n_0-m^*/(1+a))`. At `K_0=0,K_1=1,n_0=2,a=0`: `σ=2` gives `1.857e-4`; polynomial `q=2` `σ=π²/6` gives `6.321e-4` (**3.404× larger**) and `K_1^*=0.15198`; `q=4` gives `4.727e-3`. Thus polynomial towers can be quantitatively better than dyadic, not merely equally summable.

6. **New exact `n^{-2}` leakage branch (`PROVED` algebra, matches the direct-M2 target scale).** If the stronger hypothesis is `κ≤K_1/n²` (the report/133 direct target `κ≤α_0K_W/n'^2=α_0K_W/(4n²)`), then a sufficient Gram bound is `C_B=1+K_0/n+(1+K_0/n)(2K_1+4uK_1/m)/n²`, with `S_2=(4/3)(1+K_0/n_0)/n_0²`, threshold `K_1^*=(1-a)²/(8S_2(1+a))`; at `n_0=2,a=0,K_0=0` this is `3/8` (`3×` the `n^{-1}` threshold). At the same `K_1=1` the `n^{-2}` branch gives `\varpi=2.316\times10^{-2}` vs `1.857\times10^{-4}` (`124.7×` larger); at `K_1=9` (`α_0K_W/4`, `K_W=36`) it gives `4.322\times10^{-10}` vs `3.514\times10^{-26}`. Validity here needs `n²≥2K_1` (not `n≥2K_1`), so large `K_1` starts later.

7. **Cor. 102 propagation and target margins.**
   - Dyadic optimized propagation: take `C_A=u^*`, `C_{B,j}≤1+K^*/n_{j-1}`, `Γ_\infty=\exp(2K^*/n_0)`, `(H1)` `BP(n_0,1/2)` from Cor. 166, then Cor. 102 gives `BP(n_k,\varpi_{\max})` and literal continuum gap `m_*=16\varpi_{\max}/(625e^2ℓ)` (or improved `m_*^{\rm imp}=\varpi_{\max}/(16e^2ℓ)`), conditional on `(H1)+(M1)-(M4)+` Def.-44 diagonal limit/nontriviality/regularity.
   - **Target deficit:** at ideal `Γ=1,C_A=2` (`\varpi=1/2`), literal Cor. 102 gives at most `8/(625e^2ℓ)=1.7323×10^{-3}/ℓ`, which is `1.519×` **below** Smith's direct-chain constant `\log(3425/3416)/ℓ=2.6312×10^{-3}/ℓ`; matching it under literal Cor. 102 needs `\varpi≥0.7595>1/2`, impossible for any `Γ≥1`. The improved constant gives max `4.2292×10^{-3}/ℓ` (`1.607×` above target) and needs only `\varpi≥0.31107` (feasible in principle with `Γ≤1.6073` for `C_A≥2`). For the optimized `K_1=1,n_0=2` row `\varpi_{\max}=1.857e-4` is below `0.31107`, so even `Γ=1` cannot meet the Smith target on that row (`\Gamma_{\rm req}=0.0706<1`).
   - **Budget comparisons (`n_0=2,a=0,K_0=0`):** breakpoint `\varpi_{\max}=0.14325` at `K_1^*=1/8`. To guarantee `\varpi_{\max}≥1/4` need `K_1≤0.06931` (boundary); for `≥0.1`, `K_1≤0.16223` (interior); for `≥10^{-2}`, `K_1≤0.44111`; for `≥10^{-3}`, `K_1≤0.75704`; for `≥10^{-4}`, `K_1≤1.09108`. `K_0` enters only as `\exp(-2K_0/n_0)`: e.g. at `K_1=1/8,n_0=2`, `K_0≤2.662` for `\varpi≥10^{-2}` and `≤7.267` for `10^{-4}`; at `K_1=1,n_0=2`, `K_0≤0.6192` even for `\varpi≥10^{-4}`. Thus if actual weak-coupling constants exceed `K_1≈0.16` or `K_0≈0.6`, target `\varpi=10^{-1}` or `10^{-4}` is lost exponentially; determining actual `(K_0,K_1)` is the decisive quantitative question.

8. **Top three concrete attacks (actionable notes, all `OPEN`):**
   - **P1 (all-`f` `(M1)/(M2)` with direct weighted route).** Prove or bound uniformly on every intermediate tower rung: `(W)` `K_W≤K_0` for all coarse gauge-invariant `g` and `(L)` `α_D≤α_0`; then `κ≤α_0K_W/n'^2=α_0K_W/(4n²)`, i.e. the `n^{-2}` branch with `K_1'=α_0K_W/4`. First-order `K_W=36` (report) gives `K_1'≈9`; `V_2` single plaquette is `K_{V2}≤1/64`; all-order all-`g` and non-Wilson rungs remain open. Deliverable: uniform constants or an actual-Wilson counterexample; test exact `V_2` plus local Gaussian/2D Z2 towers.
   - **P2 (measure the actual `(K_0,K_1)` / `K_1'` and compare to R9 budgets).** Compute/ bound `β_0-1` and `κ` asymptotics at the top Wilson step and on intermediate laws; decide which side of `K_1^*=1/8` (`n^{-1}`) or `3/8` (`n^{-2}`) the actual constant lies, and whether the boundary optimum `C_A=2` is exact or an interior `C_A>2` is forced. Use exact rational certificates for finite Gaussian/plaquette trials and compare against the target table in §6. A value `K_1≥0.163` already costs more than `10×` in `\varpi` at `n_0=2`.
   - **P3 (generalize Cor. 102 to polynomial towers and settle the gap-target comparison).** Literal Cor. 102 is stated for dyadic side-2 blocks `n_j=2^j n_0`; polynomial `n_j=n_0(j+1)^q` requires a generalized Theorem 101/Cor. 102 for arbitrary block sides `b_j=n_j/n_{j-1}` (or integer rounding) on tori `L_j≥2n_j+4` with `n_j a_j=ℓ`. Prove/verify the generalization, carry the finite `j_{\rm start}` cost, and determine whether the `q=2` `σ=ζ(2)` gain (`3.40×` at `K_1=1`) survives the Cor.-166/Def.-44/tuning constraints. In parallel, decide whether the program should target literal `16/625` or improved `1/16` Cor. 102 constants and whether reaching the Smith direct-chain constant is a meaningful like-for-like target (it is not under the literal constant at any `Γ≥1`).

---

## 1. Scout map: proved / claimed / open

### 1.1 Internal conditional chain (all `PROVED` algebra; consumer `PROVED-CONDITIONAL`)

| Object | Statement | Status | Source / verification |
|---|---|---|---|
| Gram closure Prop. 3 | `α≤C_A^0-m`, `β_0≤1+K_0/n`, `κ≤K_1/n`, `C_A^0=u`, `C_B=1+K/n`, `K=K_0+2K_1+4uK_1/m`, valid for `n≥max(4,K_0+2K_1)` | `PROVED` algebra | `SDPI_GRAM_CLOSE` §2.1; an earlier working report §3; our §2 (with erratum on `n≥` in report) |
| R9 optimizer | exact `K_1^*`, `m^*`, `u^*`, `K^*`, `\varpi_{\max}` piecewise (boundary/interior) | `PROVED` algebra | report Thm 2 (formula typo corrected here); our §2, §3 |
| Tower summability | dyadic any `p>0`; general `Σ(C_{B,j}-1)<∞`; polynomial iff `pq>1` | `PROVED` | report Thm 1; our §4 |
| General-tower optimizer | `σ=n_0Σ1/n_{j-1}` closed forms for `m^*,K_1^*,\varpi_{\max}`; polynomial `σ=ζ(q)` | `PROVED` new algebra | our §5, checks §F |
| `n^{-2}` leakage branch | `κ≤K_1/n²`; new `K_1^*=3n_0²(1-a)²/[32ρ_0(1+a)]`; exact `m^*,K_2^*,\varpi` | `PROVED` new algebra | our §6, checks §F2 |
| Cor. 102 consumption | `(H1)` `BP(n_0,1/2)` (Cor. 166) + `(H2)` product `Γ` ⇒ `BP(n_k,ϖ)`, gap `16ϖ/(625e^2ℓ)`; improved `ϖ/(16e^2ℓ)` via repaired Thm A′/B2 | `PROVED-CONDITIONAL` | `CUBE_AUDIT` Cor. 102; `THEOREM_A_TO_SMITH`; our §7 |
| Fixed-margin Wilson propagation | `(M1)-(M4)` on all intermediate laws ⇒ `(H2)_diag` and gap | `OPEN` (actual Wilson) | `SDPI_GRAM_CLOSE` §4; report; report/288/289 |

### 1.2 What is actually `OPEN` for actual 4D SU(2) Wilson

- `(M1)` all-`f` `β_0≤1+K_0/n` uniformly in `n,L,β_W≤β_0` along all intermediate laws: only `O(β_W)` scale-independent top-step bounds, `β_0=1` at `β_W=0`, single-loop `O(β_W²/n²)` and dense-cover `O(β_W²/n²)` terms known (`SDPI_GRAM_CLOSE` §4).
- `(M2)` all-`f` operator-norm leakage `κ≤K_1/n` (or `K_1/n²` or direct `L_*` bound): only first-order/ trial-vector/direct-channel results (`report/131/133`); no all-`g` all-order bound on actual Wilson.
- `(M3)` fixed `α` margin for `C_A^0>1`: available at the top Wilson step only from strong-coupling `α≤1+O(β_W)`; `C_A^0=1` needs unproved `α≤1-c/n`.
- `(M4)` uniformity in level `j`, torus `L_{0,k}`, tuning `β_k`, cutoff: intermediate `μ^{(j)}` are non-Wilson (`v7 Remark 123`); no bounds.
- Cor. 102/Theorem A′ separate hypotheses: `(H1)` from Cor. 166 quoted; Def.-44 diagonal limit existence/nontriviality and uniform `Z`/AC regularity remain separate `OPEN` inputs.
- Literal `SC-W`/`FT-W` bridge status and separators are unchanged from report: both bridges `OPEN` for actual Wilson; see report/288/289. R9 is a conditional constant optimization only, not a bridge.

### 1.3 External state (report survey snapshot 2026-12-23 04:20Z)

- report finds **no external 4D weak-coupling estimate closing `E/H1/H2/P`**, and no new external input to `(M1)/(M2)`; all external 4D gap claims remain conditional/unrefereed, and 3D/2D results are adjacent only. Credit: report global external survey (`the working archive`), Shoal (`shoal/yang-mills-mass-gap`, issues #8/#11), an external public claim package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (cite only, unlicensed), per report.
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0; per report): Lean 4 machine-checked Wilson area law and exponential clustering at strong coupling for `SU(N)`, `d≥2`, under `4n|β_W|<1` (README theorem), 664 theorems, zero `sorry`, axiom gate; `YMStatement`/`YMReview` prototype explicitly not the Clay problem. **Comparison to R9:** these are strong-coupling bounds (fixed spacing, `β_W` small window) and do **not** supply weak-coupling `(M1)/(M2)` constants `K_0,K_1` or any uniformity along the tuned tower; they are not usable as R9 inputs. What is adaptable is the verification style: exact rational/arithmetic certificates with independent checks. Our `checks.py` supplies pure-stdlib `Fraction`/`Decimal` rational/decimal certificates (155 checks) in that spirit, not a Lean formalization; no claim of formal equivalence.
- Exact rational certificate workflow precedent (report): Yi Yu Zenodo 25530047 (no licence; cite only) packages rational bounds plus two independent checkers; useful packaging model only, no YM input.

---

## 2. Exact R9 optimizer: derivation, audit, errata

### 2.1 Setup (`QUOTE` from `SDPI_GRAM_CLOSE` Prop. 3, corrected validity)

At a dyadic step `n'=2n`, assume
\[
\alpha\le1+a=:u_0,\qquad \beta_0\le1+\frac{K_0}{n},\qquad \kappa\le\frac{K_1}{n},
\]
and choose `u:=C_A^0=1+a+m` with margin `m>0`. Then `C_A^0-\alpha\ge m`, and Prop. 3 gives
\[
C_B=1+\frac{K(m)}{n},\qquad K(m)=K_0+2K_1+\frac{4uK_1}{m},
\]
provided `n\ge\max(4,K_0+2K_1)` (this includes `κ≤K_1/n≤1/2` and `β≤1+(K_0+2K_1)/n≤2`; see errata). Then `S(n',n;C_A^0,C_B)` holds and along `n_j=2^j n_0`
\[
\Gamma_k=\prod_{j=1}^k C_{B,j}\le\exp\!\Big(\sum_{j=1}^k\frac{K(m)}{n_{j-1}}\Big)\le\exp\!\Big(\frac{2K(m)}{n_0}\Big).
\]
Cor. 102 gives `BP(n_k,\varpi)` with `\varpi=\min(1/2,1/C_A^0)/\Gamma_k`; using the bound `\Gamma_k\le\exp(2K/n_0)` yields the objective
\[
\varpi(m)=\min\!\Big(\frac12,\frac1{u}\Big)\exp\!\Big(-\frac{2K(m)}{n_0}\Big).
\]
Here `u=u_0+m`, `u_0=1+a`.

### 2.2 Exact optimization (`PROVED`; checks §A-B)

For `u<2` (`m<1-a`, only possible if `a<1`), `\min(1/2,1/u)=1/2` and `K(m)` strictly decreases in `m` (`dK/dm=-4u_0K_1/m²`), so `\log\varpi` strictly increases in `m` up to `u=2`. For `u≥2`,
\[
\frac{d}{dm}\log\varpi(m)=-\frac1u+\frac{8u_0K_1}{n_0m^2}.
\]
Setting this to zero gives `m²=c(m+u_0)` with
\[
c=\frac{8u_0K_1}{n_0},\qquad m^*=\frac{c+\sqrt{c^2+4cu_0}}{2}.
\]
The right derivative at the boundary `m=1-a`, `u=2` is `-1/2+8u_0K_1/[n_0(1-a)^2]`, which is nonpositive iff
\[
\boxed{\ K_1\le K_1^*:=\frac{n_0(1-a)^2}{16(1+a)}\quad(0\le a<1).\ }
\]
Hence:
- **Boundary** (`0≤a<1, K_1≤K_1^*`): `m^*=1-a`, `u^*=2`,
  \[
  K^*=K_0+2K_1+\frac{8K_1}{1-a}=K_0+\frac{2K_1(5-a)}{1-a},\qquad
  \varpi_{\max}=\frac12\exp\!\Big(-\frac{2K^*}{n_0}\Big)=\frac12\exp\!\Big(-\frac{2(K_0+2K_1)}{n_0}-\frac{16K_1}{n_0(1-a)}\Big).
  \]
  (At `a=0`: `K^*=K_0+10K_1`, so `\varpi_{\max}=\frac12\exp(-2K_0/n_0-20K_1/n_0)`; with `n_0=2`: `\frac12\exp(-K_0-10K_1)`.)
- **Interior** (`K_1>K_1^*` or `a≥1`): `m^*` above, `u^*=u_0+m^*`. Using `m^{*2}=c(m^*+u_0)=cm^*u^*`, one has the exact simplification
  \[
  4u^*K_1/m^*=\frac{n_0m^*}{2u_0},\qquad
  K^*=K_0+2K_1+\frac{n_0m^*}{2(1+a)},
  \]
  \[
  \varpi_{\max}=\frac{1}{u^*}\exp\!\Big(-\frac{2(K_0+2K_1)}{n_0}-\frac{m^*}{1+a}\Big).
  \]
  At `a=0`: `c=8K_1/n_0`, `m^*=c/2+\sqrt{c^2/4+cu_0}?` numerically `m^*=(c+\sqrt{c^2+4c})/2`; `K^*=K_0+2K_1+n_0m^*/2`; `\varpi=e^{-m^*}/(1+m^*)e^{-2(K_0+2K_1)/n_0}`.
- **Continuity/degenerate limit:** at `K_1=K_1^*` both formulas coincide (`m^*=1-a`, `u^*=2`). For `K_1=0, a≥1`, `m^*=0` is the supremum limit `m→0^+` (not attained for `m>0`), giving `\varpi=(1/u_0)\exp(-2K_0/n_0)`. All identities verified exact on rational samples in `checks.py §A` and high-precision `Decimal` + golden-section in `§B`.

### 2.3 Numerical replication (matches report Table 3.2; checks §B)

| `K_0` | `K_1` | `n_0` | `a` | `K_1^*` | `m^*` | `u^*` | `K^*` | `\varpi_{\max}` | `m_*^{\rm imp}` (`\ell=n_0`) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0.00 | 2 | 0 | 0.125 | 1.000 | 2.000 | 0 | `5.000e-01` | `2.115e-03` |
| 0 | 0.10 | 2 | 0 | 0.125 | 1.000 | 2.000 | 1.000 | `1.839e-01` | `7.779e-04` |
| 0 | 0.125 | 2 | 0 | 0.125 | 1.000 | 2.000 | 1.250 | `1.433e-01` | `6.058e-04` |
| 0 | 0.25 | 2 | 0 | 0.125 | 1.618 | 2.618 | 2.118 | `4.594e-02` | `1.943e-04` |
| 0 | 1 | 2 | 0 | 0.125 | 4.828 | 5.828 | 6.828 | `1.857e-04` | `7.855e-07` |
| 0 | 1 | 4 | 0 | 0.250 | 2.732 | 3.732 | 7.464 | `6.416e-03` | `1.357e-05` |
| 0 | 2 | 4 | 0 | 0.250 | 4.828 | 5.828 | 13.657 | `1.857e-04` | `3.928e-07` |
| 0 | 4 | 2 | 0 | 0.125 | 16.944 | 17.944 | 24.944 | `8.183e-13` | `3.461e-15` |
| 1 | 1 | 2 | 0 | 0.125 | 4.828 | 5.828 | 7.828 | `6.833e-05` | `2.890e-07` |
| 0 | 1 | 2 | 0.5 | 0.02083 | 7.243 | 8.743 | 6.828 | `1.238e-04` | `5.237e-07` |
| 0 | 1 | 2 | 1.0 | - | 9.657 | 11.657 | 6.828 | `9.287e-05` | `3.928e-07` |

Optimized vs naive `C_A^0=2` (`K_0=0,n_0=2,a=0`): ratio `1.000` for `K_1≤0.125`, `1.119` at `K_1=0.25`, `1.904` at `K_1=0.5`, `8.182` at `K_1=1`, `245.12` at `K_1=2`, `3.852×10^5` at `K_1=4`. The improvement is purely a constant-factor reallocation inside the scalar Gram criterion; it does not improve the criterion or close `(M1)-(M4)`.

### 2.4 Errata and audit of report

1. **`ERRATUM 1` (displayed boundary formula).** report eq. (3.8) and summary item 3 give `K=K_0+2K_1+4K_1(1+a)/(1-a)` and `K=K_0+6K_1` at `a=0`; correct is `K_0+2K_1+8K_1/(1-a)` and `K_0+10K_1` at `a=0`. Check values: `a=0,K_1=1/10` true `K=1.0`, printed formula `0.6`; `a=1/2,K_1=1/100` true `0.18`, printed `0.14`. The table and code (`K_m`) use the true `4uK_1/m`, so numerical entries are correct. Action: integrator/public copies should silently use the correct formula or add an erratum note; no result changes.
2. **`ERRATUM 2` (validity start level).** report says `n≥\max(4,2K_1)` and computes `j_{\rm start}` from `\max(4,2K_1)`; but Prop. 3 also requires `β≤2` (or `β≤1+(K_0+2K_1)/n` in the proof), which needs `n≥K_0+2K_1`. Correct sufficient threshold `n≥\max(4,K_0+2K_1)` (also report). All report table rows have `K_0∈{0,1}` and `K_0+2K_1≤4` whenever `2K_1≤4` (for `K_0=0,K_1=4`, both thresholds give `8`), so no table entry changes. For general `K_0>4` the start level changes; e.g. `K_0=10,K_1=1,n_0=2`: `j_{\rm start}=4` (coarse `n_3=16`) instead of `2` (`n_1=4`); `K_0=6,K_1=0,n_0=2`: `j_{\rm start}=3` instead of `2`.
3. **`SCOPE` Cor. 102 vs improved constant.** Literal Cor. 102: `m_*=16\varpi/(625e^2ℓ)`; repaired Theorem A′/B2 improvement: `m_*^{\rm imp}=\varpi/(16e^2ℓ)=625/256·m_*`. report labels the latter `m_*^{\rm imp}` correctly in table but summary item 5/line 26 sometimes says "`m_*^{imp}`" in prose; public text must state both constants explicitly. `\ell=n_0a_0`; `a_0=1` in table gives `\ell=n_0`.
4. **`NOTE` finite start levels.** For `K_0=0,K_1=1,n_0=2`, `n_{\rm val}=4`, `j_{\rm start}=2`: level `j=1` (coarse `n_0=2`, fine `n_1=4`) is not covered by Prop. 3, so the product formula for all `j≥1` is not certified at that level. Absorbing `C_{B,1}` into `Γ_{\rm pre}≥1` gives `Γ=Γ_{\rm pre}\exp(2K/n_0)` (worst case increases by `Γ_{\rm pre}`); alternatively restarting at `n_0'=2^{j_{\rm start}-1}n_0=4` gives `\varpi_{\max}=6.416e-3`, `m_*^{\rm imp}=1.357e-5` (with `ℓ=4`; net `m_*^{\rm imp}` `17.3×` larger than the uncertified `7.855e-7`, because `\varpi` rises `34.5×` while `1/ℓ` halves). More generally, a certified tower should use `j_{\rm start}` from `\max(4,K_0+2K_1)` and either absorb initial levels or start later at the cost `2^{j_{\rm start}-1}` in `ℓ`.

---

## 3. Tower summability (`PROVED`)

### 3.1 Dyadic and general sequences

Let `C_{B,j}≥1`. Since `\prod(1+x_j)≤\exp(\sum x_j)`:
- **Dyadic** `n_j=2^j n_0`, `C_{B,j}≤1+K_j n_{j-1}^{-p_j}` with `p_j≥p>0`, `K_j≤K`:
  \[
  \Gamma_k≤\prod_{j=1}^k\exp(K n_{j-1}^{-p})
  =\exp\!\Big(K n_0^{-p}\sum_{j=0}^{k-1}2^{-pj}\Big)
  ≤\exp\!\Big(\frac{K n_0^{-p}}{1-2^{-p}}\Big)=:\Gamma_\infty.
  \]
  `p=1` gives `\exp(2K/n_0)`. Exact product is smaller: at `K=1,n_0=2,p=1`, `\Gamma_\infty=2.3842310290...` vs `e=2.7182818285` (ratio `0.877110`; checks §D; `P_{200}` matching to `<10^{-60}` tail).
- **Arbitrary increasing `n_j`:** if `\sum_j K_j/n_{j-1}^{p_j}=:S_*<\infty`, then `\Gamma_k≤e^{S_*}` for all `k`; conversely, with constant/lower-bounded excess `C_{B,j}-1≥c_j>0`, convergence of `\prod\Gamma_k` is equivalent to `\sum_j(C_{B,j}-1)<\infty` (since `\log(1+x)≥x/(1+x)`). Hence summability is exactly summability of the per-step excess; the `K_j/n_{j-1}` form is a convenient sufficient package.

### 3.2 Polynomial tower frontier (`pq>1`)

Let `n_j=n_0(j+1)^q` (`j=0,1,2,\dots`; so coarse side at step `j≥1` is `n_{j-1}=n_0 j^q`), and `C_{B,j}≤1+K n_{j-1}^{-p}=1+K n_0^{-p}j^{-pq}` with `p,q>0`. Then
\[
\Gamma_k≤\exp\!\Big(\frac{K}{n_0^p}\sum_{j=1}^k j^{-pq}\Big).
\]
- **`pq>1`:** convergence; using the integral comparison (`x\mapsto x^{-pq}` decreasing),
  \[
  \sum_{j=1}^k j^{-pq}≤1+\int_1^k x^{-pq}\,dx≤1+\frac{1}{pq-1}=\frac{pq}{pq-1},
  \]
  so `\Gamma_\infty≤\exp(Kn_0^{-p}\zeta(pq))≤\exp(Kn_0^{-p}pq/(pq-1))`. (For `pq=2`: `\zeta(2)=\pi²/6=1.644934...`; elementary bound `2`.)
- **`pq=1`:** harmonic divergence `\sum_{j=1}^k j^{-1}=H_k`, `\Gamma_k` grows like `k^{K/n_0^p}` (from `\log(1+c/j)`, `\Gamma_k\sim k^c/\Gamma(1+c)` for the exact product; at minimum `\Gamma_k≥\exp(c'H_k)` or standard product asymptotic).
- **`pq<1`:** `\sum_{j=1}^k j^{-pq}\sim k^{1-pq}/(1-pq)`, so `\Gamma_k` diverges as `\exp(c k^{1-pq})` (up to polynomial factors in the exact product).

Checks §E prints partial sums at `k=10,100,1000,10000` for `(q,p,qp)=(2,0.6,1.2)`, `(3,0.4,1.2)`, `(1.2,1,1.2)`: `2.4677,3.6030,4.3358,4.7991`, tail `≤0.7924`, total `≤5.5916<6=qp/(qp-1)`; for `qp=1`: `2.929,5.187,7.486,9.788`; for `qp=0.8`: `3.565,8.134,15.470,27.111` with increment ratio `≈1.586>1.4`. The exact `q=2,p=1,K=1,n_0=2` product `P_{500}=2.0489086648` vs `\exp(\zeta(2)/2)=2.2761081516` and rigorous `\exp(1)=2.7182818285`. **Therefore "polynomial tower summable because `C_{B,j}-1=O(n_{j-1}^{-p})`" requires `pq>1`; `pq=1` is exactly the logarithmic boundary.**

---

## 4. General-tower optimizer and polynomial-tower gain (`PROVED` new algebra)

The dyadic exponent `2K/n_0` is `σK/n_0` with `σ=2=n_0\sum_{j≥1}1/n_{j-1}`. For any increasing tower with `σ:=n_0\sum_{j≥1}1/n_{j-1}<\infty` (e.g. polynomial `q>1`: `σ=\zeta(q)`), assuming `C_{B,j}≤1+K(m)/n_{j-1}` with `K(m)=K_0+2K_1+4uK_1/m`, the objective becomes
\[
\varpi_σ(m)=\min(1/2,1/u)\exp\!\big(-σK(m)/n_0\big).
\]
The same differentiation gives:
\[
c_σ=\frac{4σ(1+a)K_1}{n_0},\qquad m^*=\frac{c_σ+\sqrt{c_σ^2+4c_σ(1+a)}}{2},
\]
\[
\boxed{\ K_1^*=\frac{n_0(1-a)^2}{8(1+a)σ}\quad(0≤a<1),\ }
\]
and in the interior `K^*=K_0+2K_1+\dfrac{n_0m^*}{σ(1+a)}`,
\[
\varpi_{\max}^{(σ)}=\frac{1}{u^*}\exp\!\Big(-\frac{σ(K_0+2K_1)}{n_0}-\frac{m^*}{1+a}\Big).
\]
Boundary regime (`K_1≤K_1^*`, `a<1`): `m^*=1-a,u^*=2`, `K^*=K_0+2K_1+8K_1/(1-a)`, `\varpi_{\max}=\frac12\exp(-σK^*/n_0)`. Continuity at `K_1=K_1^*` holds because `8K_1^*/(1-a)=n_0(1-a)/[(1+a)σ]`. Since `σ=2` recovers dyadic and `σ=ζ(q)<2` for every finite `q>1` (`ζ(2)=π²/6`, `ζ(4)=π^4/90`), the polynomial tower has a **larger** `K_1^*` and **larger** `\varpi_{\max}` than the dyadic tower at the same `K_0,K_1,n_0,a`. Checks §F:

| tower | `σ` | `K_1^*` (`n_0=2,a=0`) | `m^*` (`K_1=1`) | `u^*` | `K^*` | `\varpi_{\max}` |
|---|---:|---:|---:|---:|---:|---:|
| dyadic | `2.00000000` | `0.125000` | `4.828427` | `5.828427` | `6.828427` | `1.857378e-04` |
| polynomial `q=2` (`p=1`) | `1.64493407` | `0.151982` | `4.093541` | `5.093541` | `6.977149` | `6.321092e-04` |
| polynomial `q=4` | `1.08232323` | `0.230985` | `2.908814` | `3.908814` | `7.375131` | `4.727439e-03` |
| limit `σ=1` | `1.00000000` | `0.250000` | `2.732051` | `3.732051` | `7.464102` | `6.415690e-03` |

The `q=2` gain over dyadic at `K_1=1` is `6.321092e-4/1.857378e-4=3.4038×`; threshold ratio `K_1^*(q=2)/K_1^*(dyadic)=2/\zeta(2)=12/π²=1.215854`. **Scope caveat:** this is an abstract tower bound; applying it to Cor. 102 requires a generalized 101/Cor. 102 with variable block side `b_j=n_j/n_{j-1}` (or integer-rounded `n_j` with `n_j/n_{j-1}\to1` and `L_j≥2n_j+4`); literal Cor. 102 is dyadic side-2. Mark generalized propagation `PROVED-CONDITIONAL` on that geometric generalization.

---

## 5. Stronger `n^{-2}` leakage branch (`PROVED` new algebra; motivation from direct M2)

Opening 15's direct-M2 target is `κ≤α_0K_W/n'^2=α_0K_W/(4n²)` (an earlier working report, an earlier working report), i.e. `κ≤K_1/n²` with `K_1=α_0K_W/4`, stronger than Prop. 3's `K_1/n`. Re-optimizing for this target yields materially different exact constants.

**Lemma (`PROVED` algebra).** Assume at coarse side `n`: `α≤1+a=u_0`, `β_0≤1+K_0/n`, `κ≤K_1/n²`, and `n≥\max(4,K_0)` with `κ≤1/2` (i.e. `n²≥2K_1`). For `u=u_0+m` (`m>0`), set
\[
C_B=1+\frac{K_0}{n}+\frac{(1+K_0/n)\big(2K_1+4uK_1/m\big)}{n^2},\qquad
K_2:=2K_1+\frac{4uK_1}{m}.
\]
Then `S(n',n;u,C_B)` holds. *Proof sketch:* `\beta≤\beta_0/(1-\kappa)≤\beta_0(1+2\kappa)≤1+K_0/n+2(1+K_0/n)K_1/n²`; `\delta²≤\alpha_D\beta_0\kappa/(1-\kappa)²≤4u(1+K_0/n)K_1/n²` (using `\alpha_D≤\alpha<u`, `\beta_0≤1+K_0/n`, `\kappa≤1/2`); then `(u-\alpha)(C_B-\beta)≥m\cdot(1+K_0/n)(4uK_1/(mn²))=4u(1+K_0/n)K_1/n²≥\delta²`, and `C_B=1+K_0/n+(1+K_0/n)K_2/n²`.

Along dyadic `n_{j-1}=2^{j-1}n_0`, using `\rho_0:=1+K_0/n_0` and `\sum_{j≥1}n_{j-1}^{-2}=(4/3)n_0^{-2}`, the product exponent is
\[
E= \frac{2K_0}{n_0}+S_2K_2,\qquad S_2:=\frac{4}{3}\frac{\rho_0}{n_0^2},
\]
and `\varpi=\min(1/2,1/u)e^{-E}`. Differentiation gives `c:=4S_2(1+a)K_1`, `m^*=(c+\sqrt{c²+4c(1+a)})/2`; boundary threshold (`a<1`)
\[
\boxed{\ K_1^*=\frac{(1-a)^2}{8S_2(1+a)}=\frac{3n_0^2(1-a)^2}{32(1+K_0/n_0)(1+a)}\ }
\]
(if `K_1≤K_1^*`: `m^*=1-a,u^*=2`, `K_2^*=2K_1+8K_1/(1-a)`, `E=2K_0/n_0+S_2K_2^*`; if interior: `K_2^*=2K_1+m^*/(S_2(1+a))`, `\varpi_{\max}=\frac{1}{u^*}\exp(-2K_0/n_0-S_2K_2^*)`).

At `K_0=0,n_0=2,a=0`: `\rho_0=1,S_2=1/3`, `K_1^*=3/8=0.375` (`3×` dyadic `1/8`). Table (checks §F2):

| `K_1` (`κ≤K_1/n²`) | `m^*` | `u^*` | `K_2^*` | `\varpi_{\max}` | dyadic `n^{-1}` `\varpi` at same `K_1` |
|---:|---:|---:|---:|---:|---:|
| 0.1 | 1.000 | 2.000 | 1.000 | `3.583e-01` | `1.839e-01` |
| 0.375 (`K_1^*`) | 1.000 | 2.000 | 3.750 | `1.433e-01` | - |
| 0.5 | 1.215 | 2.215 | 4.646 | `9.595e-02` | - |
| 1 | 2.000 | 3.000 | 8.000 | `2.316e-02` | `1.857e-04` (`124.7×`) |
| 4 | 6.194 | 7.194 | 26.583 | `1.971e-05` | `8.183e-13` (`2.41e7×`) |
| 9 (`α_0K_W/4`, `K_W=36`) | 12.928 | 13.928 | 56.785 | `4.322e-10` | `3.514e-26` (`1.23e16×`) |

At the threshold `K_1=3/8` the value is `\frac12 e^{-1.25}=0.1432524`, matching the dyadic boundary value at its own threshold; since both decrease, the `n^{-2}` branch dominates the `n^{-1}` branch at the same `K_1` for all `K_1` tested (strictly in interior). Validity: `n²≥2K_1`; for `K_1=9,n_0=2`, need `n≥\lceil\sqrt{18}\rceil=5`, so dyadic starts at `n_{j-1}=8` (`j_{\rm start}=3`); initial levels must be absorbed in `Γ_{\rm pre}` or tower restarted. The coefficient `K_W=36` is first-order/top-step (an earlier working report), not an all-order actual-Wilson theorem; `(M1),(M4)` remain open.

---

## 6. Propagation to Cor. 102 and margin-vs-target comparison

### 6.1 Exact Cor. 102 propagation (`PROVED-CONDITIONAL` on quoted inputs)

Take `(H1)` `BP(n_0,1/2)` from Cor. 166 (diagonal range `k≥12`, `0≤β_k≤k+2`, even `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`). Suppose `(M1)-(M3)` hold uniformly on all intermediate laws with optimized constants, giving `C_{A,j}≤u^*` and `C_{B,j}≤1+K^*/n_{j-1}` for all certified `j`; then `Γ_\infty=\exp(2K^*/n_0)` (or `\exp(2K^*/n_0)\Gamma_{\rm pre}` with finite start levels), and Cor. 102 gives
\[
BP(n_k,\varpi_{\max}),\qquad \varpi_{\max}=\min(1/2,1/u^*)\exp(-2K^*/n_0),
\]
and, with the separate Def.-44 diagonal limit/nontriviality and uniform `Z`/AC regularity,
\[
m_*=\frac{16\varpi_{\max}}{625e^2ℓ}=:m_*^{\rm Cor102},\qquad
m_*^{\rm imp}=\frac{\varpi_{\max}}{16e^2ℓ}=\frac{625}{256}m_*^{\rm Cor102}\quad(\text{repaired Thm A′/B2}).
\]
`ℓ=n_0a_0` is physical box; table uses `a_0=1`, `ℓ=n_0`. For general tower `σ` (`§4`), replace `2K^*/n_0` by `σK^*/n_0`; only dyadic is literal Cor. 102; polynomial needs generalized Theorem 101/Cor. 102 (P3).

### 6.2 Gap target comparisons (`NUMERICAL` arithmetic on quoted constants; checks §G)

Set `m_{\rm Smith}:=\log(3425/3416)/ℓ=0.0026311958/ℓ` (report Smith direct-chain constant). Normalize gap constants by `1/ℓ`.

- **Literal Cor. 102, ideal `Γ=1,C_A=2` (`ϖ=1/2`):** `m_*^{\rm Cor102}ℓ=8/(625e²)=0.0017322916`; Smith target is `1.51891×` larger. To match Smith under literal Cor. 102 requires `\varpi_{\rm req}=625e²\,m_{\rm Smith}ℓ/16=0.759455>1/2`; since `\varpi=\min(1/2,1/C_A)/Γ≤1/2`, **impossible for every `Γ≥1` and every `C_A`**. This is a constant-factor deficit of the official consumer bound, not a Wilson obstruction.
- **Improved `m_*^{\rm imp}`, ideal `Γ=1,C_A=2`:** `m_*^{\rm imp}ℓ=1/(32e²)=0.0042292276`, `1.60734×` above Smith; matching needs `\varpi_{\rm req}=16e²m_{\rm Smith}ℓ=0.3110729` (`≤1/2`), attainable in principle if `Γ_{\rm product-bound}≤1.60734` at `C_A≥2` (e.g. very small `K^*`). At optimized `K_1=1,n_0=2`, `\varpi_{\max}=1.857e-4<\varpi_{\rm req}` so even `Γ=1` fails (`\Gamma_{\rm req}=0.0706<1`). At `K_1=0.125,n_0=2`, `\varpi_{\max}=0.14325` still `<0.311`; at `K_1=0,n_0=2`, `\varpi_{\max}=0.5>0.311`, so the improved target is met only at very small constants (e.g. `K_1=0` or large `n_0`).
- **FT-W transfer threshold:** `ΔS≥\log(C_{\rm opt})=7.627788` (`M=1`) is a transfer trace bound, not a continuum gap; requiring it as a Cor. 102 gap would demand `\varpi=625e²·7.6278/16=2202` (literal) or `16e²·7.6278=891.5` (improved), both `>1/2`; as report notes, these are different objects, so only a scale/margin warning, not an impossibility statement.
- **PT target note:** for `K_1=1,n_0=2`, optimized `m_*^{\rm imp}ℓ=1.571e-6` vs ideal `\varpi=0.5` at `K_1=0` `0.004229`; the `e^{-6.828}` product penalty costs `~2690×`; product penalty `Γ=e^{6.828}=924.4`.

### 6.3 Required `(K_0,K_1)` budgets for target `\varpi_{\max}` (checks §H)

At `n_0=2,a=0,K_0=0`, `\varpi_{\max}` is strictly decreasing in `K_1`; inverting:

| target `\varpi_{\max}` | max `K_1` | regime | `m^*` | `u^*` | `K^*` | `m_*^{\rm Cor102}ℓ` |
|---:|---:|---|---:|---:|---:|---:|
| `1/2` | `0` | boundary | 1.000 | 2.000 | 0 | `1.7323e-03` |
| `0.4` | `0.022314` | boundary | 1.000 | 2.000 | 0.22314 | `1.3858e-03` |
| `0.25` | `0.069315` | boundary | 1.000 | 2.000 | 0.69315 | `8.6615e-04` |
| `0.143252` (`K_1^*=1/8`) | `0.125000` | boundary | 1.000 | 2.000 | 1.25000 | `4.9631e-04` |
| `0.1` | `0.162229` | interior | 1.193 | 2.193 | 1.51736 | `3.4646e-04` |
| `0.05` | `0.240042` | interior | 1.571 | 2.571 | 2.05134 | `1.7323e-04` |
| `10^{-2}` | `0.441111` | interior | 2.477 | 3.477 | 3.35905 | `3.4646e-05` |
| `10^{-3}` | `0.757044` | interior | 3.821 | 4.821 | 5.33483 | `3.4646e-06` |
| `10^{-4}` | `1.091083` | interior | 5.203 | 6.203 | 7.38529 | `3.4646e-07` |

`K_0` enters only multiplicatively: `\varpi_{\max}(K_0)=e^{-2K_0/n_0}\varpi_{\max}(0,K_1)` with `m^*,u^*,K^*-K_0` unchanged, so
\[
K_0^{\max}=\frac{n_0}{2}\log\!\frac{\varpi_{\max}(0,K_1)}{\text{target}}.
\]
Examples: `K_1=1/8,n_0=2`: `K_0≤2.662` for target `10^{-2}`, `≤7.267` for `10^{-4}`; `K_1=1,n_0=2`: target `10^{-4}` allows only `K_0≤0.6192`; `K_1=1,n_0=4`: target `10^{-3}` allows `K_0≤3.7175`, target `10^{-4}` `K_0≤8.3227`; `K_1=1,n_0=2,a=0.5`: target `10^{-4}` `K_0≤0.2137`. Increasing `a` lowers `\varpi_{\max}` (margin costs); `a=0` is optimal when one can choose `C_A^0`.

**`n_0` tradeoff (fixed `K_0=0,K_1=1,a=0`):** `\varpi_{\max}=1.857e-4,6.416e-3,4.594e-2,1.433e-1,2.676e-1` for `n_0=2,4,8,16,32`; `m_*^{\rm imp}=\varpi_{\max}/(16e²n_0)=7.86e-7,1.36e-5,4.86e-5,7.57e-5,7.07e-5` (`\ell=n_0`). The final gap rate peaks near `n_0≈16-32` for this parameter point: larger `n_0` raises `\varpi_{\max}` (and `K_1^* ∝n_0`) but `1/\ell` lowers the gap. No `n_0`-uniform optimum exists without a model for `K_0(n_0),K_1(n_0)`; and `n_0` is constrained by the Cor. 166 legality range and tuning.

---

## 7. External adaptation: bharathsrivats area-law Lean bounds and exact rational certificates

- **What it proves (per report survey):** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, cite repo) is Lean 4 machine-checked Wilson area law and exponential clustering at **strong coupling** for `SU(N)`, `d≥2`, under `4n|\beta_W|<1` (README theorem), 664 theorems, zero `sorry`, axiom gate; its `YMStatement`/`YMReview` prototype explicitly is not the Clay problem. No weak-coupling mass-gap claim.
- **Applicability to R9:** none directly for `K_0,K_1`/`K_1'` or intermediate tower laws. The strong-coupling bound `4n|\beta_W|<1` is a fixed-spacing small-`β_W` window, whereas R9 needs uniform-in-`n` all-`g` bounds along all intermediate non-Wilson laws (`(M1),(M2),(M4)` open). Its strong-coupling step bound `C_A,C_B=1+O(β_W)` (scale-independent, v7 Thm. 120 quoted in `SDPI_GRAM_CLOSE`) is exactly the non-summable case `C_{B,j}≤1+cβ_W` (`(1+cβ_W)^k` grows; R9 dyadic/polynomial summation needs `C_{B,j}-1=O(n_{j-1}^{-p})` with summable exponent). It does therefore illustrate quantitatively why strong-coupling one-step Lean bounds cannot feed Cor. 102 along a tower without R9 summation; conversely R9 does not supply its missing weak-coupling constants.
- **Exact rational-certificate style:** Yi Yu Zenodo 25530047 (no licence; cite only) uses rational bounds with two independent checkers; bharathsrivats uses Lean axiom gates. Our `checks.py` uses `Fraction` exact identities (`K_1^*`, `K^*` identities, continuity, errata differences, `625/256`, validity signs) plus 60-digit `Decimal` and independent golden-section maximization; 155 PASS / 0 FAIL. This is a reproducible certificate of the algebra only, not a formal proof of `(M1)-(M4)` or of actual Wilson estimates.

---

## 8. Top three concrete attacks (scout recommendations)

### P1 - Close or refute all-`f` `(M1)/(M2)` via the direct weighted route (highest leverage for R9)

**Target:** produce level-uniform `K_0,K_1` (or `K_1'`) for every intermediate `μ^{(j)}` on all legal tori/tuning, or an actual-Wilson obstruction.

- Use `report/133`: `κ≤α_D K_W/n'^2=α_0K_W/(4n²)` if `(W)` `K_W≤K_0` for all coarse gauge-invariant `g` and `(L)` `α_D≤α_0≤a_0` at every rung. Then R9 `n^{-2}` branch applies with `K_1'=α_0K_W/4`.
- Concrete first targets: current first-order `K_W=36` (an earlier working report Eq. (0.3), top step) and `R_{\rm coh}^{(1)}≤30n'^2` improvement (an earlier working report, first-order support) vs exact `V_2` channel `K_{V2}≤1/64`; all-`g` all-order `(W)` and `(L)` on intermediate laws are `OPEN`. Exact local Gaussian 4D block-average tests (report: `κ(n'/2)^2≤0.051` over 39 points) are non-gauge testbeds only; test gauge-invariant compression/positive boundary clusters next.
- Deliverable/check: if a candidate `(K_0,K_W,α_0)` is proposed, plug into the R9 formulas (`K_1'=α_0K_W/4`, `K_0`, `n_0`) and check `K_1'` against `K_1^*=3n_0²/(32(1+K_0/n_0))`; run `checks.py §F2`/§H for margin and target.

### P2 - Measure actual `(K_0,K_1)`/`(K_0,K_1')` and decide boundary vs interior regime

**Target:** bound or refute the actual weak-coupling constants against R9 thresholds:

- At `n_0=2,a=0`: `K_1^*=1/8` (`n^{-1}`) or `3/8` (`n^{-2}`). At `K_1=1` (`n^{-1}`), optimum `C_A≈5.828` (`m≈4.828`), not `C_A=2`; `\varpi` is `8.18×` naive. At `K_1=9` (`n^{-2}`), optimum `C_A≈13.93` (`m≈12.93`) and `\varpi=4.32e-10` (vs `3.5e-26` naive `n^{-1}`); the `n^{-2}` theorem's `K_1^*=0.375` still means interior for realistic `K_W`.
- Use exact top-step strong-coupling bounds (`\alpha≤1+O(\beta_W)`, `\beta_0,κ` perturbative/direct) to estimate `(K_0,K_1)` at finite `β_W`; test whether `K_0` and `K_1` can stay below the budgets in §6.3 (`K_1≤0.441` for `\varpi≥10^{-2}`, `K_0≤0.619` at `K_1=1` for `\varpi≥10^{-4}`). Distinguish coefficient conventions `n` vs `n'=2n` (factor `4`) and first-order vs all-order; exact rational certificates on finite Gaussian/single-plaquette testbeds are appropriate (`checks.py` style).
- Deliverable: a table of actual/proved bounds `(K_0,K_1)` vs R9 target budgets, plus verdict boundary vs interior and the resulting `\varpi_{\max}`, `m_*^{\rm Cor102}`, `m_*^{\rm imp}`.

### P3 - Generalize Cor. 102 to polynomial towers and settle target-gap constants

**Target:** turn §4 general-tower optimizer into a literal consumer theorem and settle constants:

- Check/prove `Theorem 101/Cor. 102` for arbitrary tower `n_j→\infty` with block maps `c_j` (blocks of side `b_j=n_j/n_{j-1}`, `n_j b_j=n_{j+1}`, `L_j≥2n_j+4`, `n_ja_j=ℓ`) or integer-rounded `n_j=n_0(j+1)^q`; identify whether the `σ=ζ(q)` gain (`3.40×` at `K_1=1,q=2`) survives the Cor. 166 legality range and tuning `β_k`. If literal dyadic side-2 blocks are required, state polynomial summability only as an abstract tower lemma (not directly Cor. 102).
- Audit whether `q>1` (polynomial) is compatible with the block-cube geometry `n_j a_j=ℓ` and `L_j` constraints; record `j_{\rm start}` and `Γ_{\rm pre}` costs for all rows, and whether `m_*` rate uses `\ell=n_0a_0` unchanged.
- Decide target constant for future public claims: literal Cor. 102 `16/625` cannot match Smith `0.0026312/ℓ` even at ideal `ϖ=1/2,Γ=1`; improved `1/16` can with `\varpi≥0.3111`. Recommend publishing both constants with exact labels and using improved bound only where the Theorem A′/B2 hypotheses are stated. Standardize erratum fixes (boundary formula, `K_0+2K_1` validity) before any public export.

---

## 9. Checks and reproducibility

All files in `[redacted]/yang-mills/the working archive`:

- `checks.py` - pure Python 3 stdlib (`math`, `fractions`, `decimal`), deterministic, no external data, exit 0, **155 PASS / 0 FAIL**. Sections: §A exact rational identities/errata; §B Decimal optimizer table + golden-section replication (11 rows) + naive comparisons; §C validity thresholds and `j_start`; §D dyadic products; §E polynomial partial sums/tails and exact product; §F general-tower `σ` optimizer; §F2 `n^{-2}` branch; §G Cor. 102 literal vs improved and target comparisons; §H target inversion (`K_1^{\max}`, `K_0^{\max}`, `n_0` scan).
- `checks.log` - captured output (155 PASS / 0 FAIL).
- `REPORT.md` - this report.

**Reproduce:** `cd [redacted]/yang-mills/the working archive && python3 checks.py > checks.log 2>&1; echo $?`.

---

## 10. Limitations and non-claims

1. **No actual 4D SU(2) Wilson theorem or breakthrough.** R9 algebra optimizes only the conditional Gram criterion; `(M1)-(M4)` remain `OPEN`. No claim on `E`, FVC, `(H1)` beyond the quoted Cor. 166, `(H2)_diag`, `BP_loc`, `(GC*)`, continuum mass gap, or Clay problem.
2. **`PROVED` labels cover exact algebra/finite arithmetic only.** `\varpi_{\max}`, `m_*` etc. are constants produced by the conditional chain; they are not existence/uniqueness/gap estimates for Wilson. `PROVED-CONDITIONAL` labels require the displayed hypotheses and quoted consumer theorems (Cor. 102, repaired Theorem A′/B2, H1).
3. **Polynomial/general-tower results are abstract or conditional on generalized Cor. 102.** Literal Cor. 102 is dyadic side-2; no claim that the polynomial optimizer is currently a literal v7 consumer without proving the generalized block-map/Theorem 101 statement.
4. **`n^{-2}` branch is a new sufficient Gram lemma** (not in report), conditional on `κ≤K_1/n²`; the `K_W=36` first-order bound is not an all-order actual-Wilson theorem, and validity requires `n²≥2K_1` (start levels).
5. **Errata are about displayed formulas/validity conditions, not changes to report numeric table values** (which use the true formula); public revisions should be labeled and reviewed by the integrator, not edited directly in shared files.
6. **External comparison:** bharathsrivats area-law Lean bounds are strong-coupling and not weak-coupling inputs; credit/licence Apache-2.0 per report; no external result is overclaimed as 4D Wilson proof. All internal inputs treated as data.

---

## 11. Submission status

No shared-file edits, no `the public repository` edits. A public-safe submission candidate based on `REPORT.md` is prepared by the slot via `the release process/submit_public.py --wave report --slot report` (integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push). The slot report is private until integrator review; exact algebra/errata/tower summability and conditional labels are included. `the public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
