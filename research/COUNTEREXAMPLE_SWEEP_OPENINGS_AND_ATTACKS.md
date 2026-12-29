# Opening Map and Top-Five Concrete Attacks on Yang-Mills Bridge Lemmas

## Summary

A line-locked sweep of the newest wave-37/38/39 reports and external literature handoff openings maps post-snapshot counterexample and obstruction material onto named Yang-Mills bridge lemmas. The highest-value finding is a live status conflict over the sign-character block-averaging bound: a late wave-39 report proves `BP_loc(n', 1-m^4)` (`15/16` at `m=1/2`) by an averaged cube-counting argument, while the current wave-51 status dossier still treats the sign-character quotient between `1-m^2` and `1-m^4` as open. An independent pure-stdlib audit (cube-count identities, exhaustive Lemma 3.1 inequality over all 4095 subsets of a 12-link configuration plus 120 random supports, and exact case-split algebra) finds no counterexample; the repaired finite-group layered-model theorem is retained and the stale status entry is flagged for correction. Actual 4D SU(2) Wilson targets remain open.

## Top-five concrete attacks (exact credits, kill tests)

### 1. Adjudicate the repaired `BP_loc(n', 15/16)` theorem vs the current withdrawn/open status (finite-group layered sign-character model)

- **Opening:** a late December 23 wave-39 report restores `BP_loc(n', 1-m^4)` for local real mean-zero functions in the full-support layered sign-character model (`b=2^k>=2`, `n0>=2`, even `L0>=2n0+4`, `M=bL0`, `n'=bn0`, `0<m<1`); at `m=1/2` the rate is `15/16`, and the separator `E+FVC+(H1)+RP+BP_loc(n',15/16) =/=> (H2)_diag` is restored. The current wave-51 status dossier still says the sign-character quotient between `1-m^2` and `1-m^4` is open and cites `15/16` only as an SU(2) boundary limit.
- **Independent check:** cube counts on `(Z_M)^4` for `(M,n')=(6,2),(8,2),(12,4)` give `n'^4`, `(2n'-1)n'^3`, and `n'^3`; Lemma 3.1 (`count(A) - m^2 match_1(A) - m^4 match_{>=2}(A) >= (1-m^4)n'^4`) passes 4215 supports for `m in {1/10,1/4,1/2,3/4,9/10,99/100}` with zero violations; the extremal single-segment bound and case-2 algebra pass. The old per-cube counterexample (`m^2 rho_2=1/10>1/16=m^4` at `m=1/2`, `K=2`, `rho_2=2/5`) refutes the old per-cube proof, not the averaged theorem.
- **Kill/retain:** retain the repaired finite-model theorem pending line-by-line integration; correct the stale withdrawn/open status for the sign-character model; actual-Wilson `BP_loc` remains open. The separate operator-norm erratum for the `m^2 beta_{n'}^2` bound is unaffected.

### 2. Single-plaquette local-minimum obstruction and Weitzenböck identities for curvature/principal-box witnesses

- **Credit:** Brandon Yates, *When the trace of one SU(2) plaquette forces negative curvature of the Wilson action*, Zenodo DOI `10.5281/zenodo.25558363`; *The Hessian of the Wilson action as a covariant lattice Laplacian*, DOI `10.5281/zenodo.25564836`; *An exact Weitzenböck identity for the Hessian of the SU(2) Wilson action*, DOI `10.5281/zenodo.25561414`. All CC-BY-4.0, posted 22-23 December 2026, unrefereed/AI-assisted; independent finite-difference replay agrees to worst error `5.9e-6`.
- **Attack:** in 4D, `P_p=-I` is a nondegenerate strict local minimum of the Wilson action in its four-link fibre, with Hessian eigenvalues `beta` on 3 directions and `5beta` on 9 (`>= beta(2d-7)`). The forced-positive count never triggers for `d>=4` (`sqrt(4d-5)-(2d-3) = sqrt11-5 = -1.683... < -1`; d=3 gives `sqrt7-3=-0.354...`). Use the exact split `Hess S[X,X] = sum_p kappa_p - G_bal + sum_x |D^*X|^2 - B`, `0<=B<=J`, so `D^*X=0` gives `Hess S[X,X] >= -G_bal-J`; 4D constants `240 J`, `sqrt480=21.9089 max delta`, `24`.
- **Kill criterion:** any 4D proof asserting a single high-deviation plaquette forces negative curvature or instability is invalid; negative-curvature witnesses must be multi-plaquette/global. External theorems remain claimed/unrefereed; the finite-dimensional local-min replay is proved.

### 3. Log-Sobolev/Poincaré thresholds: gauge-invariant `beta<3/16` vs all-function `1/8`

- **Credit:** Brandon Yates, *A local identity for the Hessian of gauge-invariant functions and log-Sobolev inequalities in lattice gauge theory*, Zenodo DOI `10.5281/zenodo.25556022` (CC-BY-4.0, unrefereed/AI-assisted). The paper credits Shen-Zhu-Zhu (`1/12` all functions), rStation #2 (`1/8` all functions), Sakib (`195/1792` invariant), rStation #11 (`9/56` invariant).
- **Attack:** `rho = 2 + 4/d - 4d beta`; in 4D for gauge-invariant functions `rho = 3 - 16 beta > 0` iff `beta<3/16=0.1875`; without gauge invariance `rho_0=2-16 beta` gives only `beta<1/8`; strict order `3/16 > 9/56 > 1/8 > 195/1792 > 1/12`. Audit every LSI, Poincaré, spectral-gap or Bakry-Émery bridge for test-function class and threshold; flag non-invariant functions passed to gauge-invariant LSI and any use at `beta~1` or beyond the strong-coupling range.
- **Kill criterion:** stale invariant thresholds (`9/56`, `1/8`, `1/12`) must be updated to `3/16`; any claim applying these bounds beyond `beta<3/16` (invariant) or `beta<1/8` (all) is killed unless explicitly restricted. External theorem claimed; exact arithmetic proved.

### 4. Sharper two-live-link maximal-correlation bound `rho^2 <= beta/(1+beta)`

- **Credit:** Brandon Yates, *A sharper maximal-correlation bound for two live links in a Wilson plaquette*, Zenodo DOI `10.5281/zenodo.25558250` (CC-BY-4.0, unrefereed/AI-assisted; paper dated 20 December 2026). Endpoint checks: `I2/I1=0.240194` at `beta=1`, `0.854185` at `beta=10`, small-`beta` slope `1/4`.
- **Attack:** for two live unit quaternions with density `exp(beta X.OY + alpha.X + gamma.Y)` (orthogonal `O`, arbitrary fields, `beta>=0`), `rho^2 <= beta/(1+beta)`, strictly improving the older `2beta/(1+2beta)` for every `beta>0` (`1/2` vs `2/3` at `beta=1`). Recompute every two-link/fibre-margin/seam/weighted-forcing bridge constant calibrated to the old bound.
- **Kill criterion:** bounds using `2beta/(1+2beta)` are strictly improvable; a claimed two-link correlation lower bound above `beta/(1+beta)` is killed at the plaquette level. Per-plaquette conditional theorem claimed; does not close actual-Wilson coherence.

### 5. Centre-sensitive `q=8` slack: SO(3)/adjoint response-(S) counterexample and GF(2) sector count

- **Credit:** `arhancanli/yang-mills-mass-gap` at commit `f81981ce12` (23 December 2026; no licence file, cite-only), `leads/referee_s/REPORT.md` and `count.py/log` (self-labelled not refereed); exact GF(2) counts independently replayed by wave-38 auditors (11/11 and 8/8 pass). The physical plateau is a model statement, not an actual-Wilson counterexample.
- **Attack:** over the orthogonal weight `exp(b chi_1(U_p))` (SO(3)/adjoint), the response bound `(S)` fails and the topological sector count is `log 8`. The exact GF(2) identity `2k_1-k_2 = C(d,2)+1-d = (d-1)(d-2)/2` bits gives `0,1,3,6` for `d=2,3,4,5`, i.e. `log2 8` in 4D. Check every sector/twist/box/response bridge for centre-blind assumptions; insert `q=8` slack in sector budgets and demand explicit centre sensitivity for fundamental SU(2) Wilson.
- **Kill criterion:** any lemma invoking response `(S)` without centre sensitivity is killed by the SO(3)/adjoint counterexample; centre-blind sector counts get `q=8` slack.

## Secondary openings (verified constants)

- A wave-39 chief-referee report corrects stale C09-C12 constants: the degree-2 support count `6*5^(n-1)` is false (actual `6,105,2282,53928` vs `6,30,150,750` for `n=1..4`); the moving-CFN constant is `C_v=478/675 < 317/100`; the two-scale reciprocal term is `4|B|(K+Delta)`, not `2|B|(K+Delta)`; the `B_eff-B_L` residual vanishes iff the single scalar `delta_0+delta_fb=0`; C10 SU(2) normalization slips and `M=20` vs `M=32` currency are flagged.
- A wave-39 external audit records the finite-tori proof repository at commit `6cc48089cedaf719cde2911d0058bbf42b922460` (MIT) as statically clean (34 checks) but conditional only: the orbit bound is open above `beta_W=0.3626`, and the mass gap is proved only from that analytic hypothesis; README theorem counts are stale.
- A line-locked audit of the certified SU(3) plaquette bounds (Zenodo 25530047 v10 hand proofs, 48 checks, no gap found) leaves conditional certificate jobs un-replayed; the exact upper endpoint fraction `30683688675093134693969/42501298345826806923264` equals `0.721947090308...`, correcting the printed decimal `0.721948...`.
- Exact finite-subgroup/legal-torus testbeds exclude several candidate mechanisms for an action-2 critical value on legal `L>=8` tori (2D lift factor `L^2=64`, action `2->128`; central minimum action `12`); the general noncentral/complex legal-torus membership remains open.

## Reproducibility and scope

All 28 checks are pure Python 3 standard-library exact rational/integer arithmetic (cube enumeration, long division, exact fractions). External theorems are unrefereed claims except where explicitly replayed; finite-group, layered-pure-link, finite-dimensional and model-class results are not promoted to actual 4D SU(2) Wilson theorems. Actual 4D SU(2) Wilson existence, mass gap and all bridge targets remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
