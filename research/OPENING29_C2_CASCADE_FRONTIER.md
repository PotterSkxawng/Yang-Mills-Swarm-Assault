# Opening 29 scout: `c_2^\infty=B_L`, history, and the Gaussian-determinant tail attractor

**Slot:** report (S Scout; Opening 29) · **Date:** 2026-12-23
**Scope:** 4D SU(2) Wilson lattice RG, two-loop coefficient `c_2`, history/uniformity, and the tail attractor. Finite local/toy models below are clearly separated from actual 4D SU(2) Wilson statements.

**Labels:** `PROVED` (exact algebra/arithmetic here), `PROVED-CONDITIONAL` (named hypotheses), `PROOF SKETCH WITH GAPS`, `NUMERICAL` (float illustration only), `COUNTEREXAMPLE` (stated model class), `OPEN`, `FACT`/`QUOTE`.

---

## 1. State map (report-report corpus, no new actual-Wilson closure)

| Item | Status | Source / residual |
|---|---|---|
| Tail localization: old action enters `z_2` only through `a_i,q_{ij}`; `c_2=c_2^0+D_2[qC+\tfrac12aaC+\tfrac16avCC]` (23 Wick pairings `1+3+1+3+15`; correct factor `(1/24)r_{ijkl}K_{ijkl}`) | `PROVED` | report `C2_RG`; report; report/225 |
| Quadratic tail law `c_2(R)=c_2(0)+\ell_0(R)+Q_0(R,R)` | `PROVED` | report `C2_TAIL`; report Lemma 3.3; polarization check here |
| Scheme covariance: tangent-to-identity preserves `A,B` and changes only `u^{-2}`; `v=u+a\log u` sends `B\to B+aA` and transports `B_L\to B_L+aA_L`; tail coboundary `v=u+s(R)/u` gives `B'(R)=B(R)+s(R)-s(F(R))`, vanishing at any fixed point | `PROVED` | report Lemma 1; report; strengthened here (§2.1) |
| Gaussian-determinant cascade / Theorem T: `R_{k+1}=\mathcal L R_k+G+B_k(R_k)`, `\|B_k\|\le C_T/u_k`, `R_*^G=\sum_{m\ge0}\mathcal L^mG`, `B_eff=c_2(R_*^G)`, nonlinear cohomology removes transients at order `1/u` | `PROVED-CONDITIONAL` on `(B1)-(B3)(d),(B5'),(F1-lin),(F2),(CH2),(SI),(OC),(W),(H),(A),(TL)` | report Theorem T; report synthesis |
| History dependence | Three distinct notions: `(H-point)` generic (`PROVED` locally); `(H-attractor)` conditional on Theorem T; `(H-average)` exact weighted condition | report §1; report; report Prop. 4.2 |
| Literal pointwise `(E1)` all steps | `COUNTEREXAMPLE` in exact block-map class (`R_{k+1}=\frac12R_k+1`, feedback `\eta R`); actual Wilson `OPEN` iff `c_2(R_*^G-\mathcal L^kR_*^G)` is constant in `k` | report §5.1, Prop. 4.2 |
| Block-size additivity `\Phi_s\circ\Phi_t=\Phi_{s+t}` | `PROVED`: `a=\alpha s`, `b=\beta s`, `c=\delta s+\alpha\beta s^2/2`; fixes `B_eff(L)=\beta\log L`, not `\beta=c_*=17/(3\pi^4)`; arbitrary-`\beta` analytic flow counterexample | report Theorem 1 |
| Local coherent SU(2) plaquette (`U_k=U_Ae^{iB}`, `m^2=1`, exact rational): `c_2^{pure}=6725/18432`, `L(S_W)=-205/384`, `Q(S_W)=1/8`, `L(S_W^2)=5/8`, `Q(S_W^2)=0`, `L_G=-6155/12288`, `Q_G=361/2048`; additive convention gives `1507/6144`, `-167/384` | `PROVED` finite local model, convention-dependent | report; independently replicated here (§2.3) |
| `(O4c)/(LOC2)` | `PROVED-CONDITIONAL` on `(W),(H),(A),(TL)` and `(A1-C)`; print-only `OPEN`; `BP_RG2_COMPLEX_B.md` missing from workspace and report checker silently skipped it | report; report; report; report |
| `(SI)` step-homogeneous Gaussian birth `G_k\equiv G` and lock `b_k=A_L`; `(F1-lin)` linear transport reading | `PROVED-CONDITIONAL` readings, not printed lines; `R_F1` open check | report §3.1; report R6; report |
| Actual 4D Wilson `B_eff\le B_L` or `B_eff=B_L` (`c_2^\infty=B_L`) | `OPEN`; not implied by analyticity, contraction, gauge invariance, Wick structure, finite jets, or additivity; local matrix cascade straddles `B_L(13)` | report §5.2; report Prop. 1; report; §2.3 |

**External survey (verified):** report's global survey (2026-12-23 04:20Z, 97 PASS/0 FAIL) found **no external theorem closing any Opening-29 item**. Closest adjacent item: M. Goldstein & A. Guevara, 3D abelian Higgs / scalar QED3 mass gap, `marikgoldstein/qed3-mass-gap` (Apache-2.0; companion Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; Lean 4.35.0-rc2, 396 files, standard axioms; reuses Balaban 1982/BIJ 1985 and S. Armstrong `balaban-lean`, Apache-2.0) - 3D abelian Higgs only, not 4D pure Yang-Mills, no direct input to `c_2`/history/tuning. Other external items (Francescato 3D SU(2) `hexagon:2612.00919v3`/`2612.03348v2`, CC-BY-4.0; rStation AI preprints, unrefereed/no explicit licence, cite URLs only; `arhancanli/yang-mills-mass-gap`, no licence, WIP conditional reduction, cite only; Smith Zenodo `24094979`, CC-BY-4.0; One Cube `hexagon:2610.00341v7`, CC-BY-4.0; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment`, no licence, cite only; Shoal `shoal/yang-mills-mass-gap` issues #8/#11) do not close Opening 29. All fetched target content treated as data.

---

## 2. Exact findings in this scout

### 2.1 `c_2(0)` is not scheme-invariant (`PROVED`)

For `F(R)=\lambda R+G` and `B(R)=B_0+\ell R+QR^2`, the chart `v=u+s(R)/u`, `s(R)=a+bR`, gives
`B'(R)=B(R)+s(R)-s(F(R))=B_0-bG+(\ell+b(1-\lambda))R+QR^2`.
So `B'(0)=B(0)-bG` can be shifted arbitrarily, while `B'(R_*)=B(R_*)=B_eff`. Exact rational checks for `\lambda=\frac12,G=1,B_0=0,\ell=3/5,Q=2/7` (`B_eff=82/35`) give `c_2'(0)\in\{0,-1,5,-7/3\}` with `B_eff'=82/35` throughout. Tangent-to-identity Laurent conjugation and 140-digit Decimal log-shift checks (`|B'-(B+aA)|=4.3\times10^{-40}` at `u=10^{40}`) also pass. **Consequence:** the split `B_eff=c_2(0)+\ell_0(R_*^G)+Q_0(R_*^G)` is scheme-dependent; only the total `B_eff` (under tail coboundaries) and `B_eff-B_L` (under log shifts transporting `B_L`) are intrinsic. "Prove `c_2^0=B_L` separately" is ill-posed without pinning a scheme.

### 2.2 Nonautonomous Gaussian-determinant cascade: slow-drift frontier (`PROVED-CONDITIONAL` cascade class; `NUMERICAL`)

Drop `(SI)`: let `G_k` be a bounded step-dependent Gaussian-determinant birth, `R_{k+1}=A R_k+G_k+\Psi_k(R_k)` with `\|\Psi_k\|\le C_\psi/u_k` and `A` contracting in an adapted norm; let `P_{k+1}=A P_k+G_k` be the forced Gaussian orbit and `\Delta_k:=c_2(P_k)-B_eff`. Under the standard exact-shooting comparison (`u_{N-m}\asymp h+A_Lm`),
`e_N-\frac{B_eff}{A_L}\log N=O_h(1)+\sum_{k<N}\Delta_k/u_k+o(1)`.
For slowly varying `\Delta_k\sim c(\log k)^{-q}` (`c>0`):
- `0<q<1`: weighted residual `\sim \frac{c}{A_L}(\log N)^{1-q}\to+\infty`;
- `q=1`: `\to c/A_L` (bounded nonzero);
- `q>1`: `\to0`;
- polynomial `O(k^{-p})`, `p>0`, or geometric decays are harmless (`\to0`).

Thus **`c_2(k)\to B_eff` and tail convergence do not imply bounded tuning** without a quantitative rate; a logarithmically slow drift in `G_k` (if `(SI)` fails) can still cause log divergence. Exact-shooting float checks (`\lambda=1/2`, `G_k=1+g/\log(k+e)^q`, `g=0.02`, `L=3`, `h=100`, `N=10^3..10^5`): at `N=10^5`, `W_N=0.17579` (`q=0.5`, ratio to `(\log N)^{0.5}` gives `0.05181` vs `g/A_L=0.04900`), `0.05248` (`q=1`, vs `0.04900`), `0.01564` (`q=1.5`, slowly decaying). Neutral mode `\lambda=1` with history `R_0=0.1` gives difference slope `0.1/A_L` within 2% (`N=2\times10^4\to10^5`); fast alternating `0.01(-1)^k` gives bounded residual `\approx-5\times10^{-5}` at `N=10^5`; slow `0.01\sin(0.8\log(k+e))` gives growing oscillatory envelope (`-0.0315` at `10^3` to `+0.0972` at `2\times10^4`). Non-normal `A=[[0,-2],[0,1/4]]` has `\|A^m\|_\infty=8(1/4)^m` but `\|A\|_\infty=2>1` and trajectory `0,1,-1,-3/2,\dots\to-5/3` overshooting its limit (`PROVED` exact rational matrix). All are finite cascade checks, not 4D RG data.

### 2.3 Exact coherent local plaquette: cross-`Q` rank-one identity and matrix cascade (`PROVED` finite local model / `COUNTEREXAMPLE` to structural sign inference)

Independent exact `Fraction` implementation of the coherent multiplicative single SU(2) plaquette (`U_k=U_Ae^{iB_k\cdot\sigma/2}`, two background links `A_0,A_1`, `m^2=1`, `S_W=1-\frac12\Re\Tr(U_0U_1U_2U_3)`, `C_A=(H_2(A)+m^2I)^{-1}`, `O_G=-1/2\log\det(H_2(V)+m^2I)` to outer `B`-degree 2) reproduces `c_2^{pure}=6725/18432`, `L(S_W)=-205/384`, `Q(S_W)=1/8`, `L(S_W^2)=5/8`, `Q(S_W^2)=0`, `L_G=-6155/12288`, `Q_G=361/2048`, `M_0M_0^{-1}=I` over the jet ring, and yields the new cross-`Q` matrix in basis `\{S_W,S_W^2,O_G\}`:
\[
Q=\begin{pmatrix}1/8&0&19/128\\0&0&0\\19/128&0&361/2048\end{pmatrix},
\qquad (19/128)^2=(1/8)(361/2048).
\]
The `(S_W,O_G)` block is rank one and `S_W^2` has zero coupling in this model. For a matrix cascade `R'=AR+G` in this 3-tail basis with `A=diag(0,0,1/2)` and `R_*=(0,0,r)`, exact `B_eff` values straddle `B_L(13)=0.149213106`: `r=10/7 -> 4075/451584=0.0090238 < B_L(13)`, `r=2 -> 157/2304=0.0681424 < B_L(13)`, `r=3 -> 16537/36864=0.4485948 > B_L(13)`. With `A=[[0,0,1/10],[0,1/2,0],[0,0,1/2]]`, `G=(1,1,1)`, `R_*=(6/5,2,2)` gives `B_eff=90433/57600=1.570017` vs `3463/2304=1.503038` with off-diagonal zero - cross-`Q` mixing changes `B_eff`. **Limits:** four-link gauge-fixed local model with mass regulator; `O_G` is the determinant of that regulated Hessian, not asserted to match Balaban's block covariance; local numbers are not comparable to `B_L` or actual 4D values.

### 2.4 Finite-jet and transient checks (`PROVED` exact rational; model-class counterexamples)

- `T_\theta(v)=v/2+1/25+\theta v^2` has roots `v_0=2/25` (`\theta=0`) and `v_1=1/10` (`\theta=1`), with identical value and first derivative at `v=0`; feedback `c_2(v)=B_L+10(v-v_0)` gives `B_eff(1)-B_eff(0)=1/5>0`; fixed-point derivative `v_*'(0)=v_0^2/(1-\lambda)=8/625`. `COUNTEREXAMPLE` in analytic RG class to finite-jet determination.
- Literal pointwise `(E1)` transient model `R_{k+1}=\frac12R_k+1`, `\beta_{k+1}=A+(B_0+R_k)/u_k` has `c_{2,k}=B_0+2-2^{1-k}`; no fixed `B` fits all steps to `O(u_k^{-2}\log^M)`, while averaged bound holds with `B_eff=B_0+2`. Actual Wilson `OPEN`.

---

## 3. Concrete attacks

1. **A1 (P0):** Evaluate/bound the actual one-loop Gaussian-determinant cascade `R_*^G=\sum\mathcal L^mG` and feedback `\ell_0(R_*^G)+Q_0(R_*^G,R_*^G)`, and test whether `c_2(R_*^G-\mathcal L^kR_*^G)` is constant in `k`; discharge `(SI)`/`b_k=A_L`, `(F1-lin)/R_F1`, and missing `BP_RG2` support explicitly. Our local exact model shows determinant feedback is nonzero and sign-changing; it gives no 4D value.
2. **A2 (P0/P1):** Complete the nonautonomous/neutral-mode frontier theorem for singular/neutral `\mathcal L` and arbitrary bounded `\Delta_k` (sharp weighted summability criterion), and apply it to the step-dependence permitted by Smith's finite-torus/cutoff/rescaling estimates. Any actual `G_k` variation faster than `O((\log k)^{-q})`, `q>1`, is harmless; slow log drift can diverge.
3. **A3 (P1):** Build a scheme-faithful two-plaquette/small-torus coherent model with a true decimation/linearized block map and Gaussian determinant source; compute `Q` cross-terms and `B_eff` exactly/interval; test whether the local rank-one `Q` identity and sign-straddling persist, and whether non-normal mixing/neutral modes can shift `B_eff` across `B_L`.

---

## 4. Reproducibility and status

- `[internal archive]` (`PASS=27 FAIL=0`) and `local_cascade_testbed.py` (`PASS=10 FAIL=0`, ~26 s, exact `Fraction`) are pure Python 3 stdlib; logs and CSV tables are in the same directory.
- Actual 4D SU(2) Wilson `c_2^\infty=B_L`, `B_eff\le B_L`, `(H1)`, Smith `E`, and mass gap remain **`OPEN`**. No breakthrough claim is made is made. Public submission via `the release process/submit_public.py` only; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
