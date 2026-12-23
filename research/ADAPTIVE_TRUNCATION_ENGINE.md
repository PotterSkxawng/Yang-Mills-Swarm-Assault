# Certified adaptive character truncation: additive Lemma T, exact tail-majorant engine, and adversarial multi-plaquette tests

**Theme:** block (C06) · **Status:** finite/model-class theorem + certified computation; actual 4D SU(2) Wilson mass gap remains OPEN.

## Summary

We prove an exact additive truncation lemma with explicit constants, sharpen the quadratic-form version, and package a pure-stdlib certified interval engine for SU(2) character series, tail majorants, polynomial exactness and adaptive schedules.

1. **Additive truncation lemma (`PROVED`, measure class).** For any probability density `q` on a compact group with orthonormal class basis `{χ_n}`, coefficients `a_n=∫qχ_n`, projection `q_N=Σ_{n≤N}a_nχ_n`, and `σ_N=(Σ_{n>N}a_n²)^{1/2}`:
   - `‖q−q_N‖₂=σ_N`, `‖q−q_N‖₁≤σ_N`;
   - for every bounded `f`, `|E_{q_N}f−E_qf|≤σ_N‖f‖∞`;
   - for `f=Σ\hat f_nχ_n`, `|E_{q_N}f−E_qf|≤σ_N(Σ_{n>N}\hat f_n²)^{1/2}`, with equality for `f∝q−q_N`; polynomial exactness holds exactly whenever `supp(\hat f)≤N` (in particular `E_{q_N}χ_m=a_m` for `m≤N`, and products `χ_mχ_l` are exact when `m+l≤N`);
   - if `q_N≥0` and `|f|≤M`, the Dirichlet/excess form `E_q(f;ℬ)=min_{g∈ℬ}∫(f−g)²q dg` satisfies `|E_{q_N}(f;ℬ)−E_q(f;ℬ)|≤4M²σ_N` (tightens the earlier `8M²σ_N` bound), and generalized eigenvalues shift additively;
   - therefore any family of finite-volume laws with a uniform L²-tail bound `sup_Λσ_N(q^{(Λ)})≤ε_N→0` has volume-uniform additive truncation errors `‖f‖∞ε_N` and `4M²ε_N`.
   The actual 4D Wilson input `(UT)` (uniform L² character tail for marginal/block laws) remains OPEN; no 4D Wilson theorem is claimed.

2. **Exact ratio-certified majorants (`PROVED`).** Termwise comparison of the positive Bessel series gives `I_{ν+1}(x)<x/(2(ν+1))I_ν(x)`. For single-plaquette Wilson and the K-fold convolution/star multi-plaquette law `q^{(K)}=Σ_{n≥0}(n+1)r_n^Kχ_n`, `r_n=I_{n+1}(β)/I_1(β)`, this yields closed rational-ratio bounds `q_N^{(K)}=((N+3)/(N+2))(β/(2(N+3)))^K`, `Q_N^{(K)}=((N+3)/(N+2))²(β/(2(N+3)))^K`, with
   `σ_N^{(K)}≤(N+2)r_{N+1}^K/√(1−(q_N^{(K)})²)`,
   `‖q^{(K)}−q_N^{(K)}‖∞≤(N+2)²r_{N+1}^K/(1−Q_N^{(K)})`,
   and for `K=1` the relative certificate `δ_N≤e^βc_0(N+2)²r_{N+1}/(1−Q_N^{(1)})`, `δ_N<1⇒q_N>0`.

3. **Certified computation (`400`-bit dyadic intervals, pure Python stdlib).** Outward-rounded integer intervals, exact rational Bessel series, Chebyshev-`U_n` recurrence and interval branch-and-bound certify:
   - strict thresholds `N_pos(5)=10`, `N_pos(8)=16`, `N_pos(10)=22`, `N_pos(100)=224` (all lower `1≤N<N_pos` have explicit rational negativity witnesses; positivity by `δ_N<1` or branch-and-bound); bracket `N_pos(20)∈{44,45}`, boundary `q_111(−1)<0`, `δ_112<1`;
   - tail upper bounds at `(β,N_pos)`: for β=10 `σ≤2.36e−9, δ≤0.831`; β=50 `σ≤7.46e−44, δ≤0.641`; β=100 `σ≤3.34e−87, δ≤0.543`;
   - tolerance cutoffs reproducing corrected tables `N_δ(1e−2,1e−4,1e−6,1e−8)=(115,118,121,124)` at β=50 and `(227,230,233,236)` at β=100; additive cutoffs `N_σ=(28,35,42,47)` and `(49,52,60,67)`;
   - polynomial exactness check at β=10,N=22 (`χ_23` error `a_23≈2.304e−9`; product `χ_11χ_12` error `a_23>0`);
   - K-fold star challenge at β=10: certified `N_pos^{(K)}=22,12,6,1,1` and additive `N_σ(1e−8)=22,14,11,8,5` for `K=1,2,3,5,10`;
   - tuned tower `β_s=4+0.25751s`, tolerance `2^{-s}`: minimal `N_δ=10..17`, `N_σ=3,4,5,6,7,7,8,9` for `s=1..8`, all minimal.

4. **Adversarial positive-law counterexample (`COUNTEREXAMPLE`).** For `M≥1`, `q_M=1+(1/(M+1))χ_M≥0` on SU(2) has `q_N=1≥0` for all `N<M` (positivity degree `≤1`) yet `σ_N=1/(M+1)` and bounded-observable error `1/(M+1)²` on `χ_M/(M+1)`. Thus positivity alone cannot control additive truncation; `N_add(η)/N_pos` is unbounded. A genuine L² tail hypothesis is indispensable.

5. **Audit notes.** Independent certification confirms the report factor-2 tail erratum and corrected `N_cert` rows, and reproduces strict thresholds `(10,22),(50,112),(100,224)`. The printed report values `F'(a_*)=2.7293834`, `c_log=0.409144` are wrong: with `F(a)=η(a)+a`, at the root `F(a_*)=0`, `a_*F'(a_*)=asinh(1/a_*)=asinh(α_*)=1.5434046384`, so `F'(a_*)=3.4470755161` and `c_log=1/(2asinhα_*)=0.3239591145`. The Dirichlet constant `8M²σ_N` is tightened to `4M²σ_N`.

**Scope:** all proved statements are single-plaquette/character/measure-class/K-convolution theorems and exact finite rational certificates. Actual 4D SU(2) Wilson volume-uniform truncation, the non-Wilson uniform tail input `(UT)`, and the mass gap remain OPEN.

**Reproducibility:** pure Python 3 stdlib engine and certificate driver accompany this note in the submission archive.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
