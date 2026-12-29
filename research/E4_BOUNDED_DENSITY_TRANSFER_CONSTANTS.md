# Bounded-density transfer constants, sharp averaged winding-loop constants, and beta=0 benchmark for the E4 ratio question

Exact rational/interval computation notes for averaged winding loops in the E4 ratio problem. All statements below are finite combinatorial or finite-measure certificates; no actual four-dimensional SU(2) Wilson proof or counterexample is claimed, and the actual-Wilson E4 ratio question remains open.

## 1. Bounded-density transfer constant

Let ν be a product probability measure on a finite product space and μ absolutely continuous with density ρ=dμ/dν satisfying 0<a≤ρ≤b<∞. For the resampling form E_n(f)=m^{-1}∑_x E_μ Var_μ(f | F_{V_x^c}) (m anchors per site), every real f satisfies
E_n^μ(f) ≥ a E_n^ν(f) ≥ a Var_ν(f) ≥ (a/b) Var_μ(f).
The first step uses E_μ Var_μ(f|G)=inf_{g G-measurable} E_μ[(f-g)^2]; the middle step is the product ANOVA bound; the last step uses Var_μ(f) ≤ b Var_ν(f). Exact Fraction PSD certificates on nonempty character bases verify all intermediate matrix inequalities for product N=2, tilted parity N=2 (a/b=1/3,1/7), general tilt N=3 (a/b=1/23), and tilted parity N=3 (a/b=1/3). The even-parity boundary measure with a=0,b=2 has Var(x1)=1 and E_1(x1)=0, confirming that a>0 cannot be dropped.

## 2. Sharp averaged winding-loop constants

For even k≥12, β_k=k+2, L_{0,k}=2^{k/2}, b=2^k, L_k=2^{3k/2}, n_k=2^k n_0 with n_0=2:
|bar W_{0,k}|,|bar W_{1,k}| bounded loop averages satisfy
Var(bar W_{0,k}) ≤ 32·2^{-k}, Var(bar W_{1,k}) ≤ 16·2^{-k/2},
E'_{n_k}(bar W_{0,k}) ≤ 16·2^{-k}, E'_{n_k}(bar W_{1,k}) ≤ 8·2^{-k/2}.
The ratios of these upper bounds are exactly 1/2 for both loops, so they do not imply any positive lower bound on E'/Var. Exact cube-count identities give the constants, checked over all even k=12..200.

## 3. beta=0 product benchmark

For product Haar links (full support, independent finite-range Gibbs, translation invariant, coarse product BP), both loops satisfy exactly
E'_{n_k}(bar W_{j,k})/Var(bar W_{j,k}) = L_k/n_k = 2^{k/2}/n_0 → ∞.
Exact 4D counts give Var=1/L^3 (temporal), 1/L^2 (spatial), E'=1/(nL^2), 1/(nL); the SU(2) factor 1/4 cancels. Exact 2D Z_2 torus enumeration for L=2,3 and n=1,2 gives ratios 2,1,3,3/2 matching L/n.

## 4. Full-support mixture control

On a finite Z_2 surrogate (M=20,N=2,K=5), the measure μ_ε=(1-ε)μ_W+ε Haar is full support for ε>0, translation invariant, has the same uniform product coarse law, Var(loop)=1, and two-sided loop estimate
E'_Q(μ_ε)/ε → 1+K_b/2^{17} = 1+621/131072 ≈ 1.00473785,
with values 5.023574e-1, 1.004735e-1, 1.004738e-2, 1.004738e-3, 1.004738e-6 at ε=1/2,1/10,1/100,1/1000,1e-6. Its density bounds relative to Haar are a=ε, b=ε+(1-ε)·32768, so a/b→0. Thus full support alone allows vanishing ratio through density degeneracy; the measure is not a finite-range Gibbs measure and is not an SU(2) or Wilson statement. For the actual Wilson action along the UV-wing sequence, the density ratio bound is at most exp(12β_k L_k^4), with log10 upper bound 3.446e23 at k=12, so the bounded-density transfer lower bound is vacuous there.

## 5. Reproduction

A self-contained Python 3 standard-library script (`checks.py`) produces `PASS=49 FAIL=0`, exit 0, including exact PSD certificates, constant tables, exact small-torus enumeration, independent audit checks, and negative/corruption controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
