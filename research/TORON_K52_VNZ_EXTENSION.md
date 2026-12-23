# report - P2 Proof/Breach 2: certified K=52 Ritz obstruction, canonical SO(3) extension of V_nz, and thin-torus constant audit

**Slot:** report (Campaign C01, Proof/Breach 2) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson theorem is claimed; actual Wilson remains `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` (exact rational certified computation, independent of report): K=52 constant-mode Ritz obstruction for every β≥0.21.** In the local-chart 9D SO(3)-invariant constant-mode model
   \[
   \widehat H_{\rm cl}(\beta)=-\frac1{4\beta}\Delta_V+\beta W(V),\qquad W(V)=\sum_{i<j}|v_i\times v_j|^2=\tfrac12[(\Tr G)^2-\Tr G^2],
   \]
   on the 52-dimensional trial space of all 28 monomials of degree ≤2 in the six entries of `G=VV^T` plus 24 monomials of degree 3 (chosen list in §1; same as `checks.py`), at `a=21/20` and β=1, exact rational Sylvester/Bareiss inertia certifies rational upper bounds `μ_j` for every `λ_j`, `j=1..51`, and exact Taylor lower bounds give
   \[
   B_{52}(1)\ \ge\ \sum_{j=1}^{51}e^{-\mu_j}\ \ge\ 0.059631516396585\ldots
   =488.4716\,\delta_{\rm ub},\qquad
   \Omega_{\rm allow}(52,1)\ge 6.19128.
   \]
   Here `δ_ub=0.0001220777633837710765… > δ=e^{1/8192}-1`. By the exact scaling identity `λ_j(β;a0β^{2/3})=β^{-1/3}λ_j(1;a0)` and the certified rational bound `X0=1683/1000 ≥ (100/21)^{1/3}`,
   \[
   B_{52}(\beta)\ \ge\ \sum_{j=1}^{51}e^{-X_0\mu_j}\ \ge\ 0.001513404509889\ldots
   =12.39705\,\delta_{\rm ub}\quad\text{for every }\beta\ge0.21.
   \]
   Hence `(B°)` fails for all `β≥0.21` on this trial space, with `Ω_allow≥2.51746` at `β=0.21`; equivalently every bounded SO(3)-invariant added potential with oscillation below `2.51746` at `β=0.21` (and below `6.19128` at `β=1`) cannot lift. First-gap bound: `E_1-E_0 ≤ λ_1 < 4.8933455 < L=9.0108523`. This pushes the report certified K=28 bound (`434.90δ`, `Ω_allow=6.0751`; all-β K=10 margin `8.2555δ`) to K=52 with margin `488.47δ` and `12.397δ` at `β=0.21`.

2. **`PROVED` construction + minimal-range theorem for the canonical SO(3) extension of `V_nz`.** On commuting triples `V=α⊗e`, `V_nz(α)=U_{1ℓ}(α)-2|α|` is an even, permutation-symmetric, π-periodic function of each `α_j`; hence it is a symmetric function of the three numbers `sin²(dist(α_j,πZ)) = sin²(dist(√G_jj,πZ))`. Therefore it extends canonically to a continuous SO(3)-invariant function on the compact Gram image:
   \[
   V_{\rm nz}^{\rm can}(G)=\widetilde U_{1\ell}\bigl(\sin^2 d_1,\sin^2 d_2,\sin^2 d_3\bigr)
   -2\sqrt{d_1^2+d_2^2+d_3^2},\qquad d_j=\operatorname{dist}(\sqrt{G_{jj}},\pi\mathbb Z)\in[0,\tfrac\pi2],
   \]
   where `\widetilde U_{1ℓ}(\sin²α_1,\sin²α_2,\sin²α_3)=U_{1ℓ}(α)`. At the origin and corner it takes `0` and
   \[
   V_{\rm nz}^{\rm can}(\pi/2,\pi/2,\pi/2)=U_{1\ell}(\pi/2,\pi/2,\pi/2)-\sqrt3\pi
   =2.066494150942-\sqrt3\pi=-3.374903941761\ldots
   \]
   (`PROVED` arithmetic from the certified one-loop value). Consequently **every** continuous SO(3)-invariant extension of the commuting `V_nz` has oscillation `≥3.374903941761` (`PROVED`, restriction to commuting triples). The doubled-chart value `-10.882796` is not an admissible value of any extension on the compact quotient, because `d_j=dist(π,πZ)=0` identifies `α_j=π` with the centre copy `0`; this closes the chart-gluing ambiguity for `V_nz`. The global range `[-3.37490394,0]` on the fundamental cube is `NUMERICAL` (report Ewald grid; consistent with `V_nz≤0`); if `V_nz≤0` (or merely `osc(V_nz^can)≤√3π=5.441398`), then `V_nz^can` has oscillation below the certified `6.19128` allowance and min-max excludes lifting by `V_nz^can` at `β=1`. At `β=0.21` the generic allowance `2.517` is below `3.3749`, so the oscillation criterion alone is inconclusive there - this is an exact failure point, not hidden.

3. **`COUNTEREXAMPLE`/`ERRATUM` (inherited constant audit): report verdict item 9 is a false erratum; the thin-torus constant `C=Z_2(3/2)/(2π)=1.437745544888…` of report/017/021 is correct.** For fixed `(m_1,m_2)≠0`, `a=m_1²+m_2²`, the needed `m_3` parity has lattice spacing 2 in both cases (`m_3` even or odd), so Poisson summation gives the same leading term `π/(4r a^{3/2})` for both parities (the `m_3=0` term is lower order `O(r)` vs `O(1/r)`). Summing over all pairs yields `(1/(2π))Σ' a^{-3/2}=Z_2(3/2)/(2π)=1.43774554…`. report's `0.50832…` is the parity-even-only sum (a checkerboard restriction) and omits the odd-parity pairs' identical leading contribution. Verified analytically and numerically (`checks.py` §S3).

4. **Compact-quotient gluing and noncommuting determinant - exact status.** The commuting holonomy quotient `T³_π/W` is flat and exact (`θ_free`, min-max there needs no chart cutoff); the `V_nz` compact extension above is continuous/periodic. The **9D noncommuting compact quotient** `SU(2)^3/SO(3)` transfer of the local-chart K=52 certificate is NOT proved here: it needs (i) a compactly supported/periodized trial subspace with exact SU(2) metric/Wilson potential estimates and (ii) control of exponential-map curvature corrections near the support boundary; at `a=21/20` the Gaussian trial weight is concentrated at `TrG∼9/(4a)=2.14` (expected `|v_i|²≈0.71`), giving tiny boundary tails but this is not yet a rigorous compact theorem. The noncommuting one-loop determinant is `OPEN`: orthogonal-link backgrounds have nonzero commutator field strength `W(V)>0`, so the commuting Fourier/Cartan mode decomposition does not apply; `V_nz^can` is a canonical extension, not a proved determinant.

5. **Consumer implications.** `PROVED` local-chart constant-mode obstruction: all `β≥0.21` fail `(B°)` with exact certified margin; `(B_tun)` must supply a genuinely noncommuting/nonzero-mode holonomy potential with oscillation at least the certified allowance (`>2.5175` at `β=0.21`, `>6.1913` at `β=1`); `E` remains conditional on the actual-Wilson principal holonomy reduction and on the unresolved compact/noncommuting determinant input. No top-tier/a candidate result or actual 4D Wilson claim.

---

## 1. Certified K=52 computation (independent second method)

**Moment engine (`PROVED` finite algebra).** With `V∈R^{3×3}` and `G=VV^T`, the Gaussian trial functions are `F_P(V)=P(G)e^{-aTrG}`. Under `|F|²∝e^{-2aTrG}`, `G` is Wishart `W_3(3,σ²=1/(4a))`; the integer Stein/recursion `mom_int` computes all Gaussian moments `E[∏G_{ij}]` as integers times `σ^{2deg}`. It was checked against brute-force column-color Wick enumeration for all monomials of degree ≤2 plus selected degree 3-4 monomials (`checks.py` S1; zero mismatches). For rational `a=p/q`, `p=21,q=20`, exact integer scaled matrices `(S_int,H_int,DS,DH)` represent the generalized Rayleigh-Ritz pencil `H-μS` (`build_exact`; mirrors the exact Wishart algebra of earlier working reports, independently coded here).

**Basis (K=52).** All 1+6+21=28 monomials of total degree ≤2 in the six entries `(G00,G11,G22,G01,G02,G12)`; and the 24 degree-3 monomials with `combinations_with_replacement` indices
`idx=[22,14,43,54,48,29,18,1,26,35,41,6]` plus the first 12 remaining lexicographic indices `[0,2,3,4,5,7,8,9,10,11,12,13]` (explicit `deg3_monos()[i]` in `checks.py`).

**Rational-inertia certification (`PROVED`).** Floating generalized eigenvalues only propose rational shifts `μ_j=num/10^7`; for each `j=1..51`, the integer matrix
\[
A(\mu_j)=10^7 D_S H_{\rm int}-\text{num}\,D_H S_{\rm int}\ \cong\ 10^7 D_S D_H S^{1/2}(H- \mu_j S)S^{1/2}
\]
is tested by exact fraction-free Bareiss LDL (symmetric pivoting; exact `Fraction` fallback). The certified negative index `n_-(μ_j)≥j+1` proves `λ_j<μ_j`, with no floating point entering any inequality. Representative certified bounds: `λ_1<4.8933455`, `λ_2<4.9080580`, `λ_3<4.945263`, `λ_10<6.7430065`, `λ_20<7.1486943`, `λ_30<8.8474461`, `λ_40<9.7783846`, `λ_50<12.4367224`. Evaluation of `e^{-μ}` uses the odd Taylor truncation lower bound at precision 80 (`dec_exp_lower`), and `δ_ub` uses the even Taylor upper bound for `e^{1/8192}-1`; the certified sums are `s1=0.059631516396585… > δ_ub` (ratio `488.4716`) and `s21=0.001513404509889… > δ_ub` (ratio `12.39705`) at `X0=1683/1000`, whose cube `4.767078987 > 100/21` proves `X0 ≥ β^{-1/3}` for all `β≥21/100`. Exact logs: `certify_K52.log`; single-file reproduction `python3 checks.py` (≈2 min).

**Independent consistency.** Float K=28 at `a=11/10`, β=1 reproduces report exactly: `B/δ=434.9015`, `Ω=6.07512`, `λ_0…=3.2766,5.0100,…`; full K=84 at `a=1` reproduces report: `B/δ=574.883`, `Ω=6.35417`, `λ_1=4.8338`. The K=52 certificate is a strict strengthening using a different (higher-degree) subspace and a different rational point; report used K≤28.

---

## 2. Canonical SO(3) extension of V_nz: proof details

Let `α∈R³` be the commuting holonomy angles and `U_{1ℓ}(α)=(1/π²)Σ_{m≠0}(1-cos(2m·α))/|m|⁴` (`U_{1ℓ}(0)=0`, max at `|α_j|=π/2` equal to `2.066494150942…`). On the fundamental adjoint cell `|α_j|≤π/2`, `V_nz(α)=U_{1ℓ}(α)-2|α|`.

- **Even-π-periodicity:** `U_{1ℓ}(α+π e_j)=U_{1ℓ}(α)` since `2m·(α+π e_j)=2m·α+2π m_j`; `U_{1ℓ}(-α)=U_{1ℓ}(α)` and permutation-symmetric. Any continuous even π-periodic function of each `α_j` is a continuous function of `(cos 2α_1,cos 2α_2,cos 2α_3)`, hence of `(sin²α_j)`; on commuting triples `G=αα^T`, `G_{jj}=α_j²`.
- **Extension:** define `d_j(G)=dist(√G_{jj},πZ)∈[0,π/2]` and `V_nz^can(G)=\widetilde U_{1ℓ}(\sin²d_1,\sin²d_2,\sin²d_3)-2(d_1²+d_2²+d_3²)^{1/2}`. This is continuous on the compact Gram image `{G⪰0: G_{jj}≤π²}` and SO(3)-invariant (depends only on `G_{jj}`), and restricts to `V_nz(α)` on commuting `G=αα^T` (using `sin²d_j=sin²α_j` and `d_j=|α_j|` on the fundamental cell).
- **Minimal oscillation:** restriction to commuting triples maps `0` and `(π/2,π/2,π/2)` to `0` and `-3.374903941761…`, so every extension has `osc≥3.374903941761` (`PROVED`). The canonical extension's range on the fundamental cube is `[-3.37490394,0]` (`NUMERICAL`, 9³ Ewald grid report and sparsified checks); hence its oscillation is exactly this value if `V_nz≤0` holds; independently, `osc(V_nz^can)≤√3π=5.441398` follows from `V_nz≤0` and `U_{1ℓ}≥0` because `|α|≤√3π/2`. Proving `U_{1ℓ}(α)≤2|α|` globally on the cube is a clean remaining lemma (checked on grid; analytic proof not supplied here). Under that lemma, `osc(V_nz^can)≤5.441398<6.19128` excludes lifting by `V_nz^can` at β=1 via the K=52 min-max allowance (`PROVED-CONDITIONAL` on `V_nz≤0`).

---

## 3. Inherited constant audit and red-team notes

- **report item 9 is false (`COUNTEREXAMPLE`, `PROVED`).** Thin-torus `L=(1,1,r),T=1/2`: `Ω_{1ℓ}=2r/π² Σ_{m_1+m_2+m_3 odd} 1/(m_1²+m_2²+r²m_3²)²`; for each pair `a=m_1²+m_2²`, Poisson on spacing-2 lattice gives `Σ_{m_3≡q mod2}(a+r²m_3²)^{-2}=π/(4ra^{3/2})+O(r^{-1}e^{-π√a/r})` for both `q=0,1`; summing all `(m_1,m_2)≠0` gives `C=(1/(2π))Z_2(3/2)=1.437745544888`, confirming report/017/021 and refuting `0.50832`. `checks.py` S3 verifies even/odd parity sums agree to `<10^{-6}` relative and approach `π/(4ra^{3/2})`.
- **Chart:** doubled `2√3π=10.882796` remains rejected for gauge-invariant potentials; `d_j=dist(·,πZ)` handles centre copies.
- **K=52 certificate:** exact inertia only uses rational shifts; floating point only proposes μ; `X0` cube inequality exact; `δ_ub` upper bound; all margins (`488×` at β=1, `12.4×` at β=0.21) far above rounding.
- **Failure points / open:** (i) compact 9D quotient transfer; (ii) `V_nz≤0` analytic proof; (iii) noncommuting one-loop determinant; (iv) actual Wilson `V_eff^{(s)}` and principal holonomy reduction; (v) at `β=0.21`, `osc(V_nz^can)` exceeds the generic K=52 allowance `2.517`, so `V_nz` is not excluded there by oscillation alone (would need higher K or structure). No overclaim.

---

## 4. Files and reproducibility

```
cd the working archive
python3 checks.py > checks.log          # pure stdlib, ALL CHECKS PASSED (~2 min)
python3 certify_K52.py > certify_K52.log
```

`checks.py`: S1 exact Wishart moments vs brute Wick; S2 K=52 exact rational inertia certificate and exact all-β≥0.21 certificate; S3 thin-torus constant audit; S4 `V_nz` corner arithmetic. `certify_K52.log` records per-j certified μ bounds. Public-safe extra submitted with this report.

**Label summary.** `PROVED`: exact moment recursion/checks; K=52 rational-inertia Ritz certificate at β=1 and all β≥0.21 (local-chart 9D constant-mode model); minimal-oscillation lower bound and canonical SO(3) extension construction for `V_nz`; thin-torus constant `C=1.437745544888` and refutation of report item 9; commuting-torus free-rotor min-max. `PROVED-CONDITIONAL`: exclusion of `V_nz^can` lifting at β=1 on `V_nz≤0` (`osc≤√3π`). `NUMERICAL`: global `V_nz` range `[-3.37490394,0]`; float cross-checks of earlier working reports. `COUNTEREXAMPLE`/`ERRATUM`: report item 9 parity restriction. `OPEN`: 9D compact-quotient actual transfer, analytic `V_nz≤0`, noncommuting one-loop determinant, actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
