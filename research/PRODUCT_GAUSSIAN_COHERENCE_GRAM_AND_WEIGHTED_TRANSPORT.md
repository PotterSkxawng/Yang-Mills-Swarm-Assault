# Exact product-Gaussian coherence Gram, cross-A seam coupling, and sharp weighted/M2 transport

**Scope:** Certified finite/exact computation on the 4D straight-path `b=2` product-Gaussian block-average model; no actual 4D SU(2) Wilson proof is claimed. Labels: `PROVED`, `COUNTEREXAMPLE`, `OPEN`.

## Results

1. **Exact full Gram formula (`PROVED`).** For a coarse Hermite monomial `He_α(c)` on edge set `S` with multiplicities `m_e≥1`, let `w_e=2^{-m_e}`, `F=∏ m_e!`, `W_B=∏_{e∈B}w_e`. For the cube-leakage vectors `W_{A,σ}=T_{A,σ}-W_A He_α(c)` (cut set `A`, outside-half signs `σ`),
   \[
   \frac{\langle W_{A,\sigma},W_{A',\sigma'}\rangle}{F}
   = W_{A\cup A'}\prod_{e\in A\cap A'}\mathbf 1_{\sigma_e=\sigma'_e}-W_A W_{A'}.
   \]
   This is checked both algebraically and by independent exact Gaussian Wick-polynomial expansion.

2. **The `A`-seam orthogonality step used in earlier `C=1` proofs is false (`COUNTEREXAMPLE`).** For `α=(1,1)`, `⟨W_{\{e\},+},W_{\{e,f\},++}⟩=1/8≠0` (incompatible signs give `-1/8`). Hence the product-Gaussian full-space sharp constant is **`OPEN`** with
   \[
   1\le C_*:=\sup_{n',g} R_{\rm coh}(g)/n'^3\le 2.
   \]
   The lower bound `≥1` comes from single-edge Hermite monomials and exact collinear pairs (`R=n'^3`); the upper bound `≤2` comes from the independent monomial-support argument, which does not use `A`-orthogonality. The claimed sharp `C=2` is refuted: the aligned transverse pair has exact limit `2/3`.

3. **Certified exact enumeration (`PROVED` finite; 89 checks, 0 failures).**
   - Single edge `He_m`: `R/n'^3=(2^m-2)/(2^m-1)` (m=1..4: `0, 2/3, 6/7, 14/15`), tending to 1.
   - Aligned transverse pair: `R/n'^3=2(n'-2)^2/[n'(3n'+10)]`; at `n'=4,6,8`: `1/11, 4/21, 9/34`; limit `2/3` (not `2`).
   - Collinear pair: `R=n'^3` exactly; perpendicular pair at same vertex (`n'=4`): `R=1584/35`.
   - Four-edge star at one vertex: exact five-key count (`4·n'^3` single-cut keys and one all-cut key) and closed formula with `t=n'^3`, `w=2^{-m}`:
     `R=[4t^2 w(1-w)-8t w^5+w^4(1-w^4)]/[4t w(1-w)+w^4(1-w^4)]`, approaching `1` from below (at `n'=4`: `0.995197, 0.999757, 0.999983, 0.9999985` for `m=1..4`).
   - Exhaustive pairs (`n'=2,4`) and exhaustive triples (`n'=2`, 1953 edge triples) show no `R_coh>n'^3`; targeted triples, plaquette, cube-12 and multiplicities `m≤4` also stay `≤1`. No counterexample found; `C=1` remains unproved because cross-`A` terms are sign-indefinite in general.

4. **Weighted coherence / sharp `M2` transport (`PROVED` algebra).** For `T=[[A,C],[C^*,D]]`, `Λ=||A^{-1/2}CC^*A^{-1/2}||`, `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `τ=||D||`, `α_D=||D^{-1}||`:
   `Λ/τ ≤ κ ≤ α_D Λ`, equivalently with `C_W=n'^2Λ`: `C_W/(τ n'^2) ≤ κ ≤ α_D C_W/n'^2`. Both constants are sharp (diagonal-`D` blocks, exact checks). On classes with uniform `0<m_0≤λ_min(D)`, `τ≤M_0`, `(W)` and `M2` are equivalent with exact conversion `κ≤C_W/(m_0 n'^2)`, `C_W≤M_0 n'^2κ`.

5. **Seams, common modes, Wilson `V_2`.** Closed-link seam row sum is `64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831`), Hamming sum `1535`; `R_w=4n'^3-18n'^2+28n'-15` (`65` at `n'=4`, not `175`); raw union `2145` is not the row sum. Dense reflection-positive common-mode Gaussian gives `R_coh=3M(N-V)/(3N-V)` (`720/47` at N=16,V=1,M=16), growing as `Θ(n'^4)` on fixed-aspect block cubes, so seam incidence/RP/bounded covariance alone cannot give `O(n'^3)`. Wilson `V_2` leading channel satisfies `R^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3` with ratio `↑1` and weighted quotient `→1/64`, forcing `C≥1` (not `C≥2`).

**Open:** actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh≤Cn'^3`, weighted `(W)`, and `M2` remain `OPEN`; product-Gaussian sharp `C_*` is `OPEN` in `[1,2]`.

## Reproduction
Pure Python 3 stdlib script `checks.py` (deterministic; 89 PASS / 0 FAIL), plus exact exploratory enumeration helpers. No the public repository files were modified.

## External credits/licences
No external result is used as a proof input. Context credits (licences as recorded in prior wave survey): Shoal `shoal/yang-mills-mass-gap` (issues #8/#11); October 2026 package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only, no unique limit/gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy); KITP statements 3/4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs); Piazza-Shen arXiv:2610.35286 (2D); Francescato Hexagon `2612.019v3`/`2612.03348v2` (CC-BY-4.0, 3D SU(2)); Smith Zenodo 24094979 (CC-BY-4.0). None supplies a 4D Wilson weak-coupling input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
