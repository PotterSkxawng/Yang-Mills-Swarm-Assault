# Sharp one-box threshold and multiplicity dictionary, with bridge-seam positivity for spin networks

**Scope:** exact finite-dimensional/transfer-spectrum theorem and model-class spin-network positivity; no claim about the actual 4D SU(2) Wilson mass gap (open).

## 1. Sharp `X_T`/`ψ_T` threshold dictionary (`PROVED`)

Let a positive transfer operator have normalized eigenvalues `1=r_1≥r_2≥…≥0` counted with multiplicity, top multiplicity `m`, and set
`X_T=log(m+Σ_{i>m}r_i^T)`, `X_{2T}=log(m+Σ_{i>m}r_i^{2T})`, `ψ_T=2X_T−X_{2T}`. Put `τ=1/4097`, `g(x)=2x−log(1+(e^x−1)^2)`, `h_R(x)=2x−log(1+(e^x−1)^2/(R−1))`.

- **Multiplicity.** `m≥2` forces `X_T≥log m` and `ψ_T≥log m`. Hence `X_T≤1/8192` or `ψ_T≤1/4097` forces a simple Perron eigenvalue (`m=1`).
- **Exact range at fixed `X_T=x≤1/8192`.** `g(x)≤ψ_T<2x`; the lower bound is attained by the rank-2 spectrum `(1,e^x−1)`, the upper bound is approached as the excited spectrum spreads. For total rank `≤R`, `ψ_T≤h_R(x)`, attained by equal excited weights.
- **Sharp universal threshold.** `X_T≤c ⇒ ψ_T≤1/4097` for all spectra iff `c≤1/8194` (not `1/8192`). At `X_T=1/8192`, **every** spectrum has `ψ_T≥g(1/8192)>1/4097`, certified in exact rational arithmetic (margin `4.469×10^−8`). The sharp universal conclusion from `X_T≤1/8192` is `ψ_T<1/4096`.
- **Rank thresholds.** For total rank `≤R`, the sharp threshold is the unique root `c_R` of `h_R(c_R)=1/4097`; `c_R` strictly decreases to `1/8194`, with `c_2=x_*=0.0001220479661001864…` and all `c_R<1/8192`. No finite-rank/multiplicity hypothesis rescues `X_T≤1/8192 ⇒ ψ_T≤1/4097`. Certified values: `c_3≈0.0001220442127360930`, `c_5≈0.0001220423505455801`, `c_10≈0.0001220413612568701`, `c_100≈0.0001220406047419743`.
- **Converse.** `ψ_T≤1/4097 ⇒ X_T≤x_*<1/8192`; with rank `2`, `X_T≤x_*` is equivalent to `ψ_T≤1/4097`.

Thus the report rank-2 example is not an isolated bad case: it is the global minimiser of `ψ_T` at fixed `X_T`, and all spectra at `X_T=1/8192` fail `ψ_T≤1/4097`. A valid one-box consumer must use `ψ_T≤1/4096` at `X_T≤1/8192`, or replace the `X` datum by `X_T≤1/8194` (universal sharp) or `X_T≤c_R` (rank-dependent), or verify `ψ_T` directly.

## 2. Bridge-seam factorization for spin networks (`PROVED`)

Let a closed spin-network support split at one link `e` into two face sets with no other shared link. Its cut partition functions `Z_i(U)` are invariant under `U→g_xUg_y^{-1}` by gauge change of variables at the endpoints of `e`, hence constant; therefore `Amp(A)=Amp(A_1)Amp(A_2)`. Consequently constant-spin cube boundaries have amplitude `(m+1)^{-4}`, and any tree of such cubes joined at bridge seams has factorized amplitude `∏_c(m_c+1)^{-4}`; its full-spin activity `I(A;β)=∏_c Σ_{m≥1}t_m^6(m+1)^{-4}>0` for all `β>0`. This closes the tree/chain factorization proof earlier left as a sketch. Cyclic non-bridge seams are not covered: exact evaluation of a 24-face cube triangle gives `Amp(1,1,1)=1/4096>0` and `Amp(2,1,1)=1/20736>0`, but global positivity for all lattice-embeddable supports remains open.

**Reproducibility:** exact rational `exp/log` interval checks (`31 PASS / 0 FAIL`) cover all rational certificates and thresholds above; small corrections to internal fast-evaluator orientation handling and a duplicate-variable audit note are recorded in the technical report. Nothing here is an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
