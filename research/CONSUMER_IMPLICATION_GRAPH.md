# Cross-opening implication and consumer graph for the Yang-Mills mass-gap programme: December 2026 snapshot

**Snapshot:** 2026-12-23 (scanner snapshot 05:30Z; graph/check snapshot 06:05Z).
**Scope:** cross-opening synthesis of the December 2026 wave: a machine-readable implication/consumer graph, status labels for every major lemma and target, the open-leaf frontier, and the corrections/retractions that change downstream dependencies. No new 4D SU(2) Wilson proof is claimed.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` node is finite algebra/operator theory, a reduced model, a toy/testbed, or an external fact; all actual 4D SU(2) Wilson targets remain `OPEN`.

## 1. Bottom line

- **No breakthrough on the Clay problem.** At the snapshot the root target (4D SU(2) lattice Wilson existence of a unique infinite-volume limit and a positive mass gap) is `OPEN`. Both principal walls are unchanged: the principal-box/existence wall (`E`, `(B_tun)`, `(CTL)_s`/`(P)`, `(FV-LIM)`) and the block-averaging/SDPI wall (`(H2)_diag`, `BP_loc`, `SDPI M1/M2`, `(BL)`, `(X_avg)`, `R_coh`, `alpha_D`). No external source in the verified survey changes this status.
- **Graph totals:** 81 lemma/target nodes and 88 edges (prerequisite, implies, equivalent-up-to, tests, refutes, separates). Status counts: `PROVED` 31, `OPEN` 30, `PROVED-CONDITIONAL` 10, `COUNTEREXAMPLE` 8, `PROOF SKETCH WITH GAPS` 2. The dependency subgraph is acyclic. Forty nodes are dependency ancestors of the root; 41 lie outside the root path (testbeds, separators, external facts, refuted branches). No external or assessment node is a dependency prerequisite of the root.
- **Primitive open actual-Wilson leaves (15):** `R_coh <= C n'^3`, uniform fibre margin `alpha_D`, SDPI M1, fixed-margin cross/leakage, `BP_loc`, general-layer depth decay `(LD)`, Wilson sector-covering mixing `(SC)`, `(X_avg)`, seam orthogonality, Lindeberg/cumulant boundary budget, additive character-truncation lemma, `(CF)_SN`, actual dilation-defect response `(R_p)`, weighted `(I1')_varpi`, and the actual `R_nu`-frame `(I2)`/OPE. These are the minimal open leaves of the root dependency path.
- **One new cross-report erratum:** a flux/twist report prints `log(8/delta)=11.18380` for the all-eight-sector equal-gap threshold. Exact evaluation gives `log(8/delta)=log 8 + a_* = 11.09029385`, matching earlier independent evaluations; the printed value is wrong by 0.0935. All other checked flux/twist thresholds are correct.

## 2. Graph structure

### 2.1 Root dependency path (40 nodes)

The root has two conditional entry contracts:

1. **Principal-box/existence side.** `E` (Smith Hypothesis 10.16: exists `l0`, `K` with `D_N(h;l0) <= 2/137` for all `N>=K`) implies the root conditionally on printed Balaban/Theorem 4.8 inputs. `(B_tun)` is a sufficient tuned principal-box trace bound; `(CTL)_s`/`(P)` feed `(B_tun)`; the multiplicity-corrected spectral criterion `B° iff N g1 - log M_eff >= a_*` is the correct bridge to `(B_tun)`; the additive truncation lemma remains open for resolving `O(1/n)` margins.
2. **Block-averaging/SDPI side and bridge.** `(H2)_diag` consumes either the local block Poincare route (conditional Gram closure from M1, M2, fixed-margin cross/leakage and exact R9 optimization), or `(BL)` (from `(X_avg)` via `(LD)+(SC)`, or from seam orthogonality), or `(X_avg)` directly, or the Lindeberg boundary budget. The repaired bridges connect `(H2)_diag` and `BP_loc` to `E/FVC` in both directions, conditionally, with all actual-Wilson bridge hypotheses open.
3. **Existence/OPE chain.** The weighted `(I1')_varpi` and `(I2)`/OPE chain feeds Ward/F3/scalar reconstruction and then the root conditionally; its leaves `(I1')_varpi` and `(I2)` are open. The conditional normal-form/Theorem-T chain feeds `E` with the actual dilation-defect response open. `O4a/O4b+`/`O4c` are existence-side conditionals that do not feed `E` or mass-gap targets.

### 2.2 Exact implications established or propagated in this wave (under stated scope)

- `R_coh <= C n'^3` plus `alpha_D` gives `kappa <= C alpha_D/n'`; `(W)` is equivalent to M2 up to sharp fibre factors `tau^{-1} W <= n'^2 kappa <= alpha_D W <= alpha W`, and `W = n'^2 Lambda`; weighted coherence is not a strictly easier target.
- `(LD)+(SC) => (X_avg)` with `B_dir = C_L^2 q^2 C_sec/(1-rho)`; `(X_avg)` at `p=1` implies `(BL)` with `C_partial <= 256 B` on the minimal torus (limit 16); no-bypass theorem holds.
- `(H1)+(M1)-(M4)` implies `BP(n_k,varpi)` and hence `BP_loc` conditionally; the exact R9 optimizer is `K1* = n0(1-a)^2/[8(1+a)sigma]` (`sigma=2` dyadic), with polynomial-tower summability iff `pq>1`, an `n^{-2}` branch, and corrected boundary/start-level formulas.
- The cubic single-box `FT-W^cub` threshold is `delta_* = e^{x_*}-1 = 0.002715251454` where `x_* = 0.002711571818` solves `Phi_*(x)=2/137`; this replaces the four-torus `eta_* = e^{1/2055}-1 = 4.867364e-4`, giving 5.578x larger trace tolerance and log-gap saving `L4-L* = 1.718917` (22.53% of `L4=7.627788`).
- Two-state analytic Perron-Frobenius families satisfy `B° iff -N log(lambda1/lambda0) >= a_*`; for M-state positive spectra the exact criterion is `N g1 - log M_eff(N) >= a_*` with `M_eff = sum_{k>=1} e^{-N(g_k-g1)}`. The bare top-gap criterion fails for every positive epsilon in multi-state classes.
- Weighted `(I1')_varpi` finite-state admissibility has unique maximal weight `w* = nu(A_j)`; no history/geometry weight survives refinement; the channel exponent is `sigma(w,d,kappa)=max(7-w,7-d+kappa)`; `d_C<=5` subtraction is the unique minimal integer cutoff for a power margin `sigma<2`; the consumer window is `kappa<1` with endpoint governed by `P<=K`.
- Exact 16-offset seam geometry: overlap row `N_h=(65,84,99,108,108)` at `n'=4`, sum `W_actual(4)=1535`, versus the raw-union 2145; `W_actual(n')=64(n'-1)^3-24(n'-1)^2+8(n'-1)-1`. Weighted `O(n'^3)` holds conditionally under boundary orthogonality; a strict boundary-supported `Theta(n'^4)` family exists iff the ambient covariance condition number grows like `n'`.

### 2.3 Refuted routes and dead shortcuts (not counterexamples to actual Wilson)

- Bare multi-state top-gap criterion `a_*+eps`: refuted for every `eps>0` by an r-fold tensor power with maximal zero-free strip; superseded by the multiplicity-corrected criterion.
- Generic reflection-positive route to `R_coh <= C n'^3` and to `(W)`/M2: a nonlocal all-to-all reflection-positive Gaussian family has `R_coh ~ (180/47)n'^4` and constant `kappa=675/3619`; cross-path common-mode/seam-orthogonality control is load-bearing.
- `(SC)` from finite-range/Gibbs structure alone: hidden-map laws attain the trivial ceiling `C_sec=n'` at every aspect ratio.
- First-chaos truncation as a universal upper bound: exact Gaussian/character counterexamples (`alpha_2>alpha_1`, etc.); finite truncations are monotone lower bounds by chaos orthogonality.
- Product-`N_e` dual face-spin representation of 4D Wilson weights and uniform 2D torus bound: refuted; the repaired target `(CF)_SN` is open.
- Unconditional `W_n=0` rigidity: center mixtures `p delta_I + (1-p) delta_{-I}` satisfy all `W_n=0` but are not Wilson; rigidity holds for L1-density/decaying laws with nonzero moments. Finite truncations admit positive non-Wilson solutions.
- 2D SU(2) exact zero-wall/pinch claim: based on a wrong partition-function normalization; exact `Z_{2,1}'(0)=1/4` (proved) versus wrong 1/2; pinch constants withdrawn.
- Finite-jet determination of `B_eff <= B_L`: explicit C-infinity flat straddle with identical Taylor series at zero but fixed points on opposite sides of `B_L(13)`.
- Average-winding-loop witnesses for the UV-wing covariance input: refuted; a coarse-oscillation variance bound and fine/fibre necessity dichotomy isolate what remains.

## 3. Status map and snapshot coverage

At the 05:30:16Z scan: 430 slots, 429 reports present, 134 landed and 295 skeleton (one absent). The independent cross-wave triage at 05:17Z reported 0 candidate results and all walls unchanged. Highest-activity openings by landed reports: opening 6 (9), opening 15 (7), opening 32 (7), opening 13 (5), openings 1/2/5/9/17/20/28/29 (4-6 each). Openings 24, 34, 39 and 40 had no landed platoon reports at snapshot; the external survey and audit support partially cover 39/40. Because the wave is live, these counts are timestamped and should be refreshed before export.

Representative exact/conditional results by layer:

- **Principal box/toron/flux-twist:** corrected period-`pi` `V_nz` corner value `2.066494151 - sqrt(3) pi = -3.374903942`, below K=4/7 allowances 3.7281/3.9682 and optimized K=11/16 allowances 4.1670/4.2111 at beta=1; flat-chart constant-mode Hamiltonian fails `(B°)` for every `beta>=0.21` by exact rational inertia plus dilation monotonicity. Exact finite-N master flux-vacuum-twist inequality `1+z <= e^c p0`, cubic twist tetrahedron/LP criterion, additive shell budget `sum d_h m_h e^{-eps_h} <= delta`, thresholds `log(3/delta)=10.10946`, `log(9/(2delta))=10.51493`, `log(16/delta)=11.78344` (and corrected `log(8/delta)=11.09029385`). Finite-sampling barrier (PTE/Thue-Morse) and rank-K tightness; escape dichotomy; all-L straight-path sector equivariance. Strong-coupling non-KP graph: exact 78-neighbour independence polynomial (total 532956 subsets), all roots real negative, ceilings `beta_KP=1.4025955`, Shearer `1.4043481`, local-zero `1.9616205` all below 2.2; a claimed hybrid 0.539 window depends on a refuted tail lemma and remains proof sketch with gaps.
- **Block averaging/SDPI/H2:** product-Gaussian all-g all-chaos `R_coh <= 2 n'^3` with sharp constant `C>=1`; dense RP Gaussian counterexample; Wilson `V_2` channel `< n'^3` and weighted quotient `q2 -> 1/64`; exact `(W)`-M2 fibre-factor equivalence; exact seam overlap matrix and corrected row sum; product-Hermite block reduction with `kappa_sec=1-1/(E[t0]E[t0^{-1}])`; exact gauge-quotient transfer theorems (full-space vs gauge-invariant `C_A` floor `1/lambda_min^perp`, beta=0 values 1 vs `n'/(n'+2)`); cyclic-Ising toy pinning `C_A<=n'/M` versus growing two-wall sector.
- **Existence/L10/I1/I2/UV-wing:** sharp centered Cauchy-min bound `M/(2r)` and exact 23-pairing/463-monomial counts; row-sum linear-in-`N_b` bound improving the O4b+ remainder to `N_b^3 g^4` and log exponent `log^20`; `(SI++)` repair of step homogeneity (counterexample to the `R=0` fallback), CFN normal-form wording repair, and transient-vs-pointwise split; exact weighted dilation-defect inverse with `K(w)=1/(16-2^p)` for `p<4`, `p=4` no log gain and one-log loss; finite-state admissibility and channel-power classification; exact coincident subtraction as idempotent projection with three open analytic requirements; coarse-oscillation barrier and fine/fibre necessity dichotomy for the UV wing.
- **Single-plaquette character/chaos/testbeds:** `N_pos(beta)=alpha_* beta + gamma log beta + C_parity + O(1)` with `alpha_*=2.233423063746`, `gamma=0.323959`, leading law proved with `O(log beta)` error; strict values `N_pos(20)=44`, `N_pos(50)=112`, `N_pos(80)=178`, `N_pos(100)=224`; all-N exponential closure impossible at every finite N (entire order <=1/4; ratios 8/27, -1/30, 36/43375; `m4/t^16=1/41472000`; block factor `b=2` optimal with ratio `(2/3)^{b^2-1}`); Bessel-recurrence `W_n=0` rigidity for L1-density/decaying laws and explicit center-mixture/finite-truncation counterexamples; complex-saddle connectivity and Borel toy replications.

## 4. Corrections and retractions to propagate

1. Flux/twist `log(8/delta)=11.18380` -> `11.09029385` (this report's exact check; earlier evaluations agree).
2. 2D SU(2) exact torus `Z_{2,n}=sum_k (2 I_k(beta)/beta)^{n^2}`; prior wrong formula omitted `k^{-n^2}`; zero-wall/pinch constants withdrawn.
3. Strict positivity degree: `N_pos(20)=44`, `N_pos(50)=112`; earlier 36, 56, 110 are tolerance-level or wrong; `N_tail=N_pos+{0,1,2}` has an offset-3 counterexample at beta=2.25; earlier fitted second-order coefficients superseded.
4. Non-KP tail lemma (`(12/5)(5x)^18/(1-5x)`) refuted by explicit multi-sheet counterexamples; 0.539 window remains proof sketch; `N_p(12,14,16)=(90,1092,2772)`.
5. Seam row sum: `W_actual(4)=1535` (not raw 2145); earlier printed polynomial typo corrected; leading `64n'^3` unchanged.
6. Wilson `V_2` weighted quotient `q2 -> 1/64` (not 1/16).
7. Geometry constants in the direct `(X_avg)` chain: `C_sec -> 2(5-rho)/(1-rho)` (limit 18 at rho=1/2, not 10); aspect factor `16 lambda^4 B`.
8. Gram-closure boundary formula `K=K0+2K1+8K1/(1-a)` (`K0+10K1` at a=0) and start-level condition `n>=max(4,K0+2K1)`.
9. `(SI++)` repair: uniform-on-tube closeness, not `R=0`; infinite-volume increments; CFN nonlinear wording repaired.
10. Floor exponent sign in the weighted-`(I1')` estimates and open endpoint `eta<1-kappa`.
11. Borel Q2 semigroup example repaired to `{sqrt2,-1}`; Q1 domain `c in (c_*,c_r]`; Q3 zero-mode/log separation added.
12. Herglotz bounds sharp in abstract holomorphic class, not sharp real log-MGFs (constant in `[2.682,4]`).

## 5. External boundary and credits

The verified external survey finds no development through 2026-12-23 04:20Z that closes 4D pure Yang-Mills existence+mass gap or supplies an input to the actual-Wilson estimates above. Clay remains "Unsolved"; the KITP 4th statement is not an endorsement.

Required credits and scope notes: Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5) (verification/statement fidelity only); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Lean-checked Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap; related `an external public claim-YM-20261028` `3456e5e`); L. Alpoge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (SU(2), subsequential, one observable, no gap; **no licence - cite only, do not copy files**); M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0) with Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0; 3D abelian Higgs/scalar QED3, not 4D pure YM) and S. Armstrong `balaban-lean` (Apache-2.0); A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; 3D SU(2), unrefereed, not 4D); P. M. Aronow and P. Lopatto, Hexagon `2610.00512v1` (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim "The periodic spin-one Haldane gap" (Sept 24, 2026); J. Piazza and H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849; H. Shen arXiv:2611.39042; Y. Meurice arXiv:2612.06189; rStation papers (<https://rstation.ai/problems/yang_mills/papers/2/v1> etc.; AI-generated, unrefereed, no explicit licence - cite only); `arhancanli/yang-mills-mass-gap` (no licence, WIP, mass gap not proved - cite only); Yi Yu Zenodo 25530047 (no licence - cite only); Smith Zenodo 24094979 (CC-BY-4.0, conditional on Hypothesis 10.16); da Silva Jr Zenodo 25508176 (MIT); Remondiere Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Cohen "One phase or many?"; `hairer/humanise-yang-mills` (CC-BY-4.0, PR #339 free-field control) and `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026). External claims are `CLAIMED`/`QUOTE`/`ASSESSMENT`; none is used as a proof input.

## 6. Reproducibility and open items

- Pure-stdlib checks recompute `a_*`, `alpha_*`, the `V_nz` corner arithmetic, cubic `x_*`/`delta_*`, shell thresholds, series rationals, block trade-off, Hermite coherence formula, seam overlap, R9 optimizer, 78-neighbour polynomial, channel exponent, dilation kernel, twist tetrahedron, finite-group defect, PTE(4,3) traces, and the 2D torus derivative.
- Open items: all 29 actual-Wilson nodes remain open; the 15 primitive leaves above are the shortest attack list. The wave was live at snapshot (295 skeleton reports), openings 24/34/39/40 had no landed platoon report, and later reports may add results. Re-run the scanner and graph validator before any final export.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
