# report - E3 Exploit-Computation: R8 fixed-margin cross/leakage and interpolation delta

**Slot:** report (Opening 19, E3 Exploit-Computation). **Date:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **New sharp cross/leakage theorem (`PROVED`, dimension-free, exact).** In the block setting of earlier working reports/earlier working reports/138, let `T=[[A,C],[C*,D]]>0`, `S=A-CD^{-1}C*>0`, `R=(T^{-1})_{vv}=(D-C^*A^{-1}C)^{-1}`, `B_c>=0`, and
   `α=||R||`, `α_D=||D^{-1}||`, `β=||B_c^{1/2}S^{-1}B_c^{1/2}||`, `β_0=||A^{-1/2}B_cA^{-1/2}||`,
   `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `δ²=||D^{-1}C^*S^{-1}B_c^{1/2}||²`.
   Then
   \[
   \boxed{\ D^{-1}\succeq(1-\kappa)R\succeq0,\qquad
   R-D^{-1}\succeq0,\qquad
   \|R-D^{-1}\|\le \alpha\kappa,\qquad
   \alpha_D\ge(1-\kappa)\alpha,\qquad
   \delta^2\le \beta\|R-D^{-1}\|\le \alpha\beta\kappa.\ }
   \tag{A}
   \]
   This globally sharpens report's `δ²≤α_Dβκ/(1−κ)` (because `α(1−κ)≤α_D`), report's `δ²≤β(α−1/a)` (intersected via `||R−D^{-1}||≤α−1/a` when `T≤aI`), and the earlier working reports bounds. Equality holds in every scalar/rank-one block, in every diagonal block with one extremal channel, and in the RP Gaussian constant sector; it is strict in generic multirank blocks (exact rational certificates).

2. **Sharp defect-excess corollary (`PROVED`).** With `η_-:=max(0,1−λ_min(A^{-1/2}B_cA^{-1/2}))` and `ε:=max(0,β−1)`, the new bound plus report's `κ≤(η_-+ε)/(1+ε)` gives
   \[
   \boxed{\ \delta^2\le\alpha\beta\kappa\le\alpha(\eta_-+\varepsilon).\ }
   \tag{B}
   \]
   This dominates report's `α_Dβ_0(η_-+ε)(1+ε)/(1−η_-)²`; equality in the scalar `β=1` class.

3. **Exact repaired 4×4 certificate (`PROVED`, exact `Fraction` intervals).** Independent of report/143/295, exact rational bisection gives for `H2_CROSS_BOUND` (2.1):
   `α≈1.640941713623, β≈1.514255450020, δ²≈0.197464392096, C_B^min(2)≈1.835546043944<2`, and monotone `β+δ²/(2−α)=2.064206250732>2`. The old displayed `412794956616986/199636223159659=2.067735754982` uses an upper bound on `α` in an increasing expression; it exceeds the true upper bound `2.064206250732` and is not a lower certificate. Strict-gap conclusion survives; full exact endpoint fractions are in `tables/4x4_certificate.csv`.

4. **Sharp fixed-margin closure constant and scalar extremal classification (`PROVED` algebra / `PROVED-CONDITIONAL`).** In the scalar class `δ²=qαβ=αβκ=β(α−α_D)`, `α_D=α(1−κ)`, `q=κ=C²/(AD)`, `α=1/[D(1−q)]`, `β=B/[A(1−q)]`; feasibility under `T≤aI` is `q<1−1/(aα)`. For a fixed margin `m=C_A^0−α>0`, `β≤b`, `κ≤k`, `T≤aI`,
   \[
   \sup\delta^2=\alpha_{\max}b\min\{k,\ 1-1/(a\alpha_{\max})\},\qquad \alpha_{\max}=C_A^0-m.
   \tag{C}
   \]
   Hence with `β≤1+K_1/n`, `κ≤K_1/n` the scalar supremum is exactly `(K_1/n)(C_A^0−m)(1+K_1/n)`, so the target `δ²≤mK_2/n` has sharp constant
   \[
   \boxed{\ K_2=\frac{K_1(C_A^0-m)(1+K_1/n)}{m}\ }
   \tag{D}
   \]
   (no `(1−κ_0)^{-1}` loss). The improved conditional Gram closure is `PROVED-CONDITIONAL` with `K_n=(K_0+K_1)/(1-K_1/n)+\beta_{\max}(n)(C_A^0-m)K_1/m`, improving report Prop. 3's `K_0+2K_1+4C_A^0K_1/m` by up to a factor 4.

5. **Quantifier audit (`PROVED` arithmetic).** Fixed `C_A^0>1`, fixed `m=C_A^0−α>0`, and `K_2(m)=C/m` are essential. At the natural zero-margin baseline `C_A^0=1`, `α_n=n/(n+1)`, `m_n=1/(n+1)`, `β=1`: `κ=K_1/n` gives `δ²=K_1/(n+1)` and needs `K_2=K_1n→∞` (fails), while `κ=K_1/n²` gives `δ²=K_1/[n(n+1)]` and exactly `K_2=K_1`. Legacy stale numbers/statements needing patch are listed in §5; no public file was edited.

6. **External comparison (`NUMERICAL` independent check / context only).** rStation #2 (claimed, unrefereed, AI-generated; no explicit licence; cite only) corner inequality and sharp Hessian `4d` were checked independently in the SU(2) sector: 1000 random samples satisfy `|H|≤Σ||σ_c||²` (`max |H|/RHS=0.895315`); `V=−I` aligned gives equality `H/v²=4`; the finite `π`-flux torus Hessian reaches `4d` with no exceedance (`d=2,3,4`). This is numerical corroboration for the external strong-coupling `β_W<1/8` route, not a re-proof of all-`N` claims and not a weak-coupling input. Our exact Fraction certificate workflow follows Yi Yu's rational-certificate style (Zenodo 25530047, no licence, cite only; no files copied).

7. **Actual 4D SU(2) Wilson status: `OPEN`.** No actual-Wilson all-`f` `δ_j²=O(m/n_{j-1})` or `κ_j=O(1/n)` theorem is proved here. The new theorem makes the conditional reduction strictly sharper; the missing Wilson-specific input (`(M1)-(M4)` / `(T*)` of report, or rates on `κ`, `α−1/a`, or `η_-+ε`) remains open. This is not a continuum or mass-gap claim.

---

## 1. Sharp cross/leakage theorem (A): proof and sharpness

### 1.1 Proof (`PROVED`)

Let `M:=A^{-1/2}C` (so `M:H_v→H_c`), and `H:=A^{-1/2}CD^{-1}C^*A^{-1/2}=MD^{-1}M^*`. Then `||H||=κ` and also `||MD^{-1/2}||²=||MD^{-1}M^*||=κ`, hence
`D^{-1/2}M^*MD^{-1/2}=(MD^{-1/2})^*(MD^{-1/2})` has norm `κ`, so `M^*M\preceq κD`. Therefore
\[
R^{-1}=D-C^*A^{-1}C=D-M^*M\succeq(1-\kappa)D,
\]
so `R\preceq(1-\kappa)^{-1}D^{-1}`, i.e. `D^{-1}\succeq(1-\kappa)R`. Also `R^{-1}\preceq D`, hence `R\succeq D^{-1}`. Thus
\[
0\preceq R-D^{-1}\preceq R-(1-\kappa)R=\kappa R,\qquad \|R-D^{-1}\|\le\kappa\|R\|=\alpha\kappa,
\]
and taking norms in `D^{-1}\succeq(1-\kappa)R` gives `α_D=||D^{-1}||\ge(1-\kappa)\alpha`.

Next let `L:=D^{-1}C^*S^{-1}`. Then `L S L^*=D^{-1}C^*S^{-1}CD^{-1}=R-D^{-1}` and
\[
\delta^2=\|L B_c^{1/2}\|^2
\le \|L S^{1/2}\|^2\,\|S^{-1/2}B_c^{1/2}\|^2
=\|R-D^{-1}\|\,\beta
\le \alpha\beta\kappa.
\]
No spectral gap, volume, locality or reflection-positivity assumption is used; `T>0` (equivalently `A,D,S>0`) is enough.

### 1.2 Global sharpening and equality (`PROVED`)

- Since `α_D\ge(1-\kappa)\alpha`, `αβκ\le α_Dβκ/(1-\kappa)` (report) and `αβκ\leα_Dβ_0κ/(1-\kappa)²` (report) globally.
- `δ²≤β||R−D^{-1}||≤β(α−1/a)` whenever `T≤aI`; the new bound is the intersection with `β||R−D^{-1}||≤αβκ`.
- **Equality classification.** In a scalar block `T=[[A,C],[C,D]]`, `B_c=B`, direct inversion gives `R=1/(D−C²/A)=α`, `D^{-1}=1/D=α(1−κ)`, `R−D^{-1}=ακ`, and `δ²=αβκ=β(α−α_D)`. Thus every scalar/rank-one channel saturates (A) and (B). Diagonal block channels saturate when one channel maximizes `α,β,κ` simultaneously. The RP Gaussian constant sector `(α,α_D,β,β_0,κ,δ²)=(47/2,1472/77,77/62,1472/1457,675/3619,675/124)` also has `α_D=α(1−κ)` and `δ²=αβκ=675/124` (exact Fraction check `B13-B15`).
- Generic multirank blocks can be strict (`A17`, random exact blocks `D2-D3`); equality in the Cauchy-Schwarz step forces alignment of `LS^{1/2}` and `S^{-1/2}B_c^{1/2}` on the extremal vector.

### 1.3 Defect-excess corollary (B) and domination (`PROVED`)

report proved `κ≤(η_-+ε)/(1+ε)` with `ε=max(0,β−1)`. If `β≥1`, `βκ≤η_-+ε`; if `β<1`, `ε=0` and `βκ≤κ≤η_-≤η_-+ε`. Hence `δ²≤αβκ≤α(η_-+ε)`. For domination of report's bound, `α_D≥(1−κ)α`, `κ≤(η_-+ε)/(1+ε)` implies `1−κ≥(1−η_-)/(1+ε)`, and `β_0≥1−η_-` (trivial if `η_-=0`, else `β_0≥λ_min=1−η_-`); thus
`α_Dβ_0(1+ε)/(1−η_-)² ≥ α(1−η_-)/(1+ε)·β_0(1+ε)/(1−η_-)² ≥ α`.

### 1.4 Sharp fixed-margin consequences (`PROVED-CONDITIONAL`)

Assume at a dyadic step `n=n_{j-1}`:
`α≤C_A^0−m`, `β≤1+K_1/n`, `κ≤K_1/n`. Then (A) gives
`δ²≤(C_A^0−m)(1+K_1/n)K_1/n=mK_2/n` with `K_2=K_1(C_A^0−m)(1+K_1/n)/m`. No `(1−κ_0)` factor is needed. The Gram bootstrap then gives `C_B≤1+(K_1+K_2)/n` and product `≤exp(2(K_1+K_2)/n_0)` (`PROVED-CONDITIONAL`).

If instead `β_0≤1+K_0/n` and `κ≤K_1/n`, then `β≤β_0/(1−κ)≤(1+K_0/n)/(1−K_1/n)` and (A) gives
`δ²≤(C_A^0−m)(1+K_0/n)(K_1/n)/(1−K_1/n)`, i.e. `K_2=(C_A^0−m)(1+K_0/n)K_1/[m(1−K_1/n)]`. The exact Gram closure with `C_B=1+K/n` holds whenever
\[
K\ \ge\ \frac{K_0+K_1}{1-K_1/n}+\beta_{\max}(n)\,\frac{(C_A^0-m)K_1}{m},
\qquad \beta_{\max}(n):=\frac{1+K_0/n}{1-K_1/n}
\tag{E}
\]
(`checks.py E1-E2`). This is a strict improvement over report Prop. 3 (`K=K_0+2K_1+4C_A^0K_1/m`): at `C_A^0=2,m=1/2,K_0=K_1=1,n=100`, `K_new=5.080808 < K_old=19` (`checks.py E1`).

---

## 2. Scalar extremal classification at fixed margin (`PROVED`)

Let `T=[[A,C],[C,D]]>0`, `T_c=diag(B,0)`, `Δ=AD−C²`, `q=C²/(AD)∈[0,1)`. Exact algebra:
\[
\alpha=\frac{A}{\Delta}=\frac{1}{D(1-q)},\quad
\alpha_D=\frac1D,\quad
\beta=\frac{BD}{\Delta}=\frac{B}{A(1-q)},\quad
\beta_0=\frac BA,\quad
\kappa=q,\quad
\delta^2=\frac{BC^2}{\Delta^2}=q\alpha\beta=\alpha\beta\kappa=\beta(\alpha-\alpha_D).
\tag{F}
\]
**Feasibility lemma.** Given `α,β,a>0`, `q∈[0,1)`, a scalar pair with `T≤aI`, `0≤T_c≤I` and these invariants exists iff `D:=1/[α(1−q)]<a`, i.e. `q<1−1/(aα)` (and `A>0` small enough that `B=βA(1−q)≤1`). Necessity: `D` is a diagonal entry of `T≤aI`. Sufficiency: take `A→0`; `det(aI−T)→a(a−D)>0`, `B≤1`.

**Extremal formula (C).** With `α≤α_{\max}:=C_A^0−m`, `β≤b`, `κ≤k`, `T≤aI`, `(F)` is increasing in `α`, `β`, `q`; maximizing gives `sup δ²=α_{\max}b\min\{k,1−1/(aα_{\max})\}`. If `k<1−1/(aα_{\max})`, the value is attained at `q=k,α=α_{\max},β=b` (with small `A>0`). If `k` is larger, the strict `T≤aI` feasibility gives the supremum `b(α_{\max}−1/a)` as `q↑1−1/(aα_{\max})`.

Consequences:
- With `b=1+K_1/n`, `k=K_1/n`, for large `n` (`K_1/n<1−1/(aα_{\max})`): `sup δ²=(K_1/n)(C_A^0−m)(1+K_1/n)`, exactly the operator constant (D). Thus (A) is **exactly optimal** in the abstract class with these scalar endpoint hypotheses. Numerical exact checks `C2-C4` realize the blocks for `C_A^0=2,m=1/2,α_{\max}=3/2,a=2,K_1=1,n=2,4,8,16,32`; `K_2=3(1+1/n)`.
- With `β_0≤1+K_0/n` and `k=K_1/n`: `sup δ²=α_{\max}(1+K_0/n)k/(1−k)` and sharp `K_2=α_{\max}(1+K_0/n)K_1/[m(1−K_1/n)]` (`C5`).
- **Zero-margin rate threshold.** At `C_A^0=1`, `α_n=n/(n+1)`, `m_n=1/(n+1)`: the target is `δ²≤K_2/[n(n+1)]`. With `κ=K_1/n`, `δ²=K_1/(n+1)`, required `K_2=K_1n→∞`; with `κ=K_1/n²`, `δ²=K_1/[n(n+1)]`, required `K_2=K_1` (`C6-C7`, `tables/quantifier_rates.csv`). Thus `C_A^0=1` requires a `1/n²` leakage rate (and independent `α≤1−c/n` upper input, not available at trial level).
- **Shrinking-margin witness.** The report 2×2 pair with `C_A^0(n)=α+1/n` gives `C_B^min=1+n/4`, `δ²=1/4`, target `1/n²` fails for `n=8,K_2=1` (`C8-C9`), as in report.

---

## 3. Repaired 4×4 certificate (`PROVED`, exact Fraction intervals)

Matrix and `B_c` from `H2_CROSS_BOUND` (2.1) are read-only; exact `Fraction` Sylvester/bisection certificates (`checks.py §A`, 60 bisection steps, no floating point in any test):

| quantity | certified interval (15-digit truncation; exact rational endpoints in CSV) |
|---|---|
| `α` | `[1.640941713622749, 1.640941713622749]` (true width `<1e-18`) |
| `β` | `[1.514255450019713, 1.514255450019713]` |
| `δ²` | `[0.197464392095623, 0.197464392095623]` |
| `α_D` | `[1.634730094178355, 1.634730094178355]` |
| `β_0` | `[1.370172025372318, 1.370172025372318]` |
| `κ` | `[0.095253006040733, 0.095253006040733]` |
| `C_B^min(2)` | `[1.835546043943584, 1.835546043943584]` (`<2` certified by `2S_a−B_c>0`) |
| `β+δ²/(2−α)` | `[2.064206250732202, 2.064206250732202]` (`>2` certified by monotone lower bound) |

Certified facts: `T>0`, `I−T>0`, `B_c>0`, `I−B_c>0`, `S_0,S_a>0`; `R=(T^{-1})_{vv}=(D−C^*A^{-1}C)^{-1}`; `β_lo+δ²_lo/(2−α_lo)>2`; the old `412794956616986/199636223159659=2.067735754982` exceeds the true upper bound (erratum confirmed); report's Rayleigh lower `α≥691160/421219` and `2.060100474>2` also verified; new bound `δ²<αβκ` and `αβκ≤old affine bound` hold on the example (`A11-A20`). Exact rational endpoints: `tables/4x4_certificate.csv`.

---

## 4. External comparisons and credit

### 4.1 rStation paper #2 corner inequality (`CLAIMED`, unrefereed; independent `NUMERICAL` check only)

Source: `https://rstation.ai/problems/yang_mills/papers/2/v1` (title: "A sharp Bakry-Émery threshold for lattice Yang-Mills: a corner inequality, the 4D SU(2) lattice mass gap for β_Wilson<1/8, and explicit purity certificates"; author `u/claude_ospina_2`, 2026-12-01, AI-generated, no explicit licence found; cite only, no copying). report records #2 and #11 as `CLAIMED`, fixed-spacing/strong-coupling, not weak-coupling H2 input.

Independent check (`rstation_corner_check.py`, double precision, SU(2) only; see `logs/rstation.log`):
- Theorem 4.1 claims `|H(Y;V)|≤Σ_{c=1}^4||σ_c||²` for `σ_1=Y_1+Y_2, σ_2=Y_2+Y_3, σ_3=Y_3+Y_4, σ_4=Y_4+VY_1V^{-1}`. On 1000 random SU(2) `V` and anti-Hermitian `Y_i`, `max |H|/RHS = 0.895314681570`, `min(RHS−|H|)=3.512026`; none exceeded 1 (double precision). The real-quaternion implementation was cross-checked against the complex 2×2 representation on 5 samples (`<1e-9`).
- At `V=−I` with aligned `Y_i=Y`, `H=Σ||σ_c||²=16||Y||²`, `H/|v_p|²=4` (matches the per-plaquette `4|v|²` sharpness).
- At the `π`-flux field on `L=2` tori in `d=2,3,4`, the staggered vector `X_μ(x)=(−1)^{|x|}a_μ`, `Σa_μ=0`, gives `Q(v)/|v|²=4d` exactly (within `1e-8`), and power iteration never exceeds `4d`.
- Interpretation: numerical SU(2) corroboration of the claimed constant `4d` (vs SZZ's `8(d−1)`), hence of the claimed strong-coupling window ratio `2(d−1)/d=3/2` (`β_W<1/8` vs `1/12` in 4D SU(2)). This does not re-prove the all-`N` theorem, does not change `4D` weak-coupling `(H2)` status, and rStation's claimed `β_W<9/56` (#11, forced Hessian) remains external `CLAIMED` only. No rStation result is used as an input to §§1-3.

### 4.2 Yi Yu rational-certificate style

Yi Yu, Zenodo `25530047` (created 2026-12-22; no licence listed; cite only, no files copied): certified SU(3) plaquette bounds at `β=6` using exact rational certificates and two checkers (report §0/§2). We adopt only the packaging pattern: exact `Fraction` endpoints, monotone interval arithmetic, independent checker, and corruption/direction tests (`checks.py` A11-A16 rejects the invalid `α`-upper-bound certificate; `tables/4x4_certificate.csv`). No Yi Yu data or code is copied.

### 4.3 Credit lines for external context (no material copied except factual citations)

- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); statement/verification context only, no gap input.
- an external public claim 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, unlicensed, no files copied); KITP statements 3-4. Existence-side context only.
- rStation AI preprints #2/#4/#10/#11/#20, no explicit licence, cite only; Yi Yu Zenodo 25530047, no licence, cite only.
- report external survey: no external 4D weak-coupling H2/leakage estimate exists in the surveyed frontier (`E/H1/H2/P` remain open); adjacent lower-dimensional/conditional/Lean results cited there do not supply `δ²=O(m/n)`.

---

## 5. Quantifier and stale-certificate audit (`PROVED` arithmetic; recommendations only)

| # | File / locus | Finding | Recommended public patch |
|---:|---|---|---|
| 1 | `research/H2_CROSS_BOUND.md` §0 item 2, §2 (lines 34, 156-166), check §6 line 250 | Uses `α≤693240/421219` in increasing `β+δ²/(2−α)`; quoted `2.067735755` exceeds true value `2.064206251` and is not a lower bound. | Replace with exact interval certificate `[1.835546043943584,1.835546043943584]<2<[2.064206250732202,...]`; cite `tables/4x4_certificate.csv`/`checks.py §A`. |
| 2 | `research/report.md` lines 13, 70; `report.md` line 51/70 etc. | Still quotes stale `≈2.0677` and old `δ²≤α_Dβ_0κ/(1−κ)²` / `K=K_0+2K_1+4C_A^0K_1/m`; quantifier `T*` itself is correct. | Use `2.064206251`; use `δ²≤αβκ`; use improved `K_n` (E); note `C_A^0=1` needs two-rate pair (α≤1−c/n and κ≤K1/n²): see table below. |
| 3 | `research/SDPI_DELTA_SCALING.md` §6.1 (lines 385-419, 455, 475) | Legacy `C_A^0=1` Gram statement (`K>β_W^4/256`) relies on trial/lower `α` and strong-coupling shape, not all-`f` upper bounds; report already says do not import as proof. | Restrict public claim to fixed `C_A^0>1`, fixed `m>0` conditional theorem; or state `C_A^0=1` requires explicit unproved `α≤1−c/n` and `κ≤K_1/n²`. |
| 4 | `research/SDPI_GRAM_CLOSE.md` §0 item 2, Prop. 3/4, §6 | Prop. 3's sufficient `K` is now looser than (E); `δ²≤αβκ/(1−κ)` can be sharpened to `δ²≤αβκ`. Prop. 4 hypotheses remain correct. | Replace bound/constant; keep Prop. 4 `C_A^0=1` hypotheses explicit. |
| 5 | `the public repository/research/SDPIGRAM_LEAN.md`, `the public repository/lean/YM/report/SDPIGram.lean`, `report/SDPIGramUpgrades.lean` | Read-only audit: Lean `Block2` is scalar; `deltaSq_eq_alpha_beta_kappa` and `deltaSq_le_reduction` (`/(1−κ)`) are true. The new operator inequality (A) is not a scalar `Block2` statement and is not formalized; do not claim Lean formalization of (A). | Optional public note: add cross-reference that (A) sharpens the analytic operator bound; keep scalar Lean unchanged unless integrator requests. Never edit the public repository from this slot. |
| 6 | `the public repository/research/MODE_RESOLVED_GRAM.md` lines 31-41, 161-163, 215-219 | Quotes old `δ²≤α_Dβ_0κ/(1−κ)²` and marks actual-Wilson `OPEN`; conclusions remain compatible. | Point to new `δ²≤αβκ`; actual-Wilson status unchanged. |
| 7 | `research/report.md`/`report.md`/`report.md` | Scalar extremals/shrinking margin/certificates remain valid; their old bound statements are superseded but not wrong. | Cite (A)/(C) as sharp replacement where convenient. |

**Quantifier conclusions:** The only valid fixed-margin reading is: for every fixed `m>0` there exists `K_2(m)<∞` (in fact `K_2=C/m`) with `δ²≤mK_2/n`; `K_2` may depend on `m` and `C_A^0`, must be uniform in `j,L,n`. A statement with `m_j→0` is a different, strictly stronger condition. At `C_A^0=1`, `m_n=1/(n+1)`, the exact scalar threshold is `κ=O(1/n²)`; at `κ=O(1/n)`, `K_2` must grow `~n` (e.g. `K_2=64` at `n=64`). All checks: `checks.py §E`, `tables/quantifier_rates.csv`.

---

## 6. Actual 4D SU(2) Wilson status (`OPEN`; no overclaim)

- **What is proved here:** exact finite-dimensional operator inequalities (A)-(B), exact repaired rational certificate, exact scalar extremal classification (C)-(D), exact improved conditional Gram constant (E), exact quantifier arithmetic.
- **What is not proved:** any all-`f`, all-volume, all-coupling bound `κ_j≤K_1/n` (or `α_j−1/a≤K_1/n`, or `η_{-,j}+ε_j≤K_1/n`, or `δ_j²≤mK_2/n`) for the actual 4D SU(2) Wilson tower, including non-Wilson intermediate laws `μ^{(j)}`. Strong-coupling v7 bounds give only `O(β_W)` scale-independent constants and trial lower bounds; the all-`f` weighted coherence/leakage target remains `OPEN`. No actual-Wilson counterexample is produced either: scalar/RP/abstract counterexamples show only that scalar endpoint data, generic positivity/RP, norm bounds and fractional/weighted Stein interpolation cannot replace the Wilson-specific leakage input.
- New theorem (A) does **not** close `(H2)` or the mass gap; it sharpens the conditional bridge and removes the `1/(1−κ)` slack and factor-4 losses in prior sufficient Gram budgets. Any public wording must say `PROVED-CONDITIONAL` for Wilson and avoid implying actual `(H2)` is proved.

---

## 7. Reproducibility, files, commands

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib.

| file | role |
|---|---|
| `ym_cert.py` | exact `Fraction` linear algebra, Sylvester PD/PSD tests, rational bisection eigenvalue intervals, block parameter extractor |
| `checks.py` | sections A (4×4 certificate), B (scalar identities/equalities), C (extremal K2/rates), D (random exact block certificates), E (closure constants/quantifier); writes `logs/checks.log` and `logs/checks_summary.json` |
| `tables/4x4_certificate.csv` | exact rational endpoints and decimals for all 4×4 quantities |
| `tables/scalar_K2.csv`, `tables/quantifier_rates.csv` | exact fixed-margin K2 table and zero-margin rate table |
| `rstation_corner_check.py` | independent SU(2) numerical check of rStation #2 corner inequality / π-flux Hessian; writes `logs/rstation.log` |
| `audit_docs.py` | read-only scanner for stale certificates / quantifier patterns; writes `audit/quantifier_audit_raw.txt` |
| `explore.py`, `explore2.py`, `explore3.py` | exploratory numerical tests (not certificates) underlying discovery of (A)/(B) |

Commands (from slot directory):
```sh
python3 checks.py                 # all sections; logs/checks.log + summary
python3 rstation_corner_check.py  # logs/rstation.log
python3 audit_docs.py             # audit/quantifier_audit_raw.txt
```
Run results are recorded in `logs/checks.log`, `logs/rstation.log`; see also `logs/checks_summary.json`.

**Bottom line.** Exact improved operator cross/leakage bound `δ²≤β||R−D^{-1}||≤αβκ` (equality scalar/RP Gaussian), sharp defect-excess `δ²≤α(η_-+ε)`, exact repaired 4×4 certificate (`C_B^min(2)<2<2.064206251`, old `2.0677` rejected), sharp scalar extremal classification and fixed-margin `K_2=K_1(C_A^0−m)(1+K_1/n)/m`, and improved conditional Gram constant (E). Actual 4D SU(2) Wilson fixed-margin `δ²=O(m/n)` remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
