# Sharp resampling-Poincaré constant for bounded-density two-bit product tilts

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 (`PROVED`, exact finite two-bit/two-factor binary class).** Let `ν=ν₁⊗ν₂` be any product probability on `{±1}²` and let `μ≪ν` have density `ρ=dμ/dν` with `0<a≤ρ≤b<∞`. For singleton blocks let `λ₁(μ)=inf_{f nonconstant} E₁(f)/Var_μ(f)`, `E₁(f)=E_μ Var_μ(f|X₂)+E_μ Var_μ(f|X₁)`. Then
     \[
     \lambda_1(\mu)=1-|\phi(\mu)|\ \ge\ \frac{2a}{a+b}=\frac{2}{r+1},\qquad r=\frac ba.
     \]
     The constant is **exact**: equality holds on the tilted-parity family `ν` uniform, `ρ=1+εx₁x₂` (`0<ε<1`), where `a=1-ε`, `b=1+ε`, `r=(1+ε)/(1-ε)`, `λ₁=1-ε=2a/(a+b)`.
  2. **Sharpening beyond `a/b` (`PROVED`).** The previously established bounded-density bound is `λ₁(μ)≥a/b=1/r`. Theorem 1 strictly improves it for every `r>1` (e.g. at `ε=1/2`: `1/2` versus `1/3`) and proves the exact optimal constant in the two-bit class; no universal dimension-uniform constant can exceed `2/(r+1)` because the two-bit parity family is admissible in every product dimension.
  3. **Universal bracket (`PROVED`).** For the dimension-uniform optimal constant `c_univ(r)` over bounded-density tilts of finite product spaces, `1/r ≤ c_univ(r) ≤ 2/(r+1)`. The lower bound is the inherited theorem; the upper bound is Theorem 1's parity family. Whether `c_univ(r)=2/(r+1)` for all finite product spaces `N≥3` is left `OPEN` (supported by exact finite audits but not proved here).
  4. **Exact computer-assisted audit (`PROVED` finite arithmetic).** `checks.py` (pure stdlib, exact `Fraction`, **36 PASS / 0 FAIL**) certifies: tilted-parity PSD `Q-(1-ε)C⪰0` and witness equality for `ε=1/10,1/2,3/4,9/10`; strict non-improvability `Q-(1-ε+1/100)C⊭0`; the cross-ratio algebra inequality via exact substitution identity and 60-digit numeric audit; 2501 rational biased-product tables with density ratio `r∈{2,3,5}` satisfy `Q-2/(r+1)C⪰0`; the 7×7 three-bit pair-parity embedding retains `λ₁=1-ε`; and corruption/tamper tests are rejected.
  5. **Actual 4D SU(2) Wilson remains `OPEN`.** No theorem or counterexample here concerns actual Wilson `(GC*₁)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)` or `(SVG-W)`; the result is a sharp constant in the bounded-density model class only.
- **Scope.** Finite product probability spaces with two binary coordinates (Theorem 1), rational finite two-bit audit tables, and three-bit pair-parity embedding. Not actual 4D SU(2) lattice gauge measure, not reflection positivity, not Clay.
- **Constants.** `λ₁=1-|φ|`; `θ=p₁₁p₀₀/(p₁₀p₀₁)≤r²`; `|φ|≤(√θ-1)/(√θ+1)≤(r-1)/(r+1)`; `λ₁≥2a/(a+b)=2/(r+1)`; parity equality `λ₁=1-ε`; `a/b=1/r`; `c_univ(r)∈[1/r,2/(r+1)]`.
- **Files.** `CLAIM.md`, `checks.py`, `checks.log`, `REPORT.md` (this report). Reproduce: `python3 checks.py > checks.log 2>&1; echo $?` (expected exit 0, `SUMMARY PASS=36 FAIL=0`).
- **One-line public summary.** For bounded-density tilts of two-bit product measures, the exact resampling-Poincaré constant is `2a/(a+b)`, attained by tilted parity and strictly larger than the inherited `a/b`; this bounds the universal optimal bounded-density constant above and gives exact rational certificates.
- **Opening exploited -> result -> ledger change.** Previously established bounded-density barrier `λ_n≥a/b` plus the prior exact two-bit parity tilt showing `a/b` non-sharp (`λ₁=1-ε`, ratio `1+ε>1`) -> exact two-bit identity `λ₁=1-|φ|`, cross-ratio bound `|φ|≤(r-1)/(r+1)`, sharp constant `2a/(a+b)`, equality classification and exact checks -> sharpens the open optimal bounded-density constant question from an unknown gap above `a/b` to an exact two-bit constant and a proved universal upper bound `2/(r+1)`; actual-Wilson targets unchanged `OPEN`.
- **Explicit labels.** Theorem 1, its proof, sharpness/equality family, cross-ratio bound, universal bracket and exact rational/computer-assisted checks: `PROVED`. General `N≥3` equality `c_univ(r)=2/(r+1)`: `OPEN` (finite evidence only). Actual 4D SU(2) Wilson `(GC*₁)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)`: `OPEN`.

---

## 1. Setting and the exact two-bit identity

Let `X,Y∈{±1}` have a joint law `μ` on `{±1}²`, with positive cell probabilities `p₁₁,p₁₀,p₀₁,p₀₀` (indexing `X=±1,Y=±1`). Let `ν=ν₁⊗ν₂` be any product probability and suppose `ρ=dμ/dν` satisfies `0<a≤ρ≤b<∞`; write `r=b/a`.

For a nonconstant real `f(X,Y)`, singleton-block resampling is
\[
E_1(f)=\mathbb E_\mu[\operatorname{Var}_\mu(f\mid X)]+\mathbb E_\mu[\operatorname{Var}_\mu(f\mid Y)],
\qquad
\lambda_1(\mu)=\inf_{f\ \mathrm{nonconstant}}\frac{E_1(f)}{\operatorname{Var}_\mu(f)}.
\tag{1.1}
\]

**Lemma 1 (`PROVED`, exact 2-bit identity).** For every positive two-bit table `μ`,
\[
\lambda_1(\mu)=1-|\phi|,\qquad
\phi=\frac{p_{11}p_{00}-p_{10}p_{01}}
{\sqrt{(p_{11}+p_{10})(p_{01}+p_{00})(p_{11}+p_{01})(p_{10}+p_{00})}} .
\tag{1.2}
\]

*Proof.* Work on `H=L²_0(μ)` (`dim H=3`). Let `P_X f=E_μ[f\mid X]`, `P_Y f=E_μ[f\mid Y]`; both are orthogonal projections on `L²(μ)` and preserve `H` since constants have expectation equal to themselves. For `f∈H`,
\[
E_1(f)=\|f-P_Xf\|^2+\|f-P_Yf\|^2
=\langle f,(2I-P_X-P_Y)f\rangle.
\tag{1.3}
\]
Put `u=(X-\mathbb E_\mu X)/\sigma_X`, `v=(Y-\mathbb E_\mu Y)/\sigma_Y`; then `u,v∈H` are unit vectors with `⟨u,v⟩_μ=\phi`. The ranges of `P_X,P_Y` on `H` are the lines `ℝu`, `ℝv` (for binary variables every mean-zero function of `X` is a multiple of `X-\mathbb E X`). Hence `P_X=uu^T` and `P_Y=vv^T` on `H`. On `span\{u,v\}`, the rank-two operator `P_X+P_Y` has eigenvalues `1±|\phi|` (in an orthonormal basis; trace 2, determinant `1-|\phi|²`), while `P_X+P_Y` vanishes on `(span\{u,v\})^{⊥}`. Therefore the eigenvalues of `2I-P_X-P_Y` on `H` are `1-|\phi|, 1+|\phi|` on `span\{u,v\}` and `2` on the orthogonal line. The minimum of (1.3) over `H\setminus\{0\}` is `λ₁(μ)=1-|\phi|`. `∎`

## 2. Bounded density forces small `|φ|`

Let `ν` be product with cell weights `ν_{ij}` (`ν₁⊗ν₂`), so `ν₁₁ν₀₀=ν₁₀ν₀₁`. Since `p_{ij}=ν_{ij}ρ_{ij}` with `a≤ρ_{ij}≤b`, the table's cross-ratio satisfies
\[
\theta:=\frac{p_{11}p_{00}}{p_{10}p_{01}}
=\frac{\rho_{11}\rho_{00}}{\rho_{10}\rho_{01}}
\in\left[\frac{a^2}{b^2},\frac{b^2}{a^2}\right]
=\left[r^{-2},r^{2}\right].
\tag{2.1}
\]

**Lemma 2 (`PROVED`, cross-ratio correlation bound).** For any positive two-bit table with cross-ratio `θ≥1`,
\[
|\phi|\ \le\ \frac{\sqrt\theta-1}{\sqrt\theta+1}.
\tag{2.2}
\]
Equality holds exactly when `p₁₁=p₀₀` and `p₁₀=p₀₁` (balanced diagonal/off-diagonal parity shape).

*Proof.* Write `a_{11}=A`, `p_{10}=B`, `p_{01}=C`, `p_{00}=D` (these are table entries, not density bounds). The denominator `Δ₀` of `φ` satisfies `Δ₀²=(A+B)(C+D)(A+C)(B+D)`. We claim
\[
\Delta_0\ \ge\ (\sqrt{AD}+\sqrt{BC})^2.
\tag{2.3}
\]
To prove (2.3), set `A=xu`, `D=x/u`, `B=yv`, `C=y/v` with `x=√{AD}>0`, `y=√{BC}>0`, `u=√{A/D}>0`, `v=√{B/C}>0` (this substitution is exact and WLOG). Then
\[
(A+B)(C+D)=x^2+y^2+xy\left(\frac uv+\frac vu\right)\ge x^2+y^2+2xy=(x+y)^2,
\]
\[
(A+C)(B+D)=x^2+y^2+xy\left(uv+\frac1{uv}\right)\ge (x+y)^2,
\]
using AM-GM (`t+t^{-1}≥2`). Multiplying gives `Δ₀²≥(x+y)^4`, hence `Δ₀≥(x+y)²=(√{AD}+√{BC})²`, proving (2.3). Equality in both AM-GM inequalities requires `u/v=1` and `uv=1`, i.e. `u=v=1`, i.e. `A=D` and `B=C`.

Now `AD≥BC` means `√{AD}≥√{BC}`, and
\[
|\phi|=\frac{AD-BC}{\Delta_0}
=\frac{(\sqrt{AD}-\sqrt{BC})(\sqrt{AD}+\sqrt{BC})}{\Delta_0}
\le \frac{(\sqrt{AD}-\sqrt{BC})(\sqrt{AD}+\sqrt{BC})}{(\sqrt{AD}+\sqrt{BC})^2}
=\frac{\sqrt{AD}-\sqrt{BC}}{\sqrt{AD}+\sqrt{BC}}
=\frac{\sqrt\theta-1}{\sqrt\theta+1}.
\]
This is (2.2). (`θ<1` is identical after swapping `Y↦-Y`.) `∎`

**Theorem 1 (`PROVED`, optimal bounded-density constant for two-bit product tilts).** Under the hypotheses of §1 (any product reference `ν`, density ratio `r=b/a`),
\[
\lambda_1(\mu)=1-|\phi|\ \ge\ 1-\frac{r-1}{r+1}\ =\ \frac{2}{r+1}\ =\ \frac{2a}{a+b}.
\tag{2.4}
\]
Moreover the bound is attained.

*Proof.* By (2.1), `θ≤r²`, so `√θ≤r`. Lemma 2 and monotonicity of `t↦(t-1)/(t+1)` give `|φ|≤(r-1)/(r+1)`. Lemma 1 gives (2.4).

**Equality family.** Take `ν` uniform on `{±1}²` and `ρ(x₁,x₂)=1+εx₁x₂` with `0<ε<1`; then `a=1-ε`, `b=1+ε`, `r=(1+ε)/(1-ε)`, and `p_{11}=p_{00}=(1+ε)/4`, `p_{10}=p_{01}=(1-ε)/4`. Then `θ=r²`, `φ=ε=(r-1)/(r+1)`, and `λ₁=1-ε=2/(r+1)=2a/(a+b)`. The witness `f=x₁+x₂` attains the infimum: `Var_μ(f)=2(1+ε)`, `E_1(f)=2(1-ε²)`, ratio `1-ε`. `∎`

**Immediate comparisons.** For `0<ε<1`, `(1-ε)>(1-ε)/(1+ε)=a/b`; the inherited bound is strict by factor `1+ε` on the extremal parity family. At `ε=1/2`, `a/b=1/3` versus sharp `1/2`.

## 3. Dimension-uniform consequence and what remains open

For a fixed `r>1`, let `c_univ(r)=inf λ_n(μ)` over all finite product probability spaces, all product references `ν`, all `μ≪ν` with `density ratio≤r`, and all coordinate block families with equal site multiplicity. The two-bit parity family is a valid member of this class (and embeds in `N≥3` by making the extra coordinates independent; `checks.py` S4 verifies `λ=1-ε` on the 7×7 three-bit pair-parity family). Hence
\[
\boxed{\ \frac1r\ \le\ c_{\rm univ}(r)\ \le\ \frac{2}{r+1}\ },\qquad r=\frac ba.
\tag{3.1}
\]
The lower bound is the prior bounded-density theorem (and equals `a/b`); the upper bound is Theorem 1. Exact finite rational audits in `checks.py` S3 additionally verify `λ₁≥2/(r+1)` on 2501 biased-product two-bit tables (`r=2,3,5`) with exact PSD certificates. Whether `c_univ(r)=2/(r+1)` for all finite product spaces `N≥3` (singleton/cube blocks) is **OPEN**; no claim beyond the two-bit/two-factor binary class is made here.

## 4. Reproducible exact checks (`checks.py` -> `checks.log`, 36 PASS / 0 FAIL)

| Section | Exact content | Result |
|---|---|---|
| S0 | `psd_exact` rational congruence diagonalization accepts PSD and rejects indefinite matrices | 2/2 PASS |
| S1 | Tilted parity `ε∈{1/10,1/2,3/4,9/10}`: `2a/(a+b)=1-ε=2/(r+1)` exact; `Q-(1-ε)C⪰0`; witness `f=x₁+x₂` exact ratio; `Q-(1-ε+1/100)C⊭0`; `λ>a/b` | 20/20 PASS |
| S2 | Exact substitution identity for `Δ₀²` and AM-GM factors over 200 rational rows; equality `A=D,B=C`; 60-digit numeric audit on 100 rational tables | 3/3 PASS |
| S3 | 2501 rational biased-product 2-bit tables with density ratio `r∈{2,3,5}`: exact `Q-2/(r+1)C⪰0`, cross-ratio bounds, density-ratio verification | 2/2 PASS |
| S4 | `N=3` pair-parity embedding (`ε=1/2,3/4`, 7×7 exact): `Q-(1-ε)C⪰0`, witness ratio, strict `+1/100` rejection | 6/6 PASS |
| S5 | Corruption/tamper rejection: lower bound raised by `1/1000` rejected; non-optimal witness `x₁` ratio `3/4`; strict `a/b<λ` at `ε=1/2` | 3/3 PASS |

Log: `SUMMARY PASS=36 FAIL=0`, exit 0. All checks are deterministic pure Python 3 stdlib with exact `fractions.Fraction` arithmetic unless explicitly marked 60-digit `decimal.Decimal`.

## 5. Ledger status change, scope and credits

- **Opening exploited.** Prior bounded-density resampling theorem `λ_n≥a/b` (shown non-sharp by the prior exact two-bit parity calculation `λ₁=1-ε`, `a/b=(1-ε)/(1+ε)`).
- **Ledger change.** The open item "optimal bounded-density constant beyond non-sharp `a/b`" is moved from an unknown gap to: **exact sharp constant `2a/(a+b)` proved for all two-bit/two-factor binary product tilts (Theorem 1); universal optimal constant bracketed by `[a/b, 2a/(a+b)]`, with the parity equality family admissible in every dimension; exact rational certificates and 2501-table audit.** Actual-Wilson scope is unchanged (`OPEN`).
- **Credits.** Prior-wave bounded-density theorem and `a/b` proof structure; prior-wave two-bit parity testbed and non-sharpness diagnosis. No external unlicensed material used; all code original stdlib.
- **Files.** `CLAIM.md`, `checks.py`, `checks.log`, `REPORT.md`. Reproduce from this directory: `python3 checks.py > checks.log 2>&1; echo $?` (expected `0`).
- **Explicit scope flag.** Every positive result here is a finite probability/model-class theorem. It is not a 4D SU(2) Wilson theorem, not a Wilson counterexample, and not a a candidate result/Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
