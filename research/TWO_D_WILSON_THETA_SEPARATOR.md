# Exact theta-function law and subsequence separator for the 2D SU(2) Wilson lattice-gauge torus defect

## Summary card

- **Deliverable:** Exact character-expansion solution of 2D SU(2) Wilson lattice gauge on a periodic `n×n` torus, its weak-coupling double-scaling torus-defect limit, exact rational-interval certificates for the threshold, and a sharp subsequence separator/no-go showing the limit is not a single continuum function.
- **Exact claims / labels:**
  1. **Character coefficients (`PROVED`, exact finite identity).** For `f_β(g)=exp(β(½Tr g−1))` and SU(2) characters `χ_k` (`k∈Z_{≥0}`, dimension `k+1`), `f_β=Σ_{k≥0}a_k(β)χ_k` with `a_k(β)=e^{−β}(I_k(β)−I_{k+2}(β))=e^{−β}(2(k+1)/β)I_{k+1}(β)>0`.
  2. **Exact finite-torus partition function (`PROVED`).** On a periodic `n×n` torus (`n≥2`), `Z_n(β)=C(β)^{n²}Σ_{k≥0}a_k(β)^{n²}` with a representation-independent per-plaquette constant `C(β)` that cancels in `D_n(β):=4logZ_n(β)−logZ_{2n}(β)=4logΣ_k a_k^{n²}−logΣ_k a_k^{4n²}`. The `Z_2` specialization reproduces the known exact `Z_2` gauge formula.
  3. **Double-scaling theta law (`PROVED`, uniform Bessel saddle estimate).** If `β→∞`, `n→∞` with `n²/β→Λ∈(0,∞)` and fractional parts `{√β}→τ∈[0,1]`, then `D_n(β)→F(Λ,τ):=4logΘ(Λ,τ)−logΘ(4Λ,τ)`, where `Θ(Λ,τ)=Σ_{r∈Z}e^{−Λ(r−τ)²}`. The limit is `τ`-dependent and is not the continuum heat-kernel function.
  4. **Monotonicity and the `τ=1/2` obstruction (`PROVED`).** `F(Λ,τ)` is strictly decreasing in `Λ`; `F(0+,τ)=+∞`; `F(∞,τ)=0` for `τ≠1/2`, while `F(∞,1/2)=3log2`. Hence for `τ≠1/2` there is a unique `Λ_D(τ)` with `F=2/137`; for `τ=1/2`, `F(Λ,1/2)>3log2≈2.07944>2/137` for every `Λ>0`.
  5. **Certified thresholds and separator (`PROVED`, exact rational-interval arithmetic).** `Λ_D(0)∈(6.304449,6.304450)` (float bisection `6.304449919013559...`); `F(7,0)<2/137` while `F(7,1/2)>3log2>2/137`. Thus along `β=m²` (so `{√β}=0`) and `β=(m+½)²` (so `{√β}=1/2`) with `n²/β→7`, the 2D SU(2) Wilson E-analogue converges to opposite verdicts: pass for `τ=0`, fail for `τ=1/2`. Floating-point finite-lattice witnesses: `(β,n)=(49,18)`, `D≈0.0103855<2/137`; `(56.25,19)`, `D≈2.012889>2/137`.
  6. **Explicit no-go (`PROVED` in the 2D testbed class).** No unique 2D SU(2) Wilson-lattice double-scaling E-analogue exists at fixed `Λ`: the limit depends on `{√β}`, and the heat-kernel threshold `x_D=5.6113894823...` is not a Wilson-lattice theorem. This is a 2D SU(2) lattice Wilson-gauge testbed law and separator only; actual 4D SU(2) Wilson `(O4c)`, `c₂∞=B_L`, history independence, `B_eff=B_L`, `E-GATE`, mass gap, and Clay remain `OPEN`. No 2D result proves or refutes 4D Wilson.
- **Scope:** 2D lattice SU(2) Wilson gauge theory on a periodic torus, exact finite-lattice character expansion, weak-coupling double-scaling limit `β→∞, n→∞, n²/β→Λ`, exact rational-interval theta certificates; finite-`β` Bessel values are labelled `NUMERICAL` illustrations; theta thresholds are exact certificates; the double-scaling theorem is analytic.
- **Constants:** `2/137=0.0145985401459854...`; `Λ_D(0)∈(6.304449,6.304450)` (float `6.304449919013559...`); `F(7,0)≈0.00728841<2/137`; `F(7,1/2)≈2.07944487>3log2=2.07944154...>2/137`; `F(6.3044,0)>2/137>F(6.3045,0)`; `D_{18}(49)≈0.01038554`; `D_{19}(56.25)≈2.012889`; inherited heat-kernel threshold `x_D=5.6113894823...` (different model/function).
- **Checks:** pure Python 3 stdlib `checks.py` → `checks.log`, deterministic, `SUMMARY PASS=25 FAIL=0 TOTAL=25` (exact `Fraction` theta certificates, negative/corruption controls, labelled numeric Bessel illustrations, `Z_2` specialization).
- **One-line public summary:** The 2D SU(2) Wilson lattice-gauge torus defect has an exact character-expansion formula whose weak-coupling double-scaling limit is a shifted theta-function law depending on `{√β}`, producing a certified threshold and a sharp subsequence separator distinct from the continuum heat-kernel prediction.

---

## 1. Wilson character expansion and exact torus partition function

Let `G=SU(2)`, `θ∈[0,π]`, Haar measure `dμ=(2/π)sin²θ dθ`. Characters are `χ_k(θ)=sin((k+1)θ)/sinθ` for `k∈Z_{≥0}` (spin `j=k/2`), orthonormal: `∫χ_kχ_l dμ=δ_{kl}`, with `d_k=k+1` and `χ_1=2cosθ`. The Wilson plaquette weight is `f_β(g)=exp(β(½Tr g−1))=exp(β(cosθ−1))`.

**Lemma 1 (`PROVED`).** `f_β=Σ_{k≥0}a_k(β)χ_k` with
`a_k(β)=e^{−β}(I_k(β)−I_{k+2}(β))=e^{−β}(2(k+1)/β)I_{k+1}(β)>0`.

*Proof.* Expand `e^{βcosθ}=I_0(β)+2Σ_{m≥1}I_m(β)cos mθ`. Since `cosθ=½χ_1` and `cos mθ=½(χ_m−χ_{m−2})` for `m≥2`, collecting the coefficient of `χ_k` gives `a_k=e^{−β}(I_k−I_{k+2})`. The Bessel recurrence `I_k−I_{k+2}=2(k+1)β^{−1}I_{k+1}` gives the second form; positivity follows from the positive series for `I_m`. ∎

Normalization: `Σ_{s≥1}s a_{s−1}(β)=1` (from `f_β(1)=1`).

**Lemma 2 (`PROVED`).** On the periodic `n×n` torus (`n≥2`),
`Z_n(β)=C(β)^{n²}Σ_{k≥0}a_k(β)^{n²}`, hence `D_n(β)=4logΣ_k a_k^{n²}−logΣ_k a_k^{4n²}`.

*Proof.* Expand the product of plaquette weights in characters. Link integration by Schur orthogonality forces adjacent plaquettes to carry equal irreducible labels; connectedness of the dual adjacency graph makes all `n²` labels equal to a single `k`. The uniform-label contraction on the genus-one surface contributes the closed-surface factor `d_k^{2−2g}=d_k^0=1` (or `d_k^{2−2g−F}` times the `F` plaquette weights), leaving `a_k^{n²}`; the measure/gauge normalization is a per-plaquette constant `C(β)^{n²}`. For `G=Z_2`, `a_0=e^{−β}coshβ`, `a_1=e^{−β}sinhβ`, and the formula matches the exact `Z_2` gauge partition function up to the cancelling per-plaquette factor; `D_n` agrees with the published `Z_2` formula (`checks.py` C6). ∎

## 2. Saddle asymptotic and double-scaling theorem

Write `s=k+1`; using `I_s(β)=π^{−1}∫_0^π e^{βcosθ}cos(sθ)dθ`,
`a_{s−1}(β)=[2s/(πβ)]∫_0^π e^{−β(1−cosθ)}cos(sθ)dθ`.

**Lemma 3 (uniform Bessel saddle; `PROVED`, Laplace method).** For `β≥4` and `|s−√β|≤β^{1/4}`,
`a_{s−1}(β)=√(2/π)sβ^{−3/2}e^{−s²/(2β)}(1+O(β^{−1/2}(1+(s−√β)²/β)))`, and contributions with `|s−√β|>β^{1/4}` are Gaussian-dominated and negligible after raising to `n²`.

*Proof sketch.* Set `θ=t/√β`, `u=s/√β`. Then `−β(1−cos(t/√β))=−t²/2+O(t⁴/β)`, `cos(sθ)=cos(ut)`, `dθ=dt/√β`; extending the upper limit to `∞` costs a super-exponentially small error, and `∫_0∞e^{−t²/2}cos(ut)dt=√(π/2)e^{−u²/2}`. Substitution gives the display. Away from the saddle, standard saddle/tail bounds for `I_s(β)` (in particular `I_s=(β/2s)^s/Γ(s+1)(1+…)` for `s>β`) give exponential/Gaussian domination. ∎

**Theorem 4 (double-scaling theta law; `PROVED`).** Let `β_l→∞`, `n_l→∞` with `Λ_l:=n_l²/β_l→Λ∈(0,∞)` and `{√β_l}→τ∈[0,1]`. Then
`D_{n_l}(β_l)→F(Λ,τ):=4logΘ(Λ,τ)−logΘ(4Λ,τ)`, `Θ(Λ,τ)=Σ_{r∈Z}e^{−Λ(r−τ)²}`.

*Proof.* Put `s=k+1=√β_l+r`, so `r−τ_l=s−√β_l`. Lemma 3 yields, with Gaussian tails in `r`,
`a_{s−1}(β_l)^{n_l²}=exp(n_l²[logC_0−logβ_l−½])e^{−Λ_l(r−τ_l)²}(1+o(1))`, `C_0=√(2/π)`,
since `log s−s²/(2β_l)=½logβ_l−½−(r−τ_l)²/β_l+O(β_l^{−1/2})`. Summing gives `Z_{n_l}=e^{n_l²A_l}(Θ(Λ_l,τ_l)+o(1))`, `A_l=logC_0−logβ_l−½`. For `Z_{2n_l}` replace `n_l` by `2n_l` (same `Λ_l→Λ` in the Gaussian factor). The `n_l²A_l` per-plaquette bulk terms cancel between `4logZ_{n_l}` and `logZ_{2n_l}`, giving `D_{n_l}→F(Λ,τ)`. ∎

## 3. Theta law: monotonicity, limits, and the `τ=1/2` obstruction

**Proposition 5 (`PROVED`).**
1. For fixed `τ`, `F(Λ,τ)` is strictly decreasing in `Λ>0`.
2. `F(0+,τ)=+∞`; `F(∞,τ)=0` for `τ≠1/2`; `F(∞,1/2)=3log2`.
3. For every `τ≠1/2` there is a unique `Λ_D(τ)>0` with `F(Λ_D(τ),τ)=2/137`; for `τ=1/2`, `F(Λ,1/2)>3log2>2/137` for all `Λ>0`.

*Proof.* (1) `g(Λ):=−∂_ΛlogΘ=⟨(r−τ)²⟩_Λ` has `g'(Λ)=−Var_Λ((r−τ)²)<0`; hence `∂_ΛF=4(g(4Λ)−g(Λ))<0`. (2) Poisson summation `Θ(Λ,τ)=√(π/Λ)Σ_{p∈Z}e^{−π²p²/Λ}e^{2πipτ}` gives `Θ∼√(π/Λ)` as `Λ→0+`, so `F≈(3/2)log(1/Λ)+log2+o(1)→+∞`. As `Λ→∞`: if `τ≠1/2` the nearest integer to `τ` is unique and `Θ∼e^{−Λd(τ)²}` (`d(τ)=dist(τ,Z)>0`), making the `Λd²` terms cancel in `F→0`; if `τ=1/2`, the two nearest integers `0,1` give `Θ∼2e^{−Λ/4}` and `Θ(4Λ)∼2e^{−Λ}`, so `F→4(log2−Λ/4)−(log2−Λ)=3log2`. (3) Follows from strict monotonicity and the endpoint limits. ∎

## 4. Certified thresholds and subsequence separator

**Theorem 6 (`PROVED`; exact rational-interval certificates).**
1. `Λ_D(0)∈(6.304449,6.304450)`.
2. `F(7,0)<2/137` and `F(7,1/2)>3log2>2/137`.
3. Fix `Λ=7`. Along `β_l=m_l²→∞` (`τ_l=0`) with `n_l²/β_l→7`, `D_{n_l}(β_l)→F(7,0)<2/137` (passes). Along `β_l=(m_l+½)²→∞` (`τ_l=1/2`) with `n_l²/β_l→7`, `D_{n_l}(β_l)→F(7,1/2)>3log2>2/137` (fails). The same limiting `Λ=7` gives opposite E-analogue verdicts.
4. Consequently the 2D SU(2) Wilson lattice-gauge double-scaling limit of `D_n` is not a single function of `Λ`; it depends on `{√β}`, and the continuum heat-kernel function `D_2(x)` with unique threshold `x_D=5.6113894823...` is not the Wilson-lattice double-scaling limit.

**Certification method.** `checks.py` encloses `e^{−x}` for rational `x` by rational Taylor bounds (`1/e^x`), then encloses `Θ(Λ,τ)` at rational `Λ,τ` by rational intervals with an explicit geometric tail bound and compares the rational interval for `Θ(Λ,τ)^4/Θ(4Λ,τ)=exp(F(Λ,τ))` with exact rational enclosures of `e^{2/137}` and `8=e^{3log2}`. It certifies `F(6.3044,0)>2/137>F(6.3045,0)` and `F(6.304449,0)>2/137>F(6.304450,0)`, verifies negative/corruption controls, and reports `SUMMARY PASS=25 FAIL=0 TOTAL=25`. Finite-`β` floating-point illustrations: `(β,n)=(49,16)`: `D=0.041730` vs `F=0.042835`; `(49,18)`: `D=0.0103855<2/137` vs `F=0.010736`; `(56.25,19)`: `D=2.012889>2/137` vs `F=2.079452>3log2`.

## 5. Scope and relation to prior testbed entries

- **Proved:** exact SU(2) Wilson character coefficients; exact finite-torus partition function; double-scaling theta law; strict monotonicity and limits of `F`; certified threshold bracket and subsequence separator; explicit non-universality/no-go against identifying the heat-kernel threshold with the Wilson lattice limit.
- **Not claimed:** any actual 4D SU(2) Wilson result; `(O4c)`, `(LOC2*)`, `c₂∞=B_L`, history independence, `B_eff=B_L`/`≤B_L`, `E-GATE`, mass gap, and Clay remain `OPEN`. This is a 2D lattice SU(2) Wilson-gauge testbed law and separator only; it neither proves nor refutes 4D Wilson statements.
- **Context:** the result complements the accepted 2D Ising low-temperature separator (`D^{(2)}_∞→3log2`), the 2D `Z_2` flat gauge point, and the single-plaquette exact values, adding an exact 2D SU(2) **Wilson-action** torus law and a sharp arithmetic-subsequence separator. It records a scope distinction, not an erratum: the existing 2D SU(2) **heat-kernel** thresholds apply to the continuum heat-kernel model, not to the Wilson lattice double-scaling limit derived here.
- **Credits (read-only).** Predecessor 2D SU(2) decimation/character-coefficient reports (`c_n(x)=(n+1)I_{n+1}(2x)/x`), the closed-surface uniform-label contraction factor `d^{2−2g−F}`, the campaign's `D^{(2)}`/`2/137` scope notes, and the public FVC notes on the 2D SU(2) heat-kernel formula and thresholds; classical Bessel/theta identities. No external unlicensed files copied; no network.

## 6. Reproducibility

Run `python3 checks.py` (pure Python 3 stdlib; deterministic; no file or network reads). It prints the 25 PASS / 0 FAIL table and writes `checks.log`. Exact threshold certificates use `fractions.Fraction` throughout; finite-`β` Bessel values are explicitly labelled `NUMERICAL`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
