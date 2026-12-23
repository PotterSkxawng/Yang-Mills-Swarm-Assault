# Exact non-orthogonal Gram kernel, chaos reduction, and transport for the product-Gaussian coherence bound

**Slot:** report (Campaign C10, Proof/Breach 2) · **Labels:** `PROVED`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`.
**Scope:** exact product-Gaussian straight-path coherence testbed, dense reflection-positive Gaussian common-mode model, and exact Wilson `V_2` arithmetic. No actual 4D SU(2) Wilson or Clay conclusion is claimed; those remain `OPEN`.

## 1. Main exact result: full non-orthogonal Gram kernel (`PROVED`)

For a coarse Hermite multi-index `α=(m_e)_{e∈S}` in the 4D product-Gaussian straight-path block model, set `p_e=2^{-m_e}`, `p_A=∏_{e∈A}p_e`, and let `W_{A,σ}(α)` be the cube leakage functions from the sign-Gram approach. Their exact normalized inner products are
\[
\frac{\langle W_{A,\sigma},W_{A',\sigma'}\rangle}{\alpha!}
=\mathbf 1_{\{\sigma=\sigma'\ \mathrm{on}\ A\cap A'\}}\,p_{A\cup A'}-p_Ap_{A'},\qquad
\|W_{A,\sigma}\|^2=p_A(1-p_A)\alpha!.
\tag{1}
\]
Verification: for `α=(1,1)`, `⟨W_{e,+},W_{ef,++}⟩=1/8`, `⟨W_{ef,++},W_{ef,--}⟩=-1/16`, `‖W_{ef,++}‖²=3/16`; disjoint cut sets are orthogonal. Thus the claim that `A≠A'` blocks are orthogonal is **false** (`COUNTEREXAMPLE`/`ERRATUM` to the report sign-Gram proof step; the `1/8` witness of report/363 is confirmed). The earlier conclusion `C=1` is not invalidated by the data, but its proof must use (1), not block orthogonality.

## 2. Exact monomial Fourier decomposition (`PROVED`)

Expanding in the fine Wick basis and grouping by support `F` and parity `ε∈{0,1}^F` yields
\[
R_{\rm coh}(He_\alpha)=
\frac{\sum_{\emptyset\ne F\subseteq S}\sum_{\varepsilon}A(F,\varepsilon)T(F,\varepsilon)^2}
{\sum_{\emptyset\ne F\subseteq S}\sum_{\varepsilon}A(F,\varepsilon)V(F)},
\tag{2}
\]
with `A(F,ε)=∏_{e∈F}a_{m_e}(ε_e)`, `a_m(1)=2^{m-1}`, `a_m(0)=2^{m-1}-1`,
\[
T(F,\varepsilon)=\sum_{x:F\subseteq A_x}p_{A_x}\prod_{e∈F}\sigma_e(x)^{\varepsilon_e},\qquad
V(F)=\sum_{x:F\subseteq A_x}p_{A_x}^2,\qquad
\sum_{F,\varepsilon}A(F,\varepsilon)V(F)=\sum_x(p_{A_x}-p_{A_x}^2).
\]
No cross-`A` orthogonality and no sign-Gram hypothesis is used. Exact consequences (`PROVED`):
- single edge: `R_coh(He_m(c_e))/n'^3=(2^m-2)/(2^m-1)↑1`;
- aligned transverse pair (counts `S=(n'-2)n'^2` both-cut per sign, `X=n'^3-S` single-cut per sign):
  \[
  R_{\rm coh}=\frac{2S^2pq(1-2pq)+2X^2[p(1-2p)+q(1-2q)]+8XSpq(1-p-q)}
  {2Spq(1-pq)+2X[p(1-p)+q(1-q)]},\quad p=2^{-m_1},q=2^{-m_2},
  \]
  giving `1/11, 4/21` at `n'=4,6` for `m=(1,1)`, `→2/3`; for `m→∞` it approaches `2/n'`;
- collinear consecutive chain of `k≥2` edges: exactly `R_coh=n'^3` for every multiplicity (two endpoint isolated-cut states only).

## 3. Geometry reduction and remaining lemma

A cube cuts a parallel path `e=(z,μ)` only at two longitudinal anchors times a transverse box of size `n'^3`. If `F` contains two nonparallel edges, the cut-set intersection has size `≤4n'^2≤n'^3` (`n'≥4`), so Cauchy-Schwarz makes every such `F`-term `≤n'^3`. Parallel `F` not sharing one longitudinal base also has fixed signs on each slice and termwise `≤n'^3`. Only parallel `F` sharing a longitudinal base can exceed `n'^3` termwise (`T_even²≤2(n'-2)n'^2V`, `T_odd²≤(n'-2)n'^2V`). Exact scans (two-edge `n'=4` 216 configurations max `=1` at collinear; `d=2` exhaustive 3-edge; random `d=3,4` up to 4 edges and multiplicities `32`; high-multiplicity grids) find no violation. Full all-chaos product-Gaussian `C=1` is therefore **`PROOF SKETCH WITH GAPS` reduced to one explicit weighted parallel-slice lemma**; `C=2` and `C=10/9` remain refuted.

## 4. Weighted coherence, M2 transport, common mode, Wilson `V_2`

- **Transport (`PROVED`):** `C^*g=-n'^{-4}Σ_xw_x(g)`, `D_coh(g)≤n'^4A(g)`, `Λ_coh=sup‖C^*g‖²/A(g)≤R_coh(g)/n'^4`. Uniform `R_coh≤C n'^3` gives `Λ_coh≤C/n'` and
  \[
  \kappa=\|A^{-1/2}CD_{\rm block}^{-1}C^*A^{-1/2}\|\le\alpha_D\Lambda_{\rm coh}\le\alpha_D C/n'=\alpha_D C/(2n_{j-1}),
  \]
  i.e. `K_2=\alpha_D C/2` (at `C=1`, `α_D/2`). The stronger weighted target `Λ_coh≤K/n'^2` is not implied by diagonal coherence; product-Gaussian channels reach `Θ(n'^{-2})`, so it is not refuted there. `α_D=O(1)` has no actual-Wilson proof (`OPEN`).
- **Common-mode counterexample (`PROVED` non-Wilson):** dense reflection-positive Gaussian `G=I_{2N}+N^{-1}J_{2N}` with `M` cubes of `V` blocks gives `R_coh=3M(N-V)/(3N-V)` (`720/47` at `N=16,V=1`); on 4D block cubes `R_coh/n'^3→∞` like `(45/47)n'`. Incidence+RP+bounded covariance alone cannot yield `O(n'^3)`; pathwise independence or Wilson `(SO)/(CM)` is required.
- **Wilson `V_2` (`PROVED` arithmetic):** `R_coh^{(2)}=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3`, `R^{(2)}/n'^3↑1`; corrected weighted quotient `N_2/(n'^6A_0)=(2n'^2-2n'+1)/(128(n'+1)(n'+3))→1/64` (the older `1/16` is an erratum). Leading Wilson channel forces `C≥1`, compatible with `C=1`.
- **Status:** product-Gaussian all-`g` `C=1`: `PROOF SKETCH WITH GAPS` (single explicit lemma); exact kernel/decomposition/formulas/transport/common-mode/V2: `PROVED`; actual 4D SU(2) Wilson all-`g`/all-order `R_coh≤C n'^3`, `(SO)/(CM)`, uniform `α_D`, M2, mass gap: `OPEN`.

**Reproducibility:** pure Python 3 stdlib exact `Fraction` checks (`89 PASS / 0 FAIL`) accompany this note in the wave pipeline; all geometry matches the standard straight-path `b=2` torus convention. Credits: report/117/115/116/356/363/376/360/432, report/089/134/155/157/160/161/330; external context only per report (Shoal issues #8/#11; October 2026 Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence-only; Alpöge-Sussman cite-only no licence; Goldstein-Guevara Apache-2.0/CC-BY-4.0 3D abelian Higgs; Francescato CC-BY-4.0 3D SU(2); Piazza-Shen arXiv:2610.35286 2D LSI; no unlicensed copying, no external 4D input).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
