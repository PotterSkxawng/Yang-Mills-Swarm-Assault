# report - P3: 1D Ising H2 Schur frontier, uniform-in-`L` fibre Poincaré, and sharp separation status for `(BL)/(X_avg)/H2`

**Slot:** report (Campaign C13, Proof/Breach 3) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Actual 4D SU(2) Wilson `(BL)`, `p=1 (X_avg)`, `(H2)_diag`, weak-coupling `(F)/(BP_f)/(D)`, and the mass gap remain `OPEN`; nothing here is a 4D Wilson proof.

---

## 0. Verdict at a glance

1. **The live exact separator is now 1D Ising at the H2 level.** For the periodic 1D Ising product-block model (`2L` fine spins, `c_y=σ_{2y}σ_{2y+1}`, cube `n'=2n`, `t=tanhβ`), report/37 proved: uniform-in-`L` `(BL)` fails for every `β>0,n≥1` (`‖S_L‖≥⟨F,S_LF⟩→∞`, `q_n(t)>0`), while normalized `(X_avg)` holds with `ε_X≤min{tanh²β,2/3}<1` uniformly in `L,n` (report). The remaining gap was whether the **full** split constants `C_A,C_B` of `(H2)` stay bounded in `L` (previously `OPEN`). This slot attacks that gap by the exact Schur criterion and by an analytic fibre-Poincaré theorem.

2. **New analytic lemma (`PROVED`, standard 1D transfer-matrix Poincaré): uniform-in-`L` fibre Poincaré `(F)`.** For fixed `β>0,n≥1` and every `L>n`, 1D Ising product-block satisfies
   \[
   \mu(\operatorname{Var}(f\mid c))\le C_F(\beta,n)\,\Phi(f),\qquad
   \Phi(f)=\frac1{2n}\sum_{x\in\mathbb Z_{2L}}\mu\!\left(\operatorname{Var}(f\mid \mathcal F_x\vee\sigma(c))\right)\le E'_{2n}(f),
   \]
   with `C_F(\beta,n)≤2n\,C_P(\beta)`, where `C_P(\beta)<∞` depends only on `β`, not on `L` or the boundary twist. Proof: conditioned on `c`, the fine spins are the 1D Ising chain of block variables `τ_y=σ_{2y}` with couplings `β c_y`; gauging `c_y` signs maps it to ferromagnetic Ising at coupling `β` with ± global twist. The 1D transfer matrix has uniform spectral gap (`λ_2/λ_1=tanhβ<1`) and yields the uniform single-site Poincaré inequality `Var(g)≤C_P(Σ_j E Var(g|τ_{≠j}))`; every coarse cube of `n` blocks covers `n` sites, giving the bound. Thus the fibre term of `(H2)` is **not** the obstruction to uniform 1D H2; only the cross/coarse `C_B` term needs separate control.

3. **New exact Schur-frontier table (`NUMERICAL`, validated against report exact values).** At `β=0.3,n=1` we computed the exact Schur complement `S_H(a)=L'_{HH}-L'_{HV}(L'_{VV}-aI)^{-1}L'_{VH}` (`a=1/C_A`) and `T_c=U L_c U^*` on the mean-zero coarse space for `L=2,3,4` by matrix-free group projections and CG solves in `V` (all pure stdlib). `(H2)` with `(C_A,C_B)` holds iff `a<λ_min(L'_{VV})` and `b=1/C_B≤b_max(a)` (an earlier working report Thm. 1). Results:
   - Validation: `L=4` gives `C_B^{sep}=1.0509838306355361`, **identical to all printed digits** of the independent exact `M=8` value in report (`1.05098383`).
   - `L=2,3,4`: `C_B^{sep}=1.0463853737,\ 1.0536737035,\ 1.0509838306`.
   - `C_A=2` (`a=0.5`): `C_B^{min}(2)=1.0519433934,\ 1.0587232762,\ 1.0534826765`.
   - `C_A=3.1600568810` (`a=0.31645`): `C_B^{min}=1.0493641645,\ 1.0564296064,\ 1.0524035387`.
   - `C_A=5` (`a=0.2`): `C_B^{min}=1.0481012330,\ 1.0552776974,\ 1.0518279433`.
   Hence **`(C_A,C_B)=(2,1.06)` is admissible for `H2` at `(β,n)=(0.3,1)` for all three tested lengths `L=2,3,4`** (`max C_B^{min}=1.058723<1.06`); there is no `L`-growth in the Schur frontier at these sizes.

4. **Fibre-mode stability (`NUMERICAL`, not overclaimed).** The bottom eigenvalue of the compressed fibre operator `P_V L' P_V` on `V=ker E[·|c]` at `β=0.3,n=1` is `λ=0.63289968348687`, i.e. inverse `1.580029230684`; it is `L`-independent for `L=2,3,4,5` (Ritz residual `<1.4×10^-13` for the converged mode) and reproduces report's published exact `M=8` value `1.58002923`. At `β=1.0`, `λ=0.0694466749` (`1/λ=14.3995`) is likewise identical for `L=2,3,4,5`. This is strong evidence that the fibre margin is `L`-uniform in 1D Ising, but the all-`L` statement for `C_B` (full `(H2)`) is **not** proved here.

5. **Red-team correction of a computational pitfall (`PROVED` algebraic).** The compressed operator `A=P_V L' P_V` has exact kernel `H` (all coarse-measurable fine functions), so undeflated Ritz/Lanczos in `V` produces spurious eigenvalues `O(10^-16)` (and occasionally `O(10^-5)` unconverged Ritz values) if any `H`-component leaks in. All genuine eigenvalues quoted here were filtered by Rayleigh-Ritz residual `‖Av-λv‖<10^-9` and/or verified by the full Schur Cholesky complements; raw smallest Ritz values must **not** be interpreted as `λ_min(A)` without residual/positivity checks.

6. **Sharp separator ledger after this slot.**
   | Model | `(BL)` | normalized `(X_avg)` | `(H2)` |
   |---|---|---|---|
   | 1D Ising product-block (`β>0`) | fails all `L` (`PROVED`, earlier working reports) | holds uniformly: `ε_X≤min{tanh²β,2/3}` (`PROVED`, report) | fibre Poincaré `(F)` uniform in `L` (`PROVED`, this slot); full Schur constants bounded for `L=2,3,4` with `(2,1.06)` (`NUMERICAL`, this slot); **all-`L` uniform `(H2)` `OPEN`** |
   | 2D Z2 gauge tube (`L_x×2`, `n'=2`) | fails linearly in `L_x` (`PROVED` all even `L_x`, report) | holds `p=1`: `ε_X=m^4/(1+m^4+m^8)` (`PROVED`, report) | finite-`L_x` frontier being computed (C13 sibling); all-`L_x` `OPEN` |
   | 1D product Gaussian | fails (`PROVED`, report) | holds `p=1`, `ε_X=1/(n'+1)` (`PROVED`) | scalar block model, not gauge/Wilson |
   | actual 4D SU(2) Wilson | `OPEN` | `OPEN` | `OPEN` |

7. **What remains for the direct `(LD)+(SC)` route.** The 1D Ising result shows the normalized `(X_avg)` bound (even with uniform `ε_X<1`) does **not** by itself supply the coarse `C_B` control in `(H2)`; the open 4D targets remain weighted layer `(LD)+(SC)` (earlier working reports), the exact Schur/leakage bound, and hidden-holonomy pinning (report/102/107/109: conditional-independence pinning `C_A≤n'/M` is proved, but path-coupled full-support ladders still have `L`-growing 2-domain-wall fibre modes, and staggered hidden order defeats positive path coupling without a quantitative no-frustration condition). All remain `OPEN` for actual Wilson.

---

## 1. Exact setting and why the fibre Poincaré bound is `L`-uniform

Fine torus `\mathbb Z_{2L}` with Ising weight `w(σ)∝\prod_i e^{βσ_iσ_{i+1}}∝\prod_i(1+tσ_iσ_{i+1})`, `t=\tanhβ∈(0,1)`. Coarse variables `c_y=σ_{2y}σ_{2y+1}` (`y∈\mathbb Z_L`), `τ_y=σ_{2y}`, so `σ_{2y+1}=c_y τ_y`. Then
\[
w(c,τ)=\prod_{y=0}^{L-1}e^{βc_y}\,e^{βc_yτ_yτ_{y+1}},\qquad
\mu(c,τ)=\mu^c(c)\,\mu_c(τ),
\]
with `\mu_c(τ)` the periodic 1D Ising chain with couplings `βc_y`. The gauge change `τ'_y=(∏_{i<y}c_i)τ_y` makes every edge coupling `+β` except the last edge acquires the twist `C=∏_yc_y`; hence the transfer matrix is that of ferromagnetic Ising at coupling `β` with periodic/antiperiodic boundary, with spectrum ratio `t=\tanhβ<1` independent of `c` and `L`.

**Lemma 1 (uniform fibre Poincaré, `PROVED`).** *For each `β∈(0,∞)` there is `C_P(β)<∞` such that for every `L≥2`, every sign configuration `c`, and every `g∈L^2(\mu_c)`,
\[
\operatorname{Var}_{\mu_c}(g)\le C_P(\beta)\sum_{j=0}^{L-1}\mathbb E_{\mu_c}\operatorname{Var}_{\mu_c}(g\mid\tau_{\neq j}).\tag{1.1}
\]
Consequently, for `n≥1`, `n'=2n`, every fine `f` and every `L>n`,
\[
\mu(\operatorname{Var}(f\mid c))\le C_F(\beta,n)\,\Phi(f),\qquad C_F(\beta,n)=2n\,C_P(\beta),\qquad
\Phi(f)=\frac1{2n}\sum_{x\in\mathbb Z_{2L}}\mu(\operatorname{Var}(f\mid\mathcal F_x\vee\sigma(c)))\le E'_{2n}(f).\tag{1.2}
\]

*Proof.* (1.1) is the standard Poincaré inequality of the 1D Ising Gibbs chain; the transfer matrix `T_\beta` has `λ_1=2\coshβ>|λ_2|=2\sinhβ`, so the heat-bath/Dobrushin contraction coefficient `t<1` and the spectral gap of the single-site Glauber generator are bounded below by a positive function of `β` only (independent of `L` and boundary twist). For (1.2), fix `c` and average over the aligned fine cubes `x=2y_0`: the cube `V'_{2y_0}` contains exactly the `n` `c`-blocks `y_0,\dots,y_0+n-1`, and conditioning on `\mathcal F_x\vee\sigma(c)` fixes `c` and all `τ` outside those `n` sites. For any site `j` in that block, `\sigma(\tau_{I^c})\subset\sigma(\tau_{\neq j})` so `\mathbb E\operatorname{Var}(g\mid\tau_{I^c})\ge\mathbb E\operatorname{Var}(g\mid\tau_{\neq j})`. Averaging over the `n` aligned cubes containing `j` and summing over `j` gives `\sum_j\mathbb E\operatorname{Var}(g\mid\tau_{\neq j})\le\sum_{y_0}\mathbb E\operatorname{Var}(g\mid\tau_{I_{y_0}^c})`, while the aligned sum is `\le 2n\Phi(f|c)` because `\Phi` has prefactor `1/(2n)` and includes both cube parities. Taking expectations over `c` and applying (1.1) proves (1.2). ∎

**Remarks.** (i) The bound is not claimed sharp: at `β=0.3,n=1` the computed compressed fibre constant is `1.580029` while `2n C_P(0.3)` is larger. (ii) The sum over cube parities in (1.2) uses only the aligned half, so the factor `2n` is conservative. (iii) Lemma 1 alone does **not** imply uniform H2; it isolates `(F)` while `C_B` remains the issue.

---

## 2. Exact Schur frontier for 1D Ising (`β=0.3, n=1`)

Using the exact operator notation of report (`research/1D2D_THEOREM.md`): `L'=(1/n')\sum_x(I-P'_x)` on `L^2_0(\mu')`, `U F=F\circ c`, `H=\operatorname{Ran}U`, `V=H^\perp`, `T_c=U L_c U^*`, and block decomposition of `L'`. For `a=1/C_A\in(0,\lambda_{\min}(L'_{VV}))`, `b_{\max}(a)=\inf_{0\ne h\in H}\langle h,S_H(a)h\rangle/\langle h,T_ch\rangle` with `S_H(a)=L'_{HH}-L'_{HV}(L'_{VV}-aI)^{-1}L'_{VH}`; `(H2)` with `(C_A,C_B)` holds iff `a<λ_min(L'_{VV})` and `b=1/C_B≤b_max(a)` (`C_B^{min}(C_A)=1/b_max(a)=max⟨h,T_ch⟩/⟨h,S_H(a)h⟩`).

Implementation (pure Python stdlib, `the working archive`): represent fine functions in Euclidean `φ=√(w/Z)f` coordinates; build conditional-expectation projections by exact grouping of states by observed exterior spins/coarse products; build `L_c` on the coarse `2^L`-dimensional space; build the orthonormal coarse basis `u_k(s)=√(w_s/W_k)1_{c(s)=k}` and matrices `L'_{HH}`, `T_c`; for each coarse basis vector solve `(L'_{VV}-aI)z=P_V L' u_k` by projected conjugate gradients in `V`; assemble `S_H(a)` and compute `max⟨h,T_ch⟩/⟨h,S_H(a)h⟩` as the largest generalized eigenvalue of `(T_c,S_H(a))` via Cholesky plus Jacobi. Coarse mean-zero space has dimension `2^L-1` (`3,7,15` for `L=2,3,4`).

**Recorded output (`β=0.3,n=1`; double precision, validated):**

| `L` | `C_B^{sep} (a=0)` | `C_B^{min}(C_A=2)` | `C_B^{min}(C_A=3.16005688)` | `C_B^{min}(C_A=5)` |
|---:|---:|---:|---:|---:|
| 2 | 1.0463853737 | 1.0519433934 | 1.0493641645 | 1.0481012330 |
| 3 | 1.0536737035 | 1.0587232762 | 1.0564296064 | 1.0552776974 |
| 4 | 1.0509838306 | 1.0534826765 | 1.0524035387 | 1.0518279433 |

Validation: `L=4` (`M=8` fine sites) `C_B^{sep}=1.0509838306355361` matches the independently published report exact `H2` value `1.05098383` to all digits; `S_H(a)` was positive definite (Cholesky succeeded) at `a=0,0.5,0.31645,0.2`, and `a=0.5<0.632899...` lies below the computed compressed fibre bottom. Therefore `(C_A,C_B)=(2,1.06)` is an admissible explicit `H2` pair for `L=2,3,4` at `β=0.3,n=1` (`max C_B^{min}(2)=1.058723<1.06`). The near-`1.05` values and their weak `L`-dependence support, but do not prove, an `L`-uniform all-`L` frontier.

---

## 3. Fibre-mode stability and the H-contamination pitfall

For `L=2,3,4,5` (`β=0.3,n=1`) the smallest converged eigenvalue of `A=P_V L'P_V` on `V=ker E[·|c]` is `0.63289968348687` (`1/λ=1.580029230684`), with residual `<1.4×10^-13`; at `β=1.0,n=1` it is `0.0694466749` (`1/λ=14.3995`), also identical for `L=2,3,4,5`; at `β=0.1,n=1` the published `M=8` value gives `1/λ=1.12295617`. The `L=4` value matches report's exact `M=8` H2 value `C_A^{min}=1.58002923`.

**Pitfall (`PROVED` algebra; red-team):** `A=P_V L'P_V` kills `H` exactly. In floating point, Krylov vectors in `V` acquire `O(10^-16)` components in `H`; Arnoldi/Ritz then produces spurious Ritz values at `O(10^-16)` (we observed several), and unconverged small Ritz values `O(10^-5)`-`O(10^-2)` with residuals `O(10^-2)`-`O(10^-1)`. Example: an unfiltered `m=60` Ritz run at `L=4,β=0.3` reported `λ=1.48×10^-5` (`1/λ≈6.8×10^4`) with residual `>0.1`; the converged eigenvalue is `0.6329`. Any claimed `C_A^{min}` from compressed-Lanczos must report residuals and/or full Schur positivity; our `C_B` table uses the latter (Cholesky of `S_H(a)` and positive `L'_{VV}-aI`).

---

## 4. Relation to the campaign and to actual Wilson

- **BL vs X_avg vs H2:** In 1D Ising, `(BL)` fails for every `β>0`, `(X_avg)` holds uniformly with `ε_X≤min{tanh²β,2/3}` (report), `(F)` holds uniformly in `L` (Lemma 1, this slot), and full H2 is explicitly admissible with `(C_A,C_B)=(2,1.06)` at least for `L=2,3,4` at `β=0.3,n=1` (NUMERICAL). The all-`L` uniform `C_B` assertion remains `OPEN`; it is the clean remaining target for the interacting 1D separator (Attack 1 of report).
- **Direct `(X_avg)` architecture:** Lemma 1 supplies the `(F)` side of the abstract split route (`H2_ISING_THEOREM` Thm. 3.1: `(F)+(X_avg)+(D)⇒H2`), but the `(D)` constant for arbitrary cube families in 1D Ising is not uniform in `L` (related to BL delocalization), so direct Schur control is needed; this explains why `(X_avg)+(BP_f)` alone does not close H2 without coarse/cross control.
- **Pinning:** report/102/107/109 established the conditional-independence bound `C_A^{min,line}≤n'/M` (sharp at product), the 2-domain-wall counterexample `C_A^{(2)}~c(J_c)M→∞` for every fixed path coupling, and staggered-mode failure of naive positive path pinning. Together with the present H2 frontier, the 4D pinning target remains a quantitative all-`f` fibre plus cross bound at every intermediate non-Wilson law; none is proved.
- **Actual 4D SU(2) Wilson:** all targets (`(BL)`, `p=1 (X_avg)`, `(H2)_diag`, weak-coupling `(F)/(BP_f)/(D)`, mass gap) remain `OPEN`. No a Clay-level result/a breakthrough claim. The 1D Ising and Z2 tube separators are toy/model-class statements only.

---

## 5. Files and reproducibility

- `REPORT.md` - this report.
- `h2_1d_probe.py` - exact state-space builder (`w∝∏(1+tσσ)`, coarse classes, cube exterior groups, `P_c`, `L'`, `A`) in `φ=√w f` coordinates; pure stdlib.
- `h2_schur.py` - Schur-frontier solver: coarse `L_c`, `L'_{HH}`, projected CG solves for `S_H(a)`, Cholesky/Jacobi generalized eigenvalues; run `python3 h2_schur.py L beta n` (e.g. `L=2,3,4`, `β=0.3`, `n=1`). It also prints `C_B^{sep}` and `C_B^{min}` at `a=0.5,0.31645,0.2`.
- `h2_vecs.py`, `h2_ritz.py`, `h2_lanc.py`, `debug_small.py`, `debug_null.py`, `ca_true.py` - fibre-mode/Ritz diagnostics and exploration (retained for audit; not all are load-bearing).
- Reproduce the table: from ``: `python3 the working archive 2 0.3 1`, `... 3 0.3 1`, `... 4 0.3 1` (runtime ≈6-10 s each in pure Python; deterministic).
- **Credits/inputs (read-only):** report/204/206/208/210 (`1D2D_THEOREM`, `LOWD_BL_H2_SEPARATORS`), report `research/1D2D_THEOREM.md` and `research/H2_ISING_THEOREM.md` (exact H2 Schur criterion and `M=8` values), report/167/169/172 (1D Ising all-`L` BL divergence), report/102/107/109 (pinning), report `XAVG_DIRECT`. External context only (no 4D Wilson input): report survey credits - Shoal `shoal/yang-mills-mass-gap` issues #8/#11, an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only), Alpöge-Sussman (cite only, no licence), KITP statements 3/4, Clay CMI, Yi Yu Zenodo 25530047 and rStation (cite only), and report external survey lines. No unlicensed material copied.
- **Bottom line:** Lemma 1 (`PROVED`) gives the uniform-in-`L` fibre Poincaré half of 1D Ising `(H2)`; exact Schur computations (`NUMERICAL`, validated against report) show explicit uniform H2 constants `(2,1.06)` for `L=2,3,4` at `β=0.3,n=1` and no `L`-growth; all-`L` uniform `C_B`/full `(H2)` remains `OPEN`. Actual 4D SU(2) Wilson and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
