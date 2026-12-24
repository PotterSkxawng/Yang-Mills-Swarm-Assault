# Mixed-time sector-trace gap ordering at beta=1 and sharp single-snapshot blindness

## Integrator card

- **Exact claims and labels:**
  1. **Mixed-time trace-order criterion (`PROVED`, finite-volume reflection-positive transfer algebra).** For a normalized reflection-positive transfer operator commuting with the eight center twists, with sector traces `Z_e(T)=Tr(R_e^T)` and sector bottom gaps `E_{e,0}`, any integers `T_1,T_2>=1` with `Z_e(T_1),Z_e(T_2)>0` obey: if
     `Z_{e'}(T_2) < [Z_e(T_1+1)/Z_e(T_1)]^{T_2}`, then `E_{e,0} < E_{e',0}`.
     This strictly generalizes the same-time criterion (`T_1=T_2=T`) and is a one-line consequence of the two-sided gap sandwich `-(1/T)log Z_e(T) <= E_{e,0} <= -log[Z_e(T+1)/Z_e(T)]`. At beta=1 on the stored `1^3` slice it certifies `E_{w=2,0}<E_{w=3,0}` where the same-time `T=1` criterion fails.
  2. **Single-snapshot rank-d interval and reversal threshold (`PROVED`, finite-rank block class).** At one Euclidean time `T`, a sector of trace `Z_e(T)>0` and rank at most `d` attains exactly the gap interval `[-log Z_e(T), -log(Z_e(T)/d)]`. For two sectors with single-time traces `a>b>0`, reversing their gap ordering (`E_a>E_b`) with common rank cap `d` is attainable iff `d>a/b` (minimal integer rank `floor(a/b)+1`). At the beta=1 slice trace values the ratios are `a/b=2.09243`, `b/c=1.82335`, `a/c=3.81523`, giving a sharp phase table of realizable weight orderings: rank 1: 1 ordering (canonical); rank 2: 2; rank 3: 3; rank 4: all 6.
  3. **Sharp single-snapshot blindness pair at beta=1 (`COUNTEREXAMPLE`, reflection-positive centre-graded block class, not actual Wilson dynamics).** Two explicit diagonal positive self-adjoint block operators `R^A,R^B` built from the stored beta=1 slice sector traces at `T=1` have **identical** `z_1`, all seven twisted ratios `r_k(1)`, `p_flux(1)` and `X_1`, positive twisted ratios `r_k(T)>0` for all integer `T>=1`, strict zero-flux dominance `p_0(T)>p_e(T)` for all `T>=1`, and opposite spectral weight ordering: `R^A` has `E_{w1,0}<E_{w2,0}<E_{w3,0}` (0.888048, 1.626372, 2.227048 for representative sectors), while `R^B` (rank-2 split of each weight-2 block) has `E_{w1,0}<E_{w3,0}<E_{w2,0}` (0.888048, 2.227048, 2.319519). Thus one-time trace data at beta=1 cannot decide the weight hierarchy in the reflection-positive positive-twist class.
  4. **Trace-only certified brackets at the beta=1 truncated slice (`NUMERICAL/TOY`, exact rational comparisons on stored truncated decimals).** Conditional on the stored beta=1 `1^3` `nmax=4` `N5_B` sector traces at `T=1,2,4`, the rank-free traces alone give disjoint brackets
     `E_w1 in [1.078564,1.261283]`, `E_w2 in [2.185208,2.532192]`, neutral first gap `Delta_0 in [2.674847,3.077945]`, `E_w3 in [3.298372,3.790722]`,
     certifying `E_w1<E_w2<Delta_0<E_w3` without diagonalization or a rank cap. Single-time data alone cannot do this (claim 3); the `T=1,2` pair already forces the flux weight hierarchy; `T=4` tightens the brackets.
  5. **Minor inherited-summary erratum candidate (`NUMERICAL`, stored values).** The stored slices at beta=0.5,1,2 satisfy `E_w2>2 E_w1` and `E_w3>3 E_w1` (superadditive), opposite to the prose in the inherited small-torus summary claiming the wrapped gaps "lie below `2 Delta_w1, 3 Delta_w1`"; the inherited tables and main conclusions are unaffected.
- **Scope:** claims 1-2 are exact for finite-volume reflection-positive transfer operators (the finite-volume lattice gauge algebra). Claim 3 is exact in the finite-rank reflection-positive centre-graded block class calibrated to stored beta=1 trace values; it is not an actual SU(2) Wilson transfer matrix. Claims 4-5 are truncated finite-volume numerics (fixed `1^3` spatial torus, representation cutoff `nmax=4`, `N5` quadrature); quadrature error is not bounded here. **Actual 4D SU(2) Wilson principal-box/continuum gaps and ordering remain `OPEN`**; the exact missing input is named below.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `L=log(1/delta)=9.010852311502157`; `L+log2=9.703999492062`, `L+log3=10.109464600170`; `r_min=(1-delta)/(1+delta)=0.9997558742755549`; `r_all=0.9998604995860314`. Slice values: `lambda_0=5.2374618572291176`, `z_1=0.176171790309`, `X_1=log Z(1)=1.134046...>c`, `p_0(1)=0.378409...`, `p_flux(1)=0.621591...`, `min_k r_k(1)=r_111(1)=0.13632421...>0`.
- **Artifacts (files):** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log`, `CLAIM.md`.
- **One-line public summary:** At beta=1 the flux-sector gap hierarchy is certified from sector traces at two Euclidean times by a mixed-time criterion, while any single-time argument is provably blind: two explicit positive-twist reflection-positive block operators match the same beta=1 trace vector but order the weight sectors oppositely.
- **Opening exploited:** inherited finite-volume sector-moment/gap-sandwich algebra; inherited shape-orbit trace budgets; the stored beta=1 `1^3` small-torus transfer spectra/traces and the inherited beta=1 trace-dominated slice verdict; new opening: multi-time sector traces as an alternative route to beta~1 ordering, and rank-calibrated single-snapshot blindness at the actual beta=1 trace point.
- **Ledger item moved:** C04-L2 (actual-Wilson sector gaps `E_{e,0}` and flux-vacuum ordering at beta~1). Result: alternative mixed-time trace route `PROVED` and applied; single-snapshot route `COUNTEREXAMPLE` in the reflection-positive positive-twist block class at the beta=1 slice trace values; beta=1 truncated slice ordering certified from trace data alone; actual-Wilson principal-box quantitative gaps remain `OPEN` with the missing dynamical input named.

---

## 1. Setting and inherited trace bounds

Let `H = bigoplus_{e in K} H_e`, `K = Z_2^3`, with commuting center-twist unitaries `C_k = sum_e chi_e(k) Pi_e` and `R = bigoplus_e R_e`, where `R_e = Pi_e R Pi_e >= 0` is self-adjoint, trace class (finite rank in truncations) with spectrum in `[0,1]`. The top eigenvalue `1` is simple and lies in `H_0` (zero-flux vacuum). For integer time extent `T>=1`, define

`Z_e(T) = Tr(R_e^T) = sum_j mu_{e,j}^T = sum_j exp(-T E_{e,j})`,

`Z(T) = sum_e Z_e(T)`, `p_e(T) = Z_e(T)/Z(T)`, `z_T = Z_0(T)-1`, `r_k(T) = sum_e chi_e(k) p_e(T) = Tr(C_k R^T)/Z(T)`, `X_T = log Z(T)`.

For `e != 0`, `E_{e,0} = inf_j E_{e,j} = -log mu_{e,max} > 0`; the Walsh dictionary gives `p_e(T) = (1/8) sum_k chi_e(k) r_k(T)` and `Z_e(T) = (1+z_T) S_e(T)/S_0(T)` with `S_e(T) = sum_k chi_e(k) r_k(T)`, so all sector traces at time `T` are determined by the neutral-trace/excited-twist data `(z_T, r_k(T))`.

**Inherited gap sandwich (`PROVED`, prior finite-volume moment analysis).** For every sector `e`, every integer `T>=1` with `Z_e(T)>0`,

`L_e(T) := -(1/T) log Z_e(T)  <=  E_{e,0}  <=  -log[Z_e(T+1)/Z_e(T)] =: U_e(T).`   (1.1)

Proof: `Z_e(T) = sum_j mu_j^T >= mu_max^T` gives the lower bound; `Z_e(T+1)/Z_e(T)` is the weighted average of `mu_j` with weights `mu_j^T/Z_e(T)`, hence at most `mu_max = exp(-E_{e,0})`. The same inequalities hold for the neutral excited trace `w(T) := Z_0(T)-1 = sum_{j>=1} mu_{0,j}^T`, whose bottom gap is the first neutral excitation `Delta_0 = E_{0,1} > 0`:

`-(1/T) log w(T) <= Delta_0 <= -log[w(T+1)/w(T)]`.   (1.2)

**Inherited shape-orbit budget (conditional on `X_T<=c`).** Under `X_T<=c`, for a symmetry orbit of size `g` and bottom multiplicity `m_e`, `Z_e(T)<=delta/g` and `T E_{e,0} >= L+log(g m_e)`. This remains the sharp conditional bound; at the beta=1 truncated slice `X_1=1.134...` is about `9290 c`, so the conditional hypothesis fails and (1.1)-(1.2) are the applicable quantitative statements.

The prior holonomy min-max obstruction at `beta_eff=1` (`Omega >= 9.85946` against the `<0.125` needed for interval separation) and the positive-convolution weight-order counterexamples are inherited unchanged; this note does not reopen or restate that route.

---

## 2. Mixed-time trace-order criterion (`PROVED`)

**Theorem 1.** Fix sectors `e != e'` and integers `T_1,T_2 >= 1` with `Z_e(T_1),Z_e(T_1+1),Z_{e'}(T_2)>0`. If

`Z_{e'}(T_2) < [ Z_e(T_1+1)/Z_e(T_1) ]^{T_2},`   (2.1)

then `E_{e,0} < E_{e',0}`. Equivalently, with `rho_e(T) := Z_e(T+1)/Z_e(T)`, `U_e(T_1) < L_{e'}(T_2)` is equivalent to (2.1).

**Proof.** By (1.1), `E_{e,0} <= U_e(T_1) = -log rho_e(T_1)` and `E_{e',0} >= L_{e'}(T_2) = -(1/T_2) log Z_{e'}(T_2)`. The hypothesis (2.1) is equivalent to `log rho_e(T_1) > (1/T_2) log Z_{e'}(T_2)`, i.e. `U_e(T_1) < L_{e'}(T_2)`, hence `E_{e,0} <= U_e(T_1) < L_{e'}(T_2) <= E_{e',0}`. QED.

**Remarks.**
1. The same-time criterion of the inherited moment analysis is the special case `T_1=T_2=T`: `Z_{e'}(T) < [Z_e(T+1)/Z_e(T)]^T`.
2. The mixed version is strictly stronger when only selected times are available: it compares an upper bound from a consecutive pair `(T_1,T_1+1)` for `e` with a lower bound at a different time `T_2` for `e'`. At the beta=1 slice (Section 5), the same-time criterion at the only available consecutive pair `T=1` fails for `w2` vs `w3`, while `T_1=1,T_2=2` succeeds, with exact rational condition `Z_{w3}(2) < [Z_{w2}(2)/Z_{w2}(1)]^2`.
3. In measured-data form, `rho_e(T) = [(1+z_{T+1})S_e(T+1)/S_0(T+1)] / [(1+z_T)S_e(T)/S_0(T)]` and `Z_{e'}(T_2)=(1+z_{T_2})S_{e'}(T_2)/S_0(T_2)` with `S_e=sum_k chi_e(k) r_k`; thus (2.1) is a pure multi-time twisted-ratio inequality. It is checkable without eigenvalues or rank inputs.
4. The criterion is sufficient, not necessary: gap ordering may hold while (2.1) fails (for instance when sector spectra are spread and the single-ratio upper bound is loose). It is exactly the rank-free content of (1.1).

---

## 3. Single-snapshot rank-d interval and reversal threshold (`PROVED`)

Fix a single time `T` and a sector `e` with `Z_e := Z_e(T)>0`.

**Theorem 2.** (i) Over all positive finite-rank spectra `(mu_1,...,mu_d)` in `[0,1]` with `sum_j mu_j^T = Z_e`, the attainable bottom gap `E_{e,0} = -log(max_j mu_j)` is exactly the closed interval

`I_d(Z_e) := [ -log Z_e,  -log(Z_e/d) ].`   (3.1)

Both endpoints are attained: `(Z_e,0,...,0)` gives the upper gap `-log Z_e`, and `d` copies of `Z_e/d` give the lower gap `-log(Z_e/d)`. Every interior value is attained by `(mu, lambda,...,lambda)` with `mu in [Z_e/d, Z_e]` and `lambda=((Z_e-mu)/(d-1))^{1/T} <= mu`.

(ii) For two sectors `a>b>0` with a common rank cap `d`, a strict reversal `E_a > E_b` is attainable iff

`d > a/b;`   (3.2)

the minimal integer rank is `floor(a/b)+1`. (If `a/b` is an integer, `d=a/b` only gives equality `E_a=E_b`, not strict reversal.)

**Proof.** For any spectrum, `mu_max^T <= sum mu_j^T=Z_e <= d mu_max^T`, hence `(Z_e/d)^{1/T} <= mu_max <= Z_e^{1/T}`, giving (3.1); constructions attain endpoints and interpolate continuously. For (ii), choose the `a`-sector maximally spread (`mu_a=a^{1/T}/d^{1/T}`) and the `b`-sector concentrated (`mu_b=b^{1/T}`); a strict reversal exists iff `mu_a<mu_b`, i.e. `a/d<b`. If `a/d>=b`, every `a`-sector top eigenvalue is `>= (a/d)^{1/T} >= b^{1/T} >=` every possible `b`-sector top eigenvalue (since `mu_b<=b^{1/T}`), so no reversal is possible. QED.

(iii) **Ordering phase classification.** With three weight classes having single-time traces `a>b>c>0` (representative sectors), a permutation of the three gaps is realizable under uniform rank cap `d` iff there exist top eigenvalues `mu_w in [Z_w/d, Z_w]` ordered inversely. For the beta=1 slice values `a=Z_{(0,0,1)}(1)=0.4114583387`, `b=Z_{(0,1,1)}(1)=0.1966416873`, `c=Z_{(1,1,1)}(1)=0.1078463606` (normalized by `lambda_0=5.2374618572`):

- ratios `a/b=2.09242681`, `b/c=1.82335024`, `a/c=3.81522693`;
- `d=1`: exactly 1 ordering (canonical `w1<w2<w3`);
- `d=2`: exactly 2 orderings (`w1<w2<w3`, `w1<w3<w2`): rank 2 already breaks the canonical hierarchy by swapping the two higher weights, while `w1` stays lowest because `a/2>b` and `a/2>c`;
- `d=3`: exactly 3 orderings (`w1<w2<w3`, `w1<w3<w2`, `w2<w1<w3`): `w1` can pass `w2` (`a/3<b`) but still cannot pass `w3` (`a/3>c`);
- `d=4`: all 6 strict orderings (`a/4<c` and `b/4<...` allow arbitrary assignment).

`checks.py` verifies the ratios, the integer thresholds and the exact feasible-ordering counts by greedy lexicographic feasibility in rational arithmetic.

---

## 4. Sharp single-snapshot blindness pair at beta=1 (`COUNTEREXAMPLE`, block class)

Let `lambda_0=5.2374618572291176`, and for each sector let `zeta_e := Z_e(1) = t_{1,e}/lambda_0` be its normalized trace at time `T=1` from the stored beta=1 `1^3` `nmax=4` `N5_B` slice, with neutral trace `zeta_0 = 1+z_1 = 1.176171790309...` (`z_1=0.1761717903090135...`). Define two diagonal positive block operators on `H=bigoplus_{e in K}H_e` (all blocks diagonal in a basis of center-twist eigenspaces, so they commute with all `C_k` and are legitimate reflection-positive centre-graded transfer operators):

- **`R^A`:** neutral block `diag(1, z_1)` on `H_0`; for each `e != 0`, the rank-1 block `[zeta_e]`.
- **`R^B`:** same neutral block; rank-1 `[zeta_e]` for `e in report union report`; for each `e in report={011,101,110}`, the rank-2 block `diag(zeta_e/2, zeta_e/2)`.

**Theorem 3.** `R^A` and `R^B` satisfy:
1. spectra in `[0,1]`, self-adjoint positive, simple top eigenvalue `1` in `H_0`, all eigenvalues strictly positive; total ranks are `2+3+3+1=9` for `R^A` and `2+3+6+1=12` for `R^B`;
2. identical sector traces at `T=1`: `Tr(R^A_e)=Tr(R^B_e)=zeta_e` for every `e in K`; hence identical `z_1`, all seven `r_k(1)`, `p_flux(1)`, `X_1`, and identical Walsh probabilities `p_e(1)`; numerically `min_k r_k(1)=r_111(1)=0.13632421...>0`;
3. all twisted ratios positive for every integer `T>=1`: at `T=1` this is the stored positive twist vector; for `T>=2`, `Z_0(T)>=1` and `Z_e(T)<=Z_e(2)` for all `e!=0`, so
   `sum_e chi_e(k) Z_e(T) >= 1 - sum_{e!=0} Z_e(2)`,
   which is `1-0.6354926...>0` for `R^A` and `1-0.5775167...>0` for `R^B` (exact rational checks); hence `r_k(T)>0`;
4. strict zero-flux dominance for all `T>=1`: `Z_0(T)>=1 > Z_e(1) >= Z_e(T)` for every `e!=0`, so `p_0(T)>p_e(T)`;
5. opposite spectral weight ordering:
   - `R^A`: `E_{w1,0} < E_{w2,0} < E_{w3,0}` with representative values `0.888048 < 1.626372 < 2.227048` (per-sector: all `w1` gaps `<=0.888048`, all `w2` gaps in `[1.626372,1.626709]`, `w3=2.227048`);
   - `R^B`: `E_{w1,0} < E_{w3,0} < E_{w2,0}` with `0.888048 < 2.227048 < 2.319519` (all `w2` gaps `>=2.319519`).

**Proof.** All entries are rational functions of the stored rational trace decimals; positivity and `<=1` are immediate (`max zeta_e = 0.4114583... < 1`). `R^A` gaps follow from `-log zeta_e`; `R^B` weight-2 gap is `-log(zeta_e/2)`, and `zeta_e/2 < c` exactly (`b<2c` checked in rationals) gives the reversal. All-time twist positivity and vacuum dominance follow from the stated bounds. QED.

**Scope warning.** `R^A,R^B` are reflection-positive centre-graded block operators, not actual SU(2) Wilson transfer matrices. They prove an exact no-go: **no argument using only the single-time beta=1 data `(z_1,r_k(1))` together with reflection positivity, center grading, positive twists and zero-flux dominance can determine the weight hierarchy.** A second Euclidean time (or spectral/truncation input beyond one-time traces) is indispensable. This is the beta=1, rank-2 calibrated sharpening of the inherited single-snapshot no-go.

---

## 5. Trace-only certified brackets at the beta=1 slice (`NUMERICAL/TOY`)

The stored beta=1 block of the small-torus `1^3`, `nmax=4`, `N5_B` transfer spectrum table provides sector traces `t_1,t_2,t_4=Tr(T^1),Tr(T^2),Tr(T^4)` and top truncated eigenvalues. Normalize by `lambda_0=5.2374618572291176` (`Z_e(T)=t_T/lambda_0^T`). All comparisons below are exact rational comparisons of the quoted decimals (conditional on the stored truncated matrix; quadrature error is not re-bounded here). The times `1,2,4` give rank-free lower bounds `L_e(4) <= L_e(2) <= L_e(1)` (tightest `L_e(4)`), and the only available consecutive ratio upper bound is `U_e(1)` from `(1,2)`.

| sector / quantity | `L(4)` lower | `U(1)` upper | stored top-eigenvalue gap (reference) |
|---|---:|---:|---:|
| `(0,0,1)` weight 1 | 1.078626 | 1.261283 | 1.078631 |
| `(1,0,0)` weight 1 | 1.078564 | 1.261208 | 1.078569 |
| `(0,1,1)` weight 2 | 2.185208 | 2.532041 | 2.203364 |
| `(1,0,1)` weight 2 | 2.185277 | 2.532192 | 2.203348 |
| `(1,1,1)` weight 3 | 3.298372 | 3.790722 | 3.380597 |
| neutral excited `Delta_0` (`w(T)`) | 2.674847 | 3.077945 | 2.893501 |

**Certified ordering (exact rational comparisons):**
- `U_w1(1) = 1.261283 < L_w2(4) = 2.185208`: for every pair `(e1 in report, e2 in report)`, `Z_{e2}(4) < [Z_{e1}(2)/Z_{e1}(1)]^4` (exact rational: `t4_{e2}/lambda_0^4 < [t2_{e1}/(lambda_0 t1_{e1})]^4`).
- `U_w2(1) = 2.532192 < L_w3(4) = 3.298372`: exact rational `Z_w3(4) < [Z_{e2}(2)/Z_{e2}(1)]^4` for all `e2 in report`; equivalently the mixed-time criterion (2.1) at `T_1=1,T_2=2` gives `Z_w3(2)=0.002435 < [Z_{e2}(2)/Z_{e2}(1)]^2 = 0.006318` for all `e2 in report`.
- Neutral placement: `Delta_0 > E_w2` via `w(4)=2.255876e-5 < [Z_{e2}(2)/Z_{e2}(1)]^4 <= 3.99e-5` (mixed-time form `L_Delta(4)>U_w2(1)`, exact rational check); `Delta_0 < E_w3` via `[w(2)/w(1)]^4 > Z_w3(4)` (`(0.046045)^4 = 4.49e-6 > 1.863e-6`, exact rational check).

Hence the trace-only chain
`E_w1 <= 1.261283 < 2.185208 <= E_w2 <= 2.532192 < 2.674847 <= Delta_0 <= 3.077945 < 3.298372 <= E_w3`
is certified from the `T=1,2,4` sector traces alone. The same-time `T=1` criterion of the inherited analysis fails for `w2` vs `w3` because `Z_w3(1)=0.107846 > Z_w2(2)/Z_w2(1) <= 0.07949`; the mixed-time criterion (`T_1=1`, `T_2=2` or `4`) is what closes the gap. At `T=1`, the single-time trace is flux-dominated (`Z(1)=3.108..., X_1=1.134...>c`, `p_flux=0.62159>p_0=0.37841`) while the spectral hierarchy certified from two times has the vacuum lowest, confirming the two notions of "flux-vacuum ordering" remain distinct at beta=1.

---

## 6. Minor inherited-summary erratum candidate

The stored truncated gap triples in the inherited small-torus summary are `(1.877433,3.788520,5.734255)` at beta=0.5, `(1.07861,2.20335,3.38060)` at beta=1, and `(0.39797,0.82505,1.29444)` at beta=2. In all three, `E_w2 > 2 E_w1` and `E_w3 > 3 E_w1` (e.g. at beta=1: `2.20335>2.15722`, `3.38060>3.23583`), i.e. the wrapped gaps are *above* the linear sums, opposite to the prose sentence claiming they "lie below `2 Delta_w1, 3 Delta_w1`". The inherited tables, thresholds and conclusions are unaffected; only the sign of that explanatory sentence is wrong (truncated numerics, not a theorem).

---

## 7. Ledger status and exact missing dynamical input

- **C04-L2:** at beta~1 the **alternative trace route** is opened: Theorem 1 (mixed-time criterion) plus the rank-free bracket method certifies the beta=1 truncated slice ordering `E_w1<E_w2<Delta_0<E_w3` from `T=1,2,4` traces alone; the **single-snapshot route is obstructed** in the reflection-positive positive-twist block class by the explicit `R^A/R^B` pair at the beta=1 trace values, and the rank thresholds are sharp (`d=1,2,3,4` -> 1,2,3,6 orderings).
- **Not claimed:** no actual 4D SU(2) Wilson principal-box or continuum `E_{e,0}` value, no actual-Wilson weight-hierarchy theorem at `beta_eff=1`, no re-derivation of the holonomy min-max obstruction, no bound on quadrature error of the stored truncated data.
- **Exact missing dynamical input:** for actual Wilson at the principal box one needs sector-resolved trace data `(z_T,r_k(T))` (equivalently `Z_e(T)`) at **two** Euclidean times whose ratio separates the sectors (`T` and `T+1` for the upper bound and `T_2` for the lower bound) along the principal trajectory with controlled cutoff/continuum error, or a uniform-in-cutoff spectral-profile/rank input. One-time trace data at any single `T` is provably insufficient even in the reflection-positive positive-twist block class; periodicity/two-time moment input is the minimal replacement.

---

## 8. Reproducibility and labels

Run from this directory: `python3 checks.py > checks.log`. Pure Python 3 stdlib (`fractions`, `decimal`, `itertools`, `random` with fixed seed), deterministic, reads no files. Output ends with `PASS=... FAIL=0` and `ALL CHECKS PASSED` (1068 checks). Sections: S0 constants; S1 sandwich and mixed-time theorem on random rational spectra plus explicit mixed-time-only trigger; S2 beta=1 slice identities, Walsh inversion and twists; S3 trace-only brackets, mixed-time checks and neutral placement; S4 `R^A/R^B` all-time positivity/dominance/ordering; S5 uniform rank-d phase classification; S6 inherited-summary erratum check.

**Labels summary.**
- `PROVED`: Theorems 1 (mixed-time trace-order criterion, finite-volume reflection-positive algebra) and 2 (single-snapshot rank-d interval and reversal threshold); exact arithmetic constants.
- `COUNTEREXAMPLE`: Theorem 3 `R^A/R^B` single-snapshot blindness pair at the beta=1 trace values, in the reflection-positive centre-graded positive-twist block class only (not actual Wilson).
- `NUMERICAL/TOY`: Theorem 4 trace-only certified brackets and ordering at the beta=1 `1^3` `nmax=4` `N5_B` truncated slice (exact rational comparisons on stored decimals); Section 6 erratum values.
- `OPEN`: actual 4D SU(2) Wilson principal-box/continuum `E_{e,0}`, `beta_eff=1` weight hierarchy, `(P_sec)`, mass gap, and quadrature certification of stored entries.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
