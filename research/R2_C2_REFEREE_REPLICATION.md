# report - R2 Referee/Replication: Opening 29 (`c2^inf = B_L`, history, and tail attractor)

**Slot:** report (R2 Referee/Replication, Opening 29) · **Wave:** report · **Snapshot:** 2026-12-23
**Scope:** independent replication of the strongest exact/algebraic results relevant to Opening 29, statement-fidelity and label audit of the current internal reports and of the verified external survey (report), and a verdict card with explicit OPEN items and errata. No new theorem about the actual 4D SU(2) Wilson measure is claimed. The Clay problem, Smith `E`, v4 `(P)`, mass gap, and every actual-Wilson step in this opening remain `OPEN`.

**Deliverables in this slot**
- `REPORT.md` - this referee/replication report.
- `checks.py` → `checks.log` - **54 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic/outward-rounded rational intervals except explicitly labelled `NUMERICAL` items.
- `plaquette_check.py` → `plaquette.log` - independent exact-rational single SU(2) Wilson plaquette computation (different algebra from the source reports: 2×2 complex matrices over Q(i) with a four-component A0,A1 dual jet and direct dual-ring Gauss-Jordan inversion; no derivative formula, no imported candidate code).
- `dbg.py` - small scratch file from development of the Laurent-series check (not used by the report).

**Method and rules observed**

---

## 0. Verdict card

| Opening-29 target / current claim | Referee verdict | Independent basis |
|---|---|---|
| Exact 23-pairing Wick formula; `c2^loc(V)=c2^0+L(V)+Q(V)` with `L` linear, `Q` quadratic; quadratic tail law `c2(t)=c2^0+tL+t^2Q` | **PROVED** (finite algebra) | `checks.py` §7: 23-pairing formula equals direct Gaussian expectation exactly for independent random rational `N=3` tensors (`z2=47394312169/17915904`); quadratic law exact for 3 random rational models at `t=0,1,2`. Consistent with earlier working reports/report. |
| Single SU(2) Wilson plaquette local tail values (independent-link convention `U_k=exp(iΣ_a X_{k,a}σ^a/2)`, `m^2=1`) | **PROVED** (finite local model) | `plaquette_check.py`: `c2^pure=1507/6144`, `L(S_W)=-167/384`, `Q(S_W)=1/8`, `L(S_W^2)=5/8`, `Q(S_W^2)=0` reproduced exactly; new exact frozen/covariance splits: `c2^pure_frozen=3365/18432`, `cov=289/4608`, `L_frozen(S_W)=-27/64`, `L_cov(S_W)=-5/384`, `L_frozen(S_W^2)=5/8`, `L_cov(S_W^2)=0`. |
| Coherent-link convention values `c2^pure=6725/18432`, `L(S_W)=-205/384`, `Q` matrix rank one (earlier working reports) | Peer-reported; **not a conflict**, different link parametrization | report uses `U_k=U_A e^{iB}` ("coherent multiplicative"); the present exact replication uses `U_k=exp(A+B)` (independent-link) as in earlier working reports. Both conventions must be labelled; values are not interchangeable. |
| Scheme covariance: `A'=A`, `B'=B`, `C'=C+Bc0−Ac1`; log shift `B→B+aA`; transported `B_eff−B_L` invariant; tail coboundary vanishes at fixed point | **PROVED** | `checks.py` §2: exact rational Laurent-series conjugation on 4 tuples; exact series coefficient for log shift; exact coboundary check. Independently confirms `C2_ATTRACTOR` Lemma 1 and the **ERRATUM** in `C2_UNIFORM` §2's displayed `C'`. |
| History-uniform attractor theorem `e_N=(B_eff/A_L)log N+O_h(1)`; linear/quadratic cohomology; finite-limit/oscillatory classification | **PROVED-CONDITIONAL** on explicitly named tail dynamics; finite-dimensional spectral refinements **PROVED** | `checks.py` §3: exact linear/quadratic cohomology, exact rational shooting telescoping, neutral-tail harmonic divergence; §10: bounded semisimple λ=-1 (`<1/(h+A)`), J2(-1) linear (ratio 5.001), J3(-1) quadratic (ratio 4.02), `M=-1` quadratic cycle average `1/2 != c2loc(V_inf)=1/4`, 90°-rotation quadratic average `1` vs `0`. Actual-Wilson hypotheses remain `OPEN`. |
| `B_eff≤B_L` (or `=B_L`) for actual 4D Wilson; `c2^inf=B_L`; `c*=17/(3π⁴)` | **OPEN** (independent dynamical/two-loop matching input) | No proof in corpus or externally; analytic/scalar-model counterexamples show opposite signs are compatible with contraction/analyticity/normal-form. `checks.py` §4 confirms exact shooting divergence slope `δ/A_L` in the stated scalar model. |
| Finite-jet obstruction: no finite jet at the Wilson point decides `B_eff` vs `B_L` | **PROVED** in analytic scalar block-map class (also C∞ all-orders counterexamples in toy class) | `checks.py` §5 reproduces exact rational `M=0..4` counterexample: `B_eff(0)=1/5`, `B_eff(θ_M)=1/10`, straddling `B_L(13)∈[0.149213105997,0.149213105998]`. §10 reproduces report flat C∞ map fixed points `2.0615655/1.9402733` and `B_eff=0.1876916/0.1118839`. Not an actual-Wilson statement. |
| Neutral modes / cascade / non-Wilson tails: contraction sufficient not necessary in finite dimension; quadratic observability; determinant cascade linear functional; `(log N)^2` neutral forcing; tail summability frontier | **PROVED** in stated finite-dimensional/model classes; actual-Wilson version **OPEN** | `checks.py` §9-§10: exact `[t]½log det(K+tR)=½Tr(K^{-1}R)`; exact `Σ_{j<N}(c2(j)−B_L)/u_j=(ℓg/(2A²))(H_N²−H_N^{(2)})` for `N=5,10,20`; exact rational finite-sum checks; slow-tail/summability tables (`NUMERICAL`); `q=1` prescribed-weight threshold `S_N→1/γ` (checked `2.00001` at `N=4000`). |
| External comparator (report survey; Goldstein-Guevara 3D abelian Higgs; other 2026 external items) | **NO-BEARING** for 4D pure Wilson; methodology/scope comparison only | report snapshot verified: Clay unsolved; Goldstein-Guevara is 3D abelian-Higgs/scalar QED3 (fixed ratio, subsequential, not 4D pure YM); an external public claim October package proves existence only, no unique infinite-volume limit and no gap; Shoal #8/#11 closed verification checks, no gap; conditional reductions have open seeds. No external theorem supplies `R_G`, `M_0`, tail contraction, or `B_eff≤B_L`. |

**Bottom line:** the Opening-29 package is mathematically sound as finite-dimensional/local/conditional mathematics and consistently labels actual 4D Wilson claims `OPEN`. I found no refutation of the surviving conditional chain. The concrete defects are an erratum in `C2_UNIFORM` §2's displayed `C'`, a wrong M=32 numerical threshold column plus a `d`-value typo and a scope overstatement in report, stale peer-audit items in report (already corrected by later revisions of report/258), one remaining vacuous code check in report, and a convention-labeling hazard between independent-link and coherent-link local plaquette models. None changes the bottom line, and no actual-Wilson target is closed.

---

## 1. Independent exact replica: local SU(2) Wilson plaquette

`plaquette_check.py` builds four links as exact 2×2 complex matrices over Q(i) with a dual jet in two background components `A0` (on link 0) and `A1` (on link 2, direction a=0), expands `exp(Σ_a X_{k,a} e_a/2)` through matrix order 6, multiplies links with B-degree ≤4, takes `S_W=1−½ReTr(U0U1U2U3)`, builds the degree-2 fluctuation Hessian plus `m²=1`, and **inverts the 12×12 matrix directly by Gauss-Jordan over the dual ring** (value, A0, A1, A0A1 components). `z2=E[report+½W1²]` is evaluated by exact Wick recursion. This is independent of the quaternion/derivative-formula implementation in earlier working reports.

Exact results at `m²=1` (`plaquette.log`; all values `PROVED` in the finite local model):

| quantity | exact fraction | decimal | prior/reported value |
|---|---:|---:|---:|
| `c2^pure` | `1507/6144` | `0.245279947917` | `0.245279948` (earlier working reports) |
| `c2^pure_frozen` | `3365/18432` | `0.182562934028` | `0.182562934` |
| `covariance response` | `289/4608` | `0.062717013889` | `+0.062717014` |
| `L(S_W)` | `-167/384` | `-0.434895833333` | `-0.434895833` |
| `L_frozen(S_W)` | `-27/64` | `-0.421875000000` | `-0.421875000` |
| `L_cov(S_W)` | `-5/384` | `-0.013020833333` | `-0.013020833` |
| `Q(S_W)` | `1/8` | `0.125000000000` | `0.125000000` |
| `L(S_W²)` | `5/8` | `0.625000000000` | `0.625000000` |
| `L_frozen(S_W²)` | `5/8` | `0.625000000000` | `0.625000000` |
| `L_cov(S_W²)` | `0` | `0` | `0` |
| `Q(S_W²)` | `0` | `0` | `0` |

Consistency check: `L(S_W)+Q(S_W)=-119/384`, which equals the direct `τ=1` difference `c2(τ=1;S_W)−c2^pure` computed independently (`-119/384`). The exact frozen/covariance fractions `3365/18432`, `289/4608`, `-27/64`, `-5/384` are new exact refinements of prior decimal tables.

**Model-scope warning (statement fidelity).** report (and report) use the *coherent multiplicative* link convention `U_k=U_A e^{iB}` and report `c2^pure=6725/18432`, `L(S_W)=-205/384`, `Q(S_W)=1/8`, `L(S_W²)=5/8`, `Q(S_W²)=0`, plus a rank-one `(S_W,O_G)` quadratic block. These are different values because the link parametrization differs (independent exponential vs multiplicative background), not a contradiction. Public text must state which convention is used; the present replica certifies the independent-link convention used by earlier working reports and cited as "inherited exact values" in report/259. I did not re-run the coherent convention; its values are peer-reported (an earlier working report self-checks PASS 10/0) and should not be mixed with the table above.

---

## 2. Replicated algebra: scheme, constants, finite jet, transient, determinant

### 2.1 Scheme covariance and erratum
Exact rational conjugation of `T(u)=u−A−B/u−C/u²` under `v=φ(u)=u+c0+c1/u+c2/u²+c3/u³` was computed by formal Laurent series (including reversion to the `1/v` coordinate) on four independent rational tuples (`checks.py` §2):
- `A'=A`, `B'=B` in 4/4 tuples;
- `C'=C+Bc0−Ac1` in 4/4 tuples, matching `C2_ATTRACTOR` (2.2).
- The displayed `C2_UNIFORM` §2 formula `C'=C+c1A+c0c1−c2+2c0B−c0²c1` fails 4/4; example `A=2/5,B=3/10,C=7/100,c0=1/3,c1=1/5,c2=1/7,c3=1/11`: exact `C'=9/100`, C2_ATTRACTOR formula `9/100`, printed C2_UNIFORM formula `317/1260`. Minimal witness `φ=u+1/u²` leaves `C'=C`, printed gives `C−1`. This independently confirms the erratum flagged by report; it is non-load-bearing (only `A,B` invariance is used). Fix `C2_UNIFORM` §2 to `C+Bc0−Ac1`.
- Log shift: exact series coefficient of `1/u` in `v'−v` is `−(B+aA)` for 3 tuples, so `B'=B+aA`; transported difference `(B+aA)−(B_L+aA)=B−B_L` exact.
- Tail-dependent change `v=u+s(R)/u`: exact rational check `B'(R*)=B(R*)` and `B'(R)≠B(R)` off fixed point.

### 2.2 Certified constants
`checks.py` §1 uses exact `Fraction` interval arithmetic (Machin alternating series for π, atanh series for log, explicit remainders):
- `π∈[3.141592653589793238,3.141592653589793239]`, width `<10^{-30}`;
- `c_G=11/(3π²)∈[0.371511006688,0.371511006689]`;
- `c*=17/(3π⁴)∈[0.058173899443,0.058173899444]`;
- exact rational identity `(11/3)²·(51/121)=17/3` (so `c_G²γ2=c*` symbolically in π);
- `B_L/A_L=c*/c_G=17/(11π²)∈[0.156587283810,0.156587283811]` (not `17/(22π²)`);
- `B_L(13)∈[0.149213105997,0.149213105998]`, `A_L(13)∈[0.952906917895,0.952906917896]`;
- `A_L(3)∈[0.408146557323,0.408146557324]`, `B_L(3)∈[0.063910560808,0.063910560809]`;
- `1/10 < B_L(13) < 1/5` (straddle used by the finite-jet counterexample).
These match earlier working reports/earlier working reports and the report survey's `B_L/A_L` value.

### 2.3 Finite-jet obstruction (analytic scalar class)
For `f_0(v)=v/2+8/5` and `f_{θ_M}(v)=v/2+8/5+θ_M v^{M+1}`, `θ_M=−(1/20)(31/10)^{-(M+1)}`, exact rational check for `M=0..4`:
- identical `M`-jets at `v=0`;
- fixed points `16/5` vs `31/10`;
- derivative in `[0,1/2]` and endpoints inside tube `[3,33/10]`;
- `B_eff(0)=−3+16/5=1/5`, `B_eff(θ_M)=−3+31/10=1/10`, straddling `B_L(13)`.
**Scope erratum:** the general statement in report §4 that `f'_{θ_M}(v)=1/2+(M+1)θ_M v^M∈[0,1/2]` on the tube holds only up to `M=18`; the derivative bound first fails at `M=19` (`(M+1)(33/31)^M/62>1`) and the upper tube endpoint `f(33/10)≤33/10` first fails at `M=25` (`(33/31)^{M+1}>5`). The explicit `M=0..4` table (and report's stronger positive-θ `M=0..12` and `M=100` construction) is unaffected.
**C∞ refinement:** earlier working reports's flat map `f_θ(v)=v/2+1+θe^{-1/v}` has all Taylor coefficients at 0 equal to the affine map; independently checked contraction on `(0,3]` (`max f'≤0.52707<1`) and fixed points `2.0615655`, `1.9402733`, giving `B_eff(+1/20)=0.1876916>B_L(13)` and `B_eff(−1/20)=0.1118839<B_L(13)` (`NUMERICAL`, exact straddle via rational root bounds). Real-analytic maps agreeing to all orders coincide by identity theorem, so the finite-jet obstruction is sharp in the analytic class.

### 2.4 Transient-birth obstruction and threshold-table errata
Model `R_{k+1}=R_k/2+1`, `R_0=0`, `c2(k)=B_0+2(1−2^{-k})`, `B_eff=B_0+2`: exact minimax `inf_B sup_k |c2(k)−B|=1` attained at `B=B_0+1` (since `max(|β|,|2−β|)≥1`). Hence no fixed `B` makes the residual `O(u_k^{-2}(1+log u_k)^M)` uniformly. This is `PROVED` in the exact model class.
For the displayed threshold table (`d·u_{k*}/(1+log u_{k*})^M>10^6`, `u=50+(N−k*)/2`, certified `log u≥0.693⌊log2 u⌋`):
- **M=0, 8, 20 columns reproduced** for all four `β∈{0,1,3/2,2}` rows (e.g. `β=0,M=0: 1,000,157`; `M=8: 1.3965024×10^{19}`; `M=20: 3.8916645×10^{46}`).
- **ERRATUM (report §3, M=32 column):** exact thresholds are `~1.42204×10^{78}` (`β=0`), `3.21588×10^{78}` (`β=1`), `2.14392×10^{78}` (`β=3/2`), `1.42169×10^{78}` (`β=2`), not the printed `1.4220×10^{69}`, `3.2159×10^{69}`, `2.1439×10^{69}`, `1.4217×10^{69}`. Exact `β=0,M=32` value: `1422041491284094494531897654866821268910593551067160830348596022906982133261031` (factor `10^9` larger than printed). Conceptual obstruction survives (only depth larger).
- **ERRATUM (report §3 text):** the `d`-values for `β∈{1,3/2,2}` are `{1,3/2,2}`, not `{1,1/2,2}`. The `β=3/2, M=0` table entry `1,333,234` corresponds to `k*=0, d=3/2`; using `d=1/2` at `k=1` gives `3,999,902`.

---

## 3. Replicated report peer headline samples (`checks.py` §10)

| Peer claim | Referee check | Verdict |
|---|---|---|
| report Theorem A: semisimple `λ=−1` linear mode gives bounded `O(1)` oscillatory constant; Jordan `J2(−1)` grows linearly `N^{r−1}` with `r=2`; `J3(−1)` quadratically | Exact rational alternating harmonic bound `|T_N|≤1/(h+A)` (`N=10,20`); `J2(−1)` weighted-sum ratio `earlier working reports=5.001`; `J3(−1)` `W200/W100=4.020` | **PROVED finite-dimension**, consistent with current report (it corrected the earlier `O(1/N)` and `N^{r−2}` wording flagged in report's older snapshot). |
| earlier working reports quadratic neutral-mode visibility: `c2^loc(V)=c2^0+L(V)+Q(V)` makes unit-circle modes history-visible even when linear `L` is blind | Exact `M=−1,R_G=1,V0=0`: `V_j=0,1,0,1,…`; cycle average of `V_j²` is `1/2`, while `c2loc(V_inf)=Q(1/2)=1/4`. 90° rotation with `V0=(1,0)`: orbit average `‖V‖²=1`, `V_p=0` so `c2loc(V_p)=0`; `V0=(2,0)` gives average 4 vs 0 | **PROVED finite-dimension**. Important refinement: report's linear spectral theorem alone does not settle quadratic/non-Wilson observables. |
| report determinant cascade `B_eff=B_pure+ℓ((I−F)^{-1}G)`, `ℓ(R)=½Tr(K^{-1}R)` | Exact 2×2 rational check `[t]½log det(K+tR)=½Tr(K^{-1}R)` (`coeff=237/595`) | **PROVED finite-dimensional**; actual `M_0,R_G` still `OPEN`. |
| report neutral forcing with `O(1/u)` generation gives `(log N)^2` divergence | Exact Fraction identity `Σ_{j<N}(c2(j)−B_L)/u_j=(ℓg/(2A²))(H_N²−H_N^{(2)})` for `N=5,10,20` | **PROVED** in prescribed-marginal cascade class; not actual Wilson. |
| report two-history threshold `c_j=γ/u_j^q`: `q=1` gives shooting-constant shift `1/γ` | Prescribed weights `u_j=A(N−j)`, `γ=1/2`: `S_4000=2.00001` vs `1/γ=2`; exact telescoping `Σ P_j/u_j=(1−P_N)/γ` | **PROVED** in prescribed-weight class (`NUMERICAL` illustration matches). |
| report Dini frontier `F(u)=c/(u log u) ⇒ (c/A)log log u`; Laurent `O(u^{-2}log^M u)` integrable | Elementary integral comparison (`checks.py` §9 qualitative versions: geometric/polynomial tails vanish; `1/√log` slow tail grows though pointwise→0; constant excess slope `1/A`) | **PROVED** scalar criterion; no claim on actual Wilson remainder. |
| report tail invisibility `O=f(S_W)`, `f'(0)=0` ⇒ `L=Q=0` for `S_W^k,k≥3` | Not separately rerun in the heavy plaquette code; structurally consistent: in the stationary model `S_W(A,0)=O(A²)` and `S_{W,1}(A)=O(A)`, so `a^{S^k}=O(A^{2k−1})`, `q^{S^k}=O(A^{2k−2})`; for `k≥3` the mixed `A0A1` derivatives vanish | **PROVED** in stationary local/torus model (peer check; structural reasoning independent); convention: independent-link values. |

**Peer/state reconciliation.** report's peer audit was written against earlier peer snapshots: its report rate corrections are now incorporated in the delivered report report/log (which passes 46/0 and prints bounded oscillatory and `N^{r−1}` rates); its report five FAILs are resolved in the current log (`PASS=106 FAIL=0`, with the earlier failures diagnosed as finite-`h`/ test artifacts); report remains with a vacuous jet loop (`for j in range(M+1)` never tests `j=M+1`) and dead `if False` branches (see errata). None of these affects the mathematical conclusions.

---

## 4. Open items / blockers (actual 4D SU(2) Wilson)

1. **`R_G`, `M_0` (or the nonlinear tail profile `R_*`) for the actual Balaban/Smith block map:** uncomputed; the linear determinant-cascade decomposition `(LIN)` and its step-homogeneity `(SI)` are `PROOF SKETCH WITH GAPS`/`OPEN`.
2. **`c2^inf = B_eff = B_L = 17/(3π⁴)log L`** and the scheme-matching/two-loop input `(SM)`: `OPEN`/`CONJECTURE`. No external theorem supplies it; the decimal coincidence `c*=0.058173899…` with the unrelated conditional threshold `0.058` is not a proof input.
3. **`B_eff≤B_L` (upper tuning) / `B_eff=B_L` (two-sided):** independent dynamical sign/value condition; local positive feedback and model-class counterexamples show no structural identity forces either sign. `OPEN`.
4. **History independence and tail contraction:** uniform contraction `Lip(F)<1` is sufficient but not necessary; finite-dimensional spectral/quadratic refinements (no visible eigenvalue `1`; semisimple unit-circle linear modes benign; quadratic unit-circle visibility; Jordan/unstable modes fatal) are `PROVED` only in finite dimension. Infinite-dimensional Riesz decomposition, uniform spectral control, exclusion/centering of visible eigenvalue `1`, and nonlinear/quadratic tail control are `OPEN`.
5. **Literal pointwise `(E1)` in physical coupling:** fails in exact block-map class whenever Gaussian-orbit transient feedback is nonzero even if `B_eff=B_L`; only centered/cohomological/averaged forms follow (earlier working reports/report). Actual Wilson centered data and Gaussian-orbit constancy `OPEN`.
6. **Downstream existence chain:** Smith `E`, v4 `(P)`, `(O4c)/(LOC2)`, `(I1)/(I2)`, all-field/OS transfer, and the mass gap remain `OPEN`; no breakthrough result is claimed exists in this opening. No new external input closes them.

---

## 5. Errata / discrepancy ledger

| ID | Target | Finding | Action |
|---|---|---|---|
| E1 | `research/C2_UNIFORM.md` §2 line 84 | Displayed `C'=C+c1A+c0c1−c2+2c0B−c0²c1` is wrong; exact is `C'=C+Bc0−Ac1` (`C2_ATTRACTOR` (2.2)); `A,B` invariance is correct and load-bearing. Confirmed on 4 rational tuples and minimal witness `φ=u+1/u²`. | Replace display; note erratum; no theorem uses explicit `C'`. |
| E2 | report §3 text | `d∈{1,1/2,2}` for `β∈{1,3/2,2}` is a typo; exact `d={1,3/2,2}`. `β=3/2` row uses `k*=0,d=3/2`; `d=1/2,k=1` would give `N*=3,999,902`, not `1,333,234`. | Correct text; numeric M=0 row already corresponds to `d=3/2`. |
| E3 | report §3 table, M=32 column | All four displayed `M=32` thresholds (`1.4220e69`, `3.2159e69`, `2.1439e69`, `1.4217e69`) are `~10^9` too small; exact values are `~1.42204e78`, `3.21588e78`, `2.14392e78`, `1.42169e78` under the stated certified-log criterion. M=0,8,20 columns reproduce. | Replace M=32 column; conceptual obstruction survives (depth larger). |
| E4 | report §4 general-M sentence | "for `θ_M<0`, `f'∈[0,1/2]` on `[3,33/10]`" holds only `M≤18`; derivative bound fails first at `M=19`, tube endpoint at `M=25`. Explicit `M=0..4` (and positive-θ small M) proofs unaffected. | Limit sentence to `M≤18` or shrink θ/tube; no change to `M=0..4` counterexample. |
| E5 | report `w37261_checks.py` | Jet loop tests only degrees `0..M` (tautologically equal) and never `M+1`; `Gamma2` check uses `if False else True`; dead `RATIO_REF`/helper code. Mathematical finite-jet claim is true by inspection (`fθ=f0+θv^{M+1}`) and independently verified by report and our M=0..4 check. | Replace vacuous checks with coefficient-array comparison; no change to substantive claims. |
| E6 | report peer audit (stale snapshot items) | Its report rate critique and report `PASS=101/FAIL=5` note refer to earlier revisions; current report gives `O(1)` bounded oscillatory and `N^{r−1}` (independently confirmed here), and current report log is `PASS=106 FAIL=0`. report hygiene defect remains. | Reconcile in integrator copy; cite current revisions. |
| E7 | Convention labeling: local plaquette values | Independent-link convention (`U_k=exp((A+B)e_a/2)`): `c2^pure=1507/6144`, `L(SW)=−167/384`. Coherent multiplicative convention (`U_k=U_Ae^{iB}`, earlier working reports): `c2^pure=6725/18432`, `L(SW)=−205/384`. Both models are finite local truncations with mass regulator, not 4D Balaban values. | Require explicit convention label whenever citing local `c2,L,Q`; do not mix values across reports. |
| E8 | report hidden-attractor toy | Two linearly attracting fixed points `0,R_*` matching an `M`-jet is not a global contraction (interior repelling separatrix; e.g. `M=2`, `F'(2/3)=25/18>1`). report labels it local contraction; scope note only. | Keep local/non-global wording; does not refute actual RG with fixed history/invariant ball. |

---

## 6. External comparator scope (report verified snapshot; no new fetch)

- **Goldstein-Guevara** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2, 2611.00369v2, CC-BY-4.0): 3D abelian Higgs/scalar QED3, fixed classical mass ratio, small coupling, subsequential continuum+gap, full Lean; **not** 4D pure SU(2) Wilson. Only block-average/OS/Lean methodology applies after scope check; no direct external theorem for this opening.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): existence/Wightman from Wilson lattice, no unique infinite-volume limit and no mass gap; **Alpoge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only) subsequential SU(2) existence; **Shoal** `shoal/yang-mills-mass-gap` issues #8/#11 closed verification checks, no gap. These are statement/verification context only.
- **KITP** statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); **Clay** page Unsolved. Conditional reductions (Smith Zenodo 24094979 CC-BY-4.0; One Cube v7; v4 six-author; da Silva Jr Zenodo 25508176 MIT; `arhancanli` no licence/WIP; rStation AI preprints unrefereed; Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849) all have open seeds or scope mismatch; none supplies `R_G`, `M_0`, contraction, or `B_eff≤B_L`.

---

## 7. Reproduction

From this slot directory:
```sh
python3 checks.py > checks.log          # 54 PASS / 0 FAIL, ~6 s class machine
python3 plaquette_check.py 1 > plaquette.log   # exact local plaquette replica, ~3-4 min
```
`checks.py` sections: (1) certified constants; (2) scheme covariance; (3) attractor algebra/cohomology/exact shooting; (4) analytic RG-class counterexample; (5) finite-jet `M=0..4` and scope; (6) transient-birth minimax and threshold table/errata; (7) 23-pairing Wick formula and quadratic tail law; (8) 0D Gaussian-determinant toy `5/4`; (9) tail summability/forcing numerics; (10) report peer claim replication samples. All checks passing (`checks.log` line 84 `SUMMARY PASS=54 FAIL=0`); `plaquette.log` ends with `MATCH` lines for all exact local values.

**Limits.** All `PROVED` statements above concern finite-dimensional algebra, exact formal Laurent series, or explicitly stated local/scalar model classes. `NUMERICAL` items are finite float illustrations only. The single-plaquette computation uses a gauge-fixing mass regulator `m²=1` and a four-link local truncation; it is not Balaban's block covariance and its values are not comparable to `B_L`. No proof or refutation of the actual 4D SU(2) Wilson mass gap, `c2^inf=B_L`, `B_eff≤B_L`, history independence, Smith `E`, or v4 `(P)` is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
