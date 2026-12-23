# report - E2 Exploit-Bridge: Opening 20 (R9) optimized Gram margin, exact dyadic product, tower summability, and Cor. 102 propagation

**Slot:** report (Opening 20, E2 Exploit-Bridge) · **Date:** 2026-12-23 IST

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`/`ERRATUM`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged (`OPEN`).** `(M1)` all-`f` β₀≤1+K₀/n, `(M2)` κ≤K₁/n, `(M3)` α≤1+a, and their level-uniform versions over intermediate non-Wilson laws `(M4)` remain unproved (`QUOTE` earlier working reports/134/287). Nothing here closes mass-gap route, mass-gap routeI, or the Clay mass gap. All positive results below are **conditional algebraic closure/consumer theorems** plus exact threshold/obstruction arithmetic.

2. **Exact closed-form optimizer (`PROVED`, restated cleanly).** For the quoted Gram closure with `u=C_A^0`, margin `m=u-1-a>0`, `K(m)=K₀+2K₁+4uK₁/m`, and dyadic bound `ϖ≤min(1/2,1/u) exp(-2K(m)/n₀)`, introduce `β:=8K₁/n₀` and `y:=m/(1+a)`. The interior optimizer and threshold are
   \[
   y^*=\frac{\beta+\sqrt{\beta^2+4\beta}}2,\qquad
   m^*=(1+a)y^*,\quad u^*=(1+a)(1+y^*),\quad K^*=K_0+2K_1+\frac{n_0y^*}{2},
   \]
   \[
   \varpi_{\max}=\frac{1}{(1+a)(1+y^*)}\exp\!\Big(-\frac{2(K_0+2K_1)}{n_0}-y^*\Big)
   \quad(K_1>K_1^*\ \text{or}\ a\ge1),
   \]
   with threshold `K₁*=n₀(1−a)²/[16(1+a)]` (`0≤a<1`). In the boundary regime `K₁≤K₁*`: `m*=1−a`, `u*=2`, `K=K₀+2K₁+8K₁/(1−a)`, `ϖ_max=½exp(−2K/n₀)`; at threshold this equals `K₀+n₀(1−a)(5−a)/[8(1+a)]` and `ϖ_max=½ exp(−2K₀/n₀−(1−a)(5−a)/[4(1+a)])`. Exact sample `n₀=2,K₀=0,a=0,K₁=1`: `y*=2+2√2`, `u*=3+2√2`, `K*=4+2√2`, `ϖ_max=(3−2√2)e^{-4-2√2}=1.8573785×10⁻⁴` (matches report table to 1e-15).

3. **Two errata in report (`ERRATUM`, table/conclusions unaffected).**
   - **E1 (eq. 3.8, line 163).** The printed boundary formula `K=K₀+2K₁+4K₁(1+a)/(1−a)` and `K=K₀+6K₁` at `a=0` are wrong: with `u=2`, `m=1−a`, `4uK₁/m=8K₁/(1−a)`, so `K=K₀+2K₁+8K₁/(1−a)` and at `a=0` **`K=K₀+10K₁`**, not `K₀+6K₁`. At `K₁=1/8,n₀=2,a=0` correct `K=5/4` (the table's `1.25`), printed formula gives `3/4`. report's own table and checks used the correct `K`.
   - **E2 (validity threshold, §3.2 line 189).** The proof step `β−1≤(K₀+2K₁)/n` needs `n≥K₀+2K₁`; with `K₀≥0` the sufficient validity threshold is **`n≥N_min:=max(4,K₀+2K₁)`**, not `max(4,2K₁)`. Witness (proof-step, not a Gibbs counterexample): `K₀=10,K₁=1,n=4` admits `β₀=1+10/4=3.5`, `κ=1/4`, so `β≤β₀/(1−κ)=14/3`, `β−1=11/3>3=(K₀+2K₁)/n`; `n=4` passes the printed `max(4,2K₁)` but fails `K₀+2K₁=12`.
   - **Clarification E3 (`ℓ` cost of `j_start`).** If only initial levels violate `n≥N_min` and the `S`-bounds there are absorbed into a finite `Γ_pre`, `ℓ=n₀a₀` is unchanged (no automatic `2^{j_start}` loss in `m_*^{imp}`). A factor `2^{j_start}` arises only if one insists on re-basing the coarse lattice spacing `a₀` fixed (replacing `n₀` by `2^{j_start}n₀`), which also drops the `(H1)` coarse input unless reproved at the non-Wilson level. Both `Γ_pre` and `(H1)` must be stated explicitly.

4. **New exact dyadic-product tightening (`PROVED` identity + rigorous rational bounds; optimizer `NUMERICAL`).** Replace the crude `∏(1+K/(2^{j-1}n₀))≤exp(2K/n₀)` by the exact infinite product
   \[
   \Gamma_k\le P(x):=\prod_{j\ge0}\Big(1+\frac{x}{2^j}\Big),\qquad x=K/n_0,\qquad
   \log P(x)=\sum_{j\ge0}\log(1+x2^{-j}),
   \]
   with the PROVED simple analytic corollary `P(x)≤(1+x)e^x` (since `logP=log(1+x)+Σ_{j≥1}log(1+x/2^j)≤log(1+x)+x`). In `y`-coordinates `K=K₀+2K₁+4K₁(1+1/y)` and the interior objective is `logϖ=−log[(1+a)(1+y)]−logP(K/n₀)`, with exact stationarity `−1/(1+y)+(4K₁/(n₀y²))L'(x)=0`, `L'(x)=Σ_{j≥0}1/(2^j+x)<2`. Thus the exact-product optimum has smaller `u` than the exponential-bound optimizer and a **much larger** `ϖ`. At `K₁=1,K₀=0,n₀=2,a=0`: `y*=2.04041`, `u*=3.04041`, `K*=7.96039`, `P(7.96039/2)=70.56485`, `ϖ_exact=4.66100×10⁻³` versus `ϖ_exp=1.85738×10⁻⁴` (**25.09×**; `205.3×` over naive `u=2` exp bound `2.270×10⁻⁵`). At `K₁=4` the gap is `4.14×10⁷×`. At `y=2.04` rational certificates prove derivative >0, derivative <0 at `y=2.05`, and `4.660999×10⁻³≤ϖ(y=2.04)≤4.660999×10⁻³` using exact `Fraction` bounds. Exact-product boundary threshold at `K₀=0,n₀=2,a=0` is `K₁*_exact≈0.19659` (rational bracket `(0.196,0.197)`; vs `0.125` exp).

5. **Polynomial/general tower summability frontier (`PROVED` sharp).** Let `ε_j=C_{B,j}−1≥0`, `S_k=Σ_{j=1}^kε_j`. Since `log(1+ε)≤ε`, `logΓ_k≤S_k`; if `ε_j≤1/2` eventually, `log(1+ε_j)≥(2/3)ε_j` and in fact `logΓ_k/S_k→1` when `ε_j→0`. Hence `sup_kΓ_k<∞` **iff** `Σ_jε_j<∞` (for `ε_j→0`; otherwise `C_{B,j}≥1+δ` infinitely often diverges). For `n_j=n₀(j+1)^q` and `ε_j≤K n₀^{-p}j^{-pq}`: `pq>1` gives `Γ_k≤exp(K n₀^{-p}ζ(pq))` (`PROVED`); `pq=1` gives `Γ_k=Θ(k^{K/n₀^p})` with exact leading `logΓ_k=(K/n₀^p)H_k+O((K/n₀^p)²)`; `pq<1` gives `logΓ_k=(1+o(1))K n₀^{-p}k^{1-pq}/(1-pq)`. At the critical `pq=1`, logarithmic excess `K/[n₀^p j(\log(j+1))^r]` converges iff `r>1`. Dyadic `p>0` is `Γ_k≤exp(K n₀^{-p}/(1−2^{-p}))` (report Thm 1), sharpened here to `P(K/n₀)` at `p=1`.

6. **Cor. 102 propagation and target comparison (`PROVED-CONDITIONAL`; exact arithmetic).** With `(H1) BP(n₀,1/2)` (Cor. 166), level-uniform `(M1)-(M3)`, and `C_{B,j}≤1+K(m)/n_{j−1}` for all levels in the Gram range, Cor. 102 yields `BP(n_k,ϖ)` with `ϖ=min(1/2,1/u)/Γ`, `Γ≤P(K(m)/n₀)` (or `Γ_pre P(...)` if early levels are absorbed). Then Theorem A′/B2 gives `m_*^{imp}≥ϖ/(16e²ℓ)` (and original Theorem A gives `m_*≥16ϖ/(625e²ℓ)`), conditional also on the separate Def.-44 diagonal-limit/nontriviality/AC-regularity inputs (`QUOTE` report/CUBE_AUDIT). **Exact target contrast:** `ϖ≤1/2` always. Using original Theorem A, max possible `m_*ℓ=8/(625e²)=0.00173229 < log(3425/3416)=0.00263120` (**Smith constant unreachable even with ideal closure**, ratio 1.519); repaired Theorem A′ max `1/(32e²)=0.00422923 > Smith` (ratio 1.607). Matching Smith via A′ requires `ϖ≥16e²log(3425/3416)=0.31107285<1/2`; via original A requires `0.759455>1/2` (impossible). At `K₀=0,n₀=2,a=0`, required `K₁≲0.04746` (exp bound) / `0.05130` (exact product; rational certificate `0.051<K₁,max<0.052`), i.e. about **20× below** the benchmark `K₁=1`. Benchmark `K₁=1` exact-product gives `m_*^{imp}ℓ=3.94×10⁻⁵`, still **66.7× below** Smith `0.0026312` (and `1.94×10⁵` below FT-W `M=1` gap threshold `7.6275`, different object).

7. **Scope comparison with external Lean/rational certificates (`QUOTE`, no transfer).** `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, credit Bharat G. Srivats; via report §7/§8): Lean 4 machine-checked Wilson area law and exponential clustering at **strong coupling** `SU(N), d≥2, 4n|β_W|<1`, 664 theorems, zero `sorry`, axiom gate; its `YMStatement/YMReview` explicitly is not the Clay problem - all `CLAIMED`, not replayed here. It supplies no `(M1)-(M4)` all-`f` weak-coupling/level-uniform bound and is not an input to the conditional Gram or gap chain; no constants transfer. Yi Yu Zenodo 25530047 (unlicensed, cite only) is the model for exact rational certificate + independent checker packaging; we copy no files and use our own pure-stdlib `Fraction` certificate layer (`P_bounds`, `exp_bounds`, `logP_bounds`, `Lp_bounds` in `checks.py`).

---

## 1. Setting and exact algebraic derivation (`PROVED`)

Use the quoted Gram criterion (`SDPI_GRAM_CLOSE` Prop. 3): if `α≤C_A^0−m` (`m>0`), `β₀≤1+K₀/n`, `κ≤K₁/n`, then for `n≥N_min:=max(4,K₀+2K₁)` (proof: `κ≤K₁/n≤1/2`, `β≤β₀/(1−κ)≤1+(K₀+2K₁)/n≤2`, `δ²≤4C_A^0K₁/n`) the choice `C_B=1+K/n` with
\[
K(m)=K_0+2K_1+\frac{4C_A^0K_1}{m},\qquad C_A^0=u=1+a+m,
\]
satisfies `S(n',n;C_A^0,C_B)` at a dyadic step `n'=2n`. Along `n_j=2^j n₀` with `ε_j=K/n_{j−1}`, `Γ_k=∏_{j=1}^k(1+K/(2^{j−1}n₀))`. Cor. 102 gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/u)/Γ_k`; repaired A′/B2 gives `m_*^{imp}=ϖ/(16e²ℓ)`.

Write `u₀=1+a`, `m=u₀y`, `β=8K₁/n₀`. Then `u=u₀(1+y)` and
\[
K=K_0+2K_1+4K_1(1+1/y).
\]
For `u≥2` (`y≥y_b:=(1−a)/(1+a)` when `a<1`; always if `a≥1`), `logϖ_exp=−log[u₀(1+y)]−2K/n₀` has derivative
\[
\frac{d}{dy}\log\varpi_{\exp}=-\frac1{1+y}+\frac{8K_1}{n_0y^2}
=-\frac1{1+y}+\frac{\beta}{y^2},
\]
zero iff `y²=β(1+y)`, unique positive root `y*=(β+√(β²+4β))/2`. At `y=y_b`, positivity iff `K₁≥K₁*`. For `y<y_b` (`a<1`), prefactor is `½` and `K` decreases in `y`, so the optimum is `y=y_b`. This proves all formulas in §0 item 2. The same derivation gives the exact-product derivatives because `dK/dy=−4K₁/y²`; `L'(x)=Σ_j1/(2^j+x)∈(0,2)` replaces `2`, proving `y*_exact<y*_exp` for `K₁>0` and continuity at the boundary except that the boundary threshold shifts upward (`K₁*_exact>K₁*` exp; certified bracket `(0.196,0.197)` at `K₀=0,n₀=2,a=0`).

Checks in `checks.py §A` verify threshold algebra in exact `Fraction`s, closed forms against independent golden-section search (max relative discrepancy `1.73×10⁻¹⁵`), rational sqrt bracket for `ϖ_max` at `K₁=1`, and both errata witnesses. `§B` verifies rational `P` brackets (`P(1/2)=2.384231029029…`, width `<10⁻⁹` rel at J=40), `P(x)<e^{2x}`, `P(x)≤(1+x)e^x`, derivative sign certificates at `y=2.04/2.05`, and the rational `ϖ` certificate.

### 1.1 Numerical exact-product table (`K₀=0,n₀=2,a=0`; bisection + rational certificates)

| `K₁` | `y*_exact` | `u*=1+y*` | `K*` | `P(K*/n₀)` | `ϖ_exact` | `ϖ_exp` (closed form) | ratio |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.100 | 1.00000 | 2.00000 | 1.00000 | 2.38423 | 2.09711e-1 | 1.83940e-1 | 1.14 |
| 0.125 | 1.00000 | 2.00000 | 1.25000 | 2.87191 | 1.74100e-1 | 1.43252e-1 | 1.22 |
| 0.19659 (thr) | 1.00000 | 2.00000 | 1.96591 | 4.66650 | 1.07147e-1 | 7.30644e-2 | 1.47 |
| 0.250 | 1.12358 | 2.12358 | 2.39001 | 6.05605 | 7.77575e-2 | 4.59382e-2 | 1.69 |
| 0.500 | 1.54122 | 2.54122 | 4.29768 | 16.4780 | 2.38811e-2 | 6.41569e-3 | 3.72 |
| 1.000 | 2.04041 | 3.04041 | 7.96039 | 70.5649 | 4.66100e-3 | 1.85738e-4 | 25.09 |
| 2.000 | 2.60159 | 3.60159 | 15.0751 | 520.131 | 5.33818e-4 | 2.52612e-7 | 2113 |
| 4.000 | 3.20411 | 4.20411 | 28.9936 | 7024.89 | 3.38599e-5 | 8.18304e-13 | 4.14e7 |

(The `y*`/`ϖ_exact` column is `NUMERICAL` root-finding with single-crossing scan; the value at `K₁=1` and threshold bracket have exact rational certificates.)

---

## 2. Tower summability (`PROVED`)

Let `ε_j=C_{B,j}−1≥0`. `logΓ_k=Σ_{j=1}^klog(1+ε_j)`.
- **Upper:** `log(1+ε)≤ε` ⇒ `Γ_k≤exp(S_k)`.
- **Lower/equivalence:** if `ε_j≤1/2` for `j≥j₀`, then `log(1+ε_j)≥(2/3)ε_j`; more precisely `log(1+ε_j)=ε_j(1−ε_j/2+…)`, so if `ε_j→0`, `logΓ_k/S_k→1`. If `ε_j\nrightarrow0`, infinitely many factors `≥1+δ` make `Γ_k→∞`. Therefore **`sup_kΓ_k<∞` iff `Σ_jε_j<∞`** (under the natural `ε_j→0` decay or divergence alternatives).
- **Polynomial tower** `n_j=n₀(j+1)^q`, `ε_j≤K n₀^{-p}j^{-pq}`: `pq>1` ⇒ `Γ_k≤exp(Kn₀^{-p}ζ(pq))`; `pq=1` ⇒ `logΓ_k=(K/n₀^p)H_k+O((K/n₀^p)^2)`, so `Γ_k=Θ(k^{K/n₀^p})` (unbounded); `pq<1` ⇒ `logΓ_k=(1+o(1))K n₀^{-p}k^{1−pq}/(1−pq)` (unbounded super-polynomially). Sharp threshold is `pq=1`, i.e. `p_*=1/q`.
- **Critical log refinement** (`pq=1`): `ε_j≤K/[n₀^p j(\log(j+1))^r]` gives convergence iff `r>1` (integral test; `r=1` diverges like `log log k`).
- **Dyadic** (`q=∞`): every `p>0` is summable with bound `exp(K n₀^{-p}/(1−2^{-p}))`; at `p=1` the exact product is `P(K/n₀)≤exp(2K/n₀)` and `P(K/n₀)≤(1+K/n₀)e^{K/n₀}`.

Checks `checks.py §C` verify partial sums/products and the critical-log convergence/divergence rates exactly/numerically.

---

## 3. Cor. 102 consumer propagation and margins vs targets (`PROVED-CONDITIONAL`)

Under `(H1)` at `n₀` (Cor. 166 gives `ϖ₀=1/2`, `k≥12`, `0≤β_k≤k+2`, legal `L₀`), `(M1)-(M4)` level-uniform, and the optimized Gram choice at every level (with `n_{j−1}≥N_min`; else absorb early levels in `Γ_pre` and keep `(H1)` at `n₀`):
\[
BP(n_k,\varpi_{\rm opt}),\qquad
\varpi_{\rm opt}=\frac{\min(1/2,1/u^*)}{\Gamma},\quad
\Gamma\le P(K^*/n_0)\le e^{2K^*/n_0},
\]
\[
m_*^{imp}\ge\frac{\varpi_{\rm opt}}{16e^2\ell}
=\frac{\varpi_{\rm opt}}{16e^2n_0a_0},\qquad
m_*\ge\frac{16\varpi_{\rm opt}}{625e^2\ell}.
\]
`PROVED-CONDITIONAL` also on the separate diagonal-limit/nontriviality/AC-regularity inputs of Theorem A′/B2.

**Gap-target comparison (exact arithmetic, `checks.py §D`).**
- `log(3425/3416)=0.002631195787865…` (Smith direct-chain constant; rational atanh-series bracket used in checks).
- Ideal closure (`Γ=1,C_A=1,ϖ=1/2`): original A gives `m_*ℓ≤8/(625e²)=0.00173229` - **1.519× below** Smith (`0.00263120`); A′ gives `m_*^{imp}ℓ≤1/(32e²)=0.00422923` - **1.607× above** Smith.
- Matching Smith requires `ϖ≥16e²·0.00263120=0.31107285` via A′ (feasible in principle since `<1/2`), or `0.759455` via original A (`>1/2`, impossible because `min(1/2,1/u)≤1/2`).
- Required Gram budget (`K₀=0,n₀=2,a=0`): `K₁,max=0.047458` (exp bound), `0.051297` (exact product; certified rational bracket `0.051<K₁,max<0.052`). Target table:

| `ϖ_t` | 0.40 | 0.311073 | 0.25 | 0.10 | 0.05 | 0.02 |
|---|---:|---:|---:|---:|---:|---:|
| `K₁,max` exp | 0.02231 | 0.04746 | 0.06932 | 0.16223 | 0.24004 | 0.35177 |
| `K₁,max` exact | 0.02315 | 0.05130 | 0.07759 | 0.20759 | 0.33349 | 0.54519 |

- Benchmark `K₁=1,K₀=0,n₀=2,a=0`: `m_*^{imp}ℓ=3.942×10⁻⁵` (exact product) vs `1.571×10⁻⁶` (crude exp, report), still `66.7×` below Smith and `1.94×10⁵` below the FT-W `M=1` single-mode gap requirement `7.6275` (different objects; do not conflate).

---

## 4. External scope and credits

- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0; credit Bharat G. Srivats; metadata via report §7/§8/§13): Lean 4 machine-checked Wilson area law & exponential clustering at strong coupling, `SU(N), d≥2, 4n|β_W|<1`, 664 theorems, zero sorry, axiom gate; `YMStatement/YMReview` explicitly not Clay. `CLAIMED` by report; not replayed here. **No transfer:** strong-coupling area-law constants do not bound `(M1)` β₀, `(M2)` κ, `(M3)` α, or tower summability; this report's conditional theorems make no weak-coupling Wilson claim and use no external code/data.
- **Yi Yu Zenodo 25530047** (no license; cite only): certified SU(3) plaquette bounds at β=6 with exact rational certificates and two checkers, no continuum/gap; cited as workflow model only; no files copied.
- **Shoal** issues #8/#11, an external public claim package `yang-mills-group/YM@319ecd5` (Apache-2.0), Alpoge-Sussman (cite only), Goldstein-Guevara, etc.: no result here depends on them; credit per report README and report. Our exact rational certificates are self-contained in `checks.py`.

---

## 5. Files, reproducibility, and OPEN items

- `the working archive` - pure Python 3 stdlib, deterministic; `python3 checks.py` exit 0, **73 checks, 0 failures**.
- `the working archive` - captured output.
- `the working archive` - this report.
- `explore*.py` are scratch numerical explorations, not needed for reproduction.

**OPEN / blockers.**
1. `(M1) β₀≤1+K₀/n`, `(M2) κ≤K₁/n`, `(M3) α≤1+a` uniformly over all levels `j,k`, β_k, torus `L_k`, and intermediate non-Wilson laws `(M4)` are unproved for actual Wilson (`OPEN`). No actual Wilson mass-gap theorem follows.
2. Required budgets (`K₁≲0.05` at `n₀=2,a=0,K₀=0`) are far below illustrative `K₁=1`; whether actual Wilson constants can meet them (possibly via larger `n₀`, where allowed `K₁` scales with `n₀`) is `OPEN`; no model for `K₀(n₀),K₁(n₀)` exists.
3. Exact-product optimizer values are numerical with rational local certificates; a closed-form global optimizer for `P(x)` is not claimed (`OPEN`, though global single-crossing is numerically checked).
4. Separate diagonal-limit/existence/nontriviality/AC-regularity inputs for continuum gap remain `OPEN` and are not supplied here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
