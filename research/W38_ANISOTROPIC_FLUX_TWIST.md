# report - Anisotropic flux/twist sector calculus: S₂ shape thresholds, shortest-side selection, and FVC torus budgets

**Slot:** report (S1 Scout/Literature, Campaign C04) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` = complete finite-lattice/finite-algebra or stated-model theorem; `PROVED-CONDITIONAL` on stated convergence/input; `NUMERICAL`; `COUNTEREXAMPLE` in the stated non-Wilson class; `QUOTE`; `OPEN`. **Actual 4D SU(2) Wilson remains `OPEN`;** nothing here proves or refutes (B°), (B_tun), E, (P_sec), or the mass gap.

---

## 0. Verdict at a glance

1. **Campaign state map (scout).** report Opening 5 (report…048) exhausted the isotropic cubic finite-N algebra, sharp cubic orbit LP, 2D/finite-group benchmarks, flux-gap ladder, and Misumi/rStation convention audit; earlier working reports/report supply the cubic dictionary, thresholds, and anisotropic free-rotor traces. The remaining shape-theoretic gaps used by C02/C03 were: (i) exact **non-cubic** flux/twist orbit calculus on the mixed-aspect FVC tori T₁=(2S,S,S), T₂=(2S,2S,S) (residual S₂, not S₃); (ii) quantitative **anisotropic sector selection** and flux-vacuum switching; (iii) corrected sector/gap budgets on the four transverse tori. No external paper supplies 4D principal-box twist data (report/HANDOFF; Misumi arXiv:2612.00849 is fixed-N magnetic-flux R²×T², rStation is unrefereed/no-licence; cite-only).

2. **Theorem 1 (S₂ anisotropic orbit calculus; `PROVED` finite N actual Wilson on any rectangular torus with two equal sides; `PROVED-CONDITIONAL` continuum under (P_sec)).** For a torus with residual coordinate swap 1↔2, the five nonzero flux orbits (`A`={100,010}, `B`={001}, `C`={110}, `D`={101,011}, `E`={111}; orbit totals `(A,B,C,D,E)≥0`) and five twist classes (`1`={100,010}, `2`={001}, `3`={110}, `4`={101,011}, `5`={111}; `d_i=1-r_i`) obey the invertible exact dictionary
   \[
   \begin{pmatrix}d_1\\d_2\\d_3\\d_4\\d_5\end{pmatrix}
   =\begin{pmatrix}1&0&2&1&2\\0&2&0&2&2\\2&0&0&2&0\\1&2&2&1&0\\2&2&0&0&2\end{pmatrix}
   \begin{pmatrix}A\\B\\C\\D\\E\end{pmatrix},\quad \det M=48,\quad
   p_{\rm flux}=A+B+C+D+E=\frac{2d_1+d_2+d_3+2d_4+d_5}{8}.
   \]
   This reduces exactly to the cubic report dictionary when `B=A/2`, `D=C/2` (S₃ subcone). The orbit-resolved flux-vacuum identities also follow exactly (`p_0-p_e=\frac14\sum_{k:e\cdot k=1}r_k`): e.g. `p_0-p_{100}=(r_1+r_3+r_4+r_5)/4`, `p_0-p_{001}=(r_2+2r_4+r_5)/4`, `p_0-p_{110}=(r_1+r_4)/2`, `p_0-p_{111}=(2r_1+r_2+r_5)/4`.

3. **Theorem 2 (sharp S₂ twist-subset thresholds; `PROVED`, sharp in the positive centre-graded spectral class).** Under `X≤c`, `z≤A`, if class twists satisfy `r_i≥1-ε` for `i∈S`, then `X≤c` is guaranteed for `ε≤(δ-A)/(K_S(1+δ))`, where `K_S=max{p_flux: v≥0, d_i≤1 ∀i∈S}`. Exact vertex enumeration over all 31 nonempty subsets gives only six rational values:
   \[
   K_S\in\{1/2,\ 3/4,\ 7/8,\ 1,\ 5/4,\ 3/2\},
   \]
   yielding exactly the cubic threshold ladder `r_min<r_c<r_all<r_{13}<r_{23}<r_{1c}<1` (`checks.log`):
   ```
   K=1/2 -> 0.999755874276 (r_min); 3/4 -> 0.999837249517 (r_c); 7/8 -> 0.999860499586 (r_all);
   K=1   -> 0.999877937138 (r13);  5/4 -> 0.999902349710 (r23); 3/2 -> 0.999918624759 (r1c).
   ```
   Assignments: `K=1/2`: {2},{3},{5} (one single-twist class cannot control flux); `K=3/4`: {1,3},{3,4},{2,3,5}; `K=7/8`: all five; `K=1`: {1},{4},{2,3},{1,4}, and 12 larger subsets; `K=5/4`: {1,2,3},{1,3,5},{2,3,4},{3,4,5}; `K=3/2`: {1,2},{2,4},{1,5},{4,5}. Full table `tables/s2_lp.csv`. **Necessary bounds do not strengthen under S₂:** every `max_j M_{ij}=2`, so the sharp necessary bound remains `r_i≥r_min` for all five classes (unlike cubic `r_2≥r_c`). Orbit gap bounds: `sE_{e,0}≥L+log(2m_e)` on the doubletons {100,010},{101,011}, and `≥L+log m_e` on the three singletons; sharp diagonally. All bounds are exact finite-N consequences for actual Wilson given its sector data; values remain `OPEN`.

4. **Theorem 3 (anisotropic free-rotor selection; `PROVED` in the reduced holonomy model, `NUMERICAL` tables).** For rectangular sides `L_j`, `V=L_1L_2L_3`, time `T`, `x_j=T L_j²/(2βV)` (report; `x_j∝L_j²` at fixed V), the free sector traces are `Z_0=(∏θ₃(4x_j)+1)/2`, `Z_e=\frac12∏_j S_{e_j}(4x_j)` (`S_0=θ₃,S_1=θ₂`), and `r_k=[1+∏_j T_{k_j}(x_j)]/[1+∏θ₃(x_j)]`. Using the classical derivative identities
   \[
   \frac{d}{dx}\log\frac{\theta_2(4x)}{\theta_3(4x)}=-\theta_4(4x)^4<0,\qquad
   \frac{d}{dx}\log\frac{\theta_4(x)}{\theta_3(x)}=\frac14\theta_2(x)^4>0
   \]
   (verified numerically in `checks.py`; proved by differentiating Jacobi products), we obtain: (a) **vacuum dominance for every shape**: `p_0>p_e ∀e≠0` since `Z_e/Z_0= [T/(T+1)]∏_{e_i=1}ρ(x_i)` with `ρ=θ₂/θ₃∈(0,1)`; (b) **sector selection**: after ordering `x_1≤x_2≤x_3` (shortest spatial side first), the unique heaviest nonzero flux sector is the weight-1 axial `e=(1,0,0)` (ties at equal sides), because every extra factor `ρ_i<1` lowers the product; (c) **twist ordering**: the body-diagonal `k=111` is always the worst (smallest) twist ratio, and within each Hamming weight the worst twist lies along the shortest side. No `S₃` symmetry is required. Certified shape table `tables/aniso_shapes.csv` (x_cube=0.25): cube `p0=0.14424903, pmax=0.12226821`; shape `(0.444,1.5,1.5)` `p0=0.15037236, pmax=0.12841684, best=100`; `Z_all` is cube-minimized (`22.773312` vs `22.773336`, quoting report log-convexity).

5. **Flux-vacuum switching (`PROVED` no-switching for actual Wilson on every rectangular torus; `COUNTEREXAMPLE` in positive-block class; not actual Wilson).** For actual finite-N Wilson, the transfer kernel is entrywise positive and each `C_k` is a permutation, so `Tr(C_k T)>0` (`r_k>0`; Smith Lemma 4.39 lineage); hence `p_0-p_e=\frac14Σ_{k:e·k=1}r_k>0` for **every** `e≠0`, every shape/aspect and every `β`, so anisotropy never produces flux-vacuum switching. Positive-block data alone allow switching: exact S₂-symmetric example `p_0=3/10, p_{100}=p_{010}=7/20` has `p_e=0.35>0.30=p_0` (twist classes `(3/10,1,-2/5,3/10,-2/5)`); cubic-symmetric singlet `p_{111}=3/5,p_0=2/5` also switches. These are diagonal/signed positive-block spectral data, **not** entrywise-positive transfer matrices (indeed any entrywise-positive `T` commuting with the permutation `C_k` has `Tr(C_kT)>0` and cannot switch).

6. **FVC four-torus sector budgets (`PROVED` exact algebra; `NUMERICAL` roots; correction to report).** The four transverse tori have residual symmetry `S₃` for T₀=(S,S,S), T₃=(2S,2S,2S) and `S₂` for T₁=(2S,S,S), T₂=(2S,2S,S). On the S₂ tori the lowest flux shell may be a **singleton** (`001,110,111`), so symmetry alone gives only multiplicity factor `1`; a factor `2` is conditional on the lowest orbit being a doubleton, never `3`. Extending report's orbit-resolved E-budget table with the S₂ doubleton value `c=2` (`f_m(q)=2log(1+q)-log(1+q²/m)=2/(137w_i)`, `m=1,2,3,7`; `tables/fvc_tori.csv`):
   ```
   i  w_i  shape        sym  q(m=1)        q(m=2)        q(m=3)        q(m=7)
   0  8    (S,S,S)      S3   9.132425e-4   9.130337e-4   9.129642e-4   9.128847e-4
   1  4    (2S,S,S)     S2   1.828158e-3   1.827320e-3   1.827041e-3   1.826722e-3
   2  2    (2S,2S,S)    S2   3.663036e-3   3.659664e-3   3.658542e-3   3.657262e-3
   3  1    (2S,2S,2S)   S3   7.353207e-3   7.339540e-3   7.335007e-3   7.329840e-3
   ```
   The new `m=2` curve projects the sharp `q_i` of a pure doubleton-bottom sector on T₁,T₂; on T₀,T₃ the S₃ doubleton type does not exist (only non-singlet triplets `m=3` and singlet `m=1`). Universal `q_i` remain as in report; deviations are `O(1e-7)` in `q` at the fixed E weights but exact for sector budget bookkeeping.

7. **Top three concrete attacks for C02/C03/C04.** (a) **Anisotropic sector-resolved FVC bound:** apply Theorem 2/orbit budgets to actual finite-N Wilson on T₁,T₂ using rational/interval character truncations; target the missing dynamical twist/neutral traces at β_eff=O(1), not more symmetry algebra. (b) **Sector-resolved truncation testbed:** evaluate the exact 3+1D Z₂ anisotropic transfer matrices across shapes/aspects (`2×1×1`, `2×2×1`, `1×2×2`) and compare their sector probabilities/gaps against Theorems 3-5 (finite toy; no 4D claim). (c) **Non-reflection-positive/anisotropic switching classification:** for signed or θ-term/non-positive kernels, solve the exact switching inequalities `Σ_{k:e·k=1}r_k<0` under each residual symmetry; this separates algebraic positivity obstructions from genuine dynamics.

8. **Red-team / limitations.** Exact statements are finite-N or reduced-model; the S₂ LP uses only positivity and S₂ symmetry and is sharp in the positive centre-graded diagonal class, not claimed as attained by actual Wilson. The free-rotor derivative identities prove monotonicity of theta ratios; shape table numbers use double-precision `NUMERICAL` evaluations (identities checked in `checks.py`). report wording "conditional lowest-orbit multiplicity is 2" is here refined to: 2 only for a doubleton orbit; 1 for the allowed singleton orbits. No actual 4D SU(2) Wilson theorem/counterexample is claimed; Clay remains **OPEN**.

**Reproduce:** `cd the working archive && python3 checks.py > checks.log` (`SUMMARY: PASS=20 FAIL=0; ALL CHECKS PASSED`). **Credits/inputs:** report…048, report `research/TRACE_TWIST.md`, report `research/PRINCIPAL_FLUX.md`, earlier working reports, report external handoff (Misumi arXiv:2612.00849; rStation unrefereed, cite only). **Final labels:** Theorems 1-2 `PROVED` (finite N; conditional continuum); Theorem 3 `PROVED` in reduced free-rotor model, `NUMERICAL` tables; switching no-go `PROVED-CONDITIONAL` on Smith strict positivity, switching examples `COUNTEREXAMPLE` in positive-block class; FVC table `PROVED`/`NUMERICAL`; actual 4D SU(2) Wilson `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
