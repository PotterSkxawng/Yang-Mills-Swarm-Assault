# earlier report Chief Referee C13-C17: region verdict, conflict resolutions, and integrator errata

**Role:** Chief Referee C13-C17. **Scope:** triage C13 (X_avg/H2/BL/pinning/low-D), C14 (higher chaos/character chaos/intermediate laws), C15 (gauge compression/torons), C16 (O4c/LOC2/c2/B_L/history/B_eff), C17 (literal L10/E1/SI+/CFN/transient). All exact finite/model-class results below are **not** actual 4D SU(2) Wilson theorems; every actual-Wilson mass-gap route/II target and the Clay mass gap remain `OPEN`.

**Coverage read out of 17 slots per campaign** (only report files present): C13 6 (earlier report/209/211/214/218/221); C14 11 (earlier report/223/227/228/229/231/233/234/235/237/238); C15 1 (earlier report); C16 6 (earlier report/258/260/263/265/267); C17 1 (earlier report). C14 has a dossier; C15/C17 have no dossier (coverage flags, not mathematical failures). Independent referee checks: `the working archive report/checks.py` -> `checks.log`, **609 PASS / 0 FAIL** (pure stdlib exact `Fraction` arithmetic).

---

## 0. Region verdict

1. **Zero top-tier/a candidate result actual-Wilson results in C13-C17.** Every `PROVED` item is finite-dimensional, model-class, formal-germ/conditional-transfer, or exact arithmetic. No actual 4D SU(2) Wilson `(H2)`, `(X_avg)`, `(BL)`, `(O4c)`, `(SI+)`, `B_eff<=B_L`, `B_eff=B_L`, Smith `E`, or mass gap is closed.
2. **Strongest admissible new exact deliverables by campaign:**
   - **C13:** earlier report exact hidden-only 1D ladder with `D_x=0`, `||S||=0`, `eps_X=0` yet `C_A^min` diverging along `J_j=k_j`; earlier report Z2 gauge tube theorem `C_A^min(L_x,m)<=1` all even `L_x>=4,m in [0,1]`, equality at `m=0`; earlier report 1D Ising `eps_X<=tanh^{2n}(beta)` and `p=1` `L,n`-uniform bound `sup n' eps_X<=1/(e log coth beta)`; earlier report local finite-range AR(1) Gaussian counterexample to uniform `(LD)` with exact product coarse law; earlier report counterexample to earlier report Lemma D plus PROVED all-d two-link tail dominance; earlier report correlated-pair `(SC)` interpolation formula.
   - **C14:** earlier report repaired product-Gaussian all-chaos coherence `R_coh(g)<=n'^3` sharp `C=1`; earlier report all-chaos legal-window bound `kappa<=1/(2n'^2)` sharp asymptotically; earlier report/231/233 positive non-Wilson central SU(2) measure `mu_lambda` with `W_n=0` all `n`; earlier report finite-zero-set `W_n` rigidity; earlier report positivity Hankel obstructions; earlier report legal `L=8` higher-chaos maxima crossing m=2.
   - **C15:** earlier report compression theorem and exact finite 2x2 Z2 gauge/twist H2 brackets (single thread, provisional acceptance).
   - **C16:** earlier report Banach-space resolvent-coboundary theorem with sharp unilateral-shift obstruction; earlier report monotone forcing iff, autonomous shift pathology, coboundary stability, sharp `4/(3R)` Blaschke constant; earlier report periodic non-centered orbit-average theorem; earlier report affine-quadratic `B_eff` classification and `(SI+)`-compatible quadratic counterexample; earlier report repeated-angle trace counterexample and bulk-lemma counterexample.
   - **C17:** earlier report normalization-free moving CFN, exact scalar affine-quadratic classification, sharp `(SI+)_as^M` rates, sharp Abel `2M` lemma, saturated transient model, `L_min` clauses (single thread, consistent with C16).

---

## 1. C13 adjudications (X_avg/H2/BL, pinning, low-D)

### 1.1 earlier report defeats earlier report on earlier report Lemma D (`COUNTEREXAMPLE`; proof gap reopened)
earlier report's all-`d` product-measure singleton-max proof uses Lemma D: if `V_j subset U_j` and `|V_j|>=eps|U_j|` then `|union V_j|>=eps|union U_j|`. **False.** Exact counterexample (independently rechecked): `U_1={1..10}`, `U_2={5..14}`, `eps=1/2`, `V_1=V_2={5..9}`; `|V_1|=|V_2|=5>=5`, but `|V_1 union V_2|=5<7=(1/2)|U_1 union U_2|`. The induction line loses `|V_1 cap V_2|` when `eps<1`.

**Ruling:** earlier report is correct and earlier report §1.1 (which calls the theorem "audited PROVED" and repeats the invalid mixed-orientation induction) is **erroneous and must be retracted**. earlier report/earlier report and the report README inherited this invalid Lemma D line. Status:
- earlier report all-`d` singleton-max for general link sets is **not proved**: label `PROOF SKETCH WITH GAPS`/`OPEN` for `>=3` mixed-orientation links (no counterexample found in exhaustive small checks).
- `PROVED`: single-link geometry `G_r=(n'-2r-1)(n'-2r)^{d-1}`, `T=(n'+1)n'^{d-1}`; `C_sec^(1)=n'M_e/T -> 2(d+1-rho)/(1-rho)` (valid single-link constant); full `d=1` all subsets; all-`d` collinear chains (Lemma C); and **earlier report two-link tail dominance** for all `d` and all orientations (`|A|<=2`), verified algebraically and on referee grids.
- earlier report's correlated-pair interpolation formula `C_sec^req(eps)=n'[(1-eps^2)M_e+eps^2 N_I]/[(1-eps^2)T+eps^2 N_I]` does not use Lemma D and stands (`PROVED` for its finite-state/model formula).

### 1.2 Dobrushin factor-of-2 errors and exact thresholds (`ERRATUM`)
For an Ising bond with exponent `J sigma sigma'`, single-site heat-bath influence is `tanh(2|J|)` (earlier report §3.2), **not** `tanh J`. Consequences:
- **Hidden-only chain:** `2 tanh(2|J_h|)<1` gives `J_D=atanh(1/2)/2 = (1/4)ln 3 = 0.274653072...`. With `lambda=e^{2J_h}` (the variable in `D_k(lambda)=...`), the threshold is **`lambda_D=sqrt(3)`**, equivalently `lambda_D^2=3`, and `C_A L=(lambda^2+1)/2=2`. **earlier report §3 is wrong**: it states influence `<=tanh J`, threshold `J<atanh(1/2)=0.549306`, `lambda=3`; its table `D_k(3), C_A L` at `lambda=3` is an exact finite rational computation but is *not* the Dobrushin threshold (`2 tanh(2J)=8/5>1` there; `D_1(3)=1/5`). Correct threshold values: `D_1(sqrt3)=1/2`, `C_A L=2`.
- **earlier report convention slip:** its `lambda=3, J=ln3/4` mixes `lambda=e^{4J}` and `lambda=e^{2J}`. The exact `D_k` table and `D_1=2/(lambda^2+1)` are valid for `lambda=e^{2J_h}`, but then `J=ln3/4` gives `lambda=sqrt(3)`, not `3`; `lambda=3` occurs at `J=ln3/2`. Public text must state the coupling/`lambda` convention; neither changes the qualitative Dobrushin-not-necessary conclusion.
- **earlier report erratum on earlier report equal-coupling joint threshold is CORRECT:** `R_h=2tanh(2|J_h|)+2tanh(2|J_c|)`; at `J_h=J_c=J`, `R_h=4tanh(2J)<1` iff `J<(1/4)ln(5/3)=0.127706406...`; `J=ln3/4` solves only `R_hidden=2tanh(2J)=1`; at `J=1`, `R_h=4tanh2=3.856110>1`, `R_e=R_{h|e}=2tanh2=1.928055`. earlier report's hidden-only variational threshold/failure conclusions stay valid after replacing its threshold label.

### 1.3 Other C13 constants/labels checked
- **earlier report:** the exact finite-`n'` product `C_sec=n'M_e/T`, `T=n'+1`, `G_r=n'-2r-1` is correct, and `B_dir` blow-up on the AR(1) family is `PROVED` in the local-Gaussian model class. **Correction:** the `n'->infinity` limit at `d=1` is `2(2-rho)/(1-rho)` (equals `6` at `rho=1/2`), **not** `4/(1-rho)`; `4/(1-rho)` is the `rho->1` limit. The `C_sec>=c/(1-rho)` lower bound and all conclusions are unaffected.
- **earlier report:** `D_x=0` proof, `S=0`, and `Var/E'=k^2/(L D_k)` divergence tower are `PROVED` for the hidden-only row toy. Equality `C_A^min=k^2/(L D_k)` remains `QUOTE/NUMERICAL` full-space, not a new PROVED full-space equality.
- **earlier report:** exact Z2 tube `C_A^min<=1` proof (conditional independence + double cover + ANOVA) is `PROVED`; finite rational certificates C1-C5 stand; `C_B^sep>1` at `m>0,L_x=4` remains `NUMERICAL`/`OPEN` uniformly.
- **earlier report:** 1D Ising exponential `p=1` `(X_avg)` theorem is `PROVED` and closes the prior `OPEN p=1` wording; uniform-in-`L` full `(H2)` remains `OPEN`.

---

## 2. C14 adjudications (higher chaos, character chaos, rigidity)

### 2.1 Product-Gaussian coherence `C=1`: earlier report proof valid; earlier report status stale
earlier report proves `R_coh(g)<=n'^3` for all mean-zero coarse `g` with exact Gram `K_{ij}=P(A_i union A_j)1[agree]-P(A_i)P(A_j)`, diagonal `d_i=P(A_i)(1-P(A_i))`, capacity `sum_{e in A_i,sigma_i(e)=s}u_i<=1`, and pair certificate
`C_ij:=sum_{e in A_i cap A_j,agree}(d_i/|A_i|+d_j/|A_j|)>=2K_ij`.
Referee audit of the proof: the reduction `K=P Q_A Q_B(1-P)` and the inequality `c(2^y/(c+x)+2^x/(c+y))>=2` with nonnegative numerator `(x-y)^2+(c-1)[c(x+y)+x^2+y^2]` are correct; the capacity summation yields `sum d_i u_i-u^TKu>=sum_{i<j}(C_ij-2K_ij)u_i u_j>=0`. Exact checks (including cross-`A` entry `1/8`) pass. **Ruling:** earlier report `PROVED` sharp `C=1` (testbed theorem) supersedes earlier report §0.5 "PROOF SKETCH WITH GAPS/OPEN" for full `C=1`. earlier report's cross-`A` Gram formula and two-edge transverse theorem remain valid independent results; `C=2`, `10/9`, `->2` remain refuted. C14 dossier C14-1 and earlier report/234/235/237 must quote earlier report's proof, not the stale earlier report status.

### 2.2 Higher-chaos SDPI: sub-legal L=4 vs legal L=8 (`ERRATUM`/`COUNTEREXAMPLE`)
- earlier report's all-chaos stabilization `(beta,delta^2,eps_D,ell,kappa)=(15/14,1/100,1/16,1/48,1/71)` is exact for the **sub-legal** torus `L=4,n=2` (`2n+4=8` required by legal window). It is not a legal-window theorem.
- At legal `L=8,n=2`, earlier report/earlier report/earlier report exact sectors shows `beta=23/22>29/28` at `m=3`, `299/280>29/28` at `m=4`; `eps_D=1/24>1/32` at `m=3`, `1/16>1/32` at `m=4`; while `delta^2=1/100, ell=1/48, kappa=1/71` through `m=6` still peak at `m=2`. Thus the report/C14 blanket "D=2 cumulative maxima at m=2" is **only sub-legal-L=4**; earlier report's wording "L=8 cumulative remain at m=2 anchors" is wrong (its own listed values `299/280,1/16` are m=4 values). Correct public statement: legal `L=8` cumulative `beta=299/280, eps_D=1/16` (m=4), `delta^2=1/100, ell=1/48, kappa=1/71` (m=2, through m=6).
- **earlier report Theorem A** proves for every legal-window sector `kappa<=1/(2n'^2)` all chaos (sharp asymptotic constant `1/2`, adjacent pair `kappa=1/[2(n'+2)^2-1]`, `n'^2 kappa->1/2`), so earlier report's "full all-chaos supremum CONJECTURE/OPEN" and dossier C14-7 must be updated to include this non-sharp all-chaos `PROVED` bound. earlier report's sharp fixed-`n` bound `1/[8(n+1)^2-1]` is `PROVED` for single-cluster/deterministic-cut sectors; coupled-cut Lemma L remains `PROOF SKETCH WITH GAPS` at that sharp constant (earlier report closes the all-sector weaker bound).
- earlier report's product-Gaussian `L=8` counterexample against blanket m=2 anchors is accepted; earlier report's synthesis saying cumulative D=2 maxima stabilize must include the L=4 sub-legal qualifier.

### 2.3 SU(2) Wilson rigidity: prompt hypothesis corrections
- **Positive counterexample accepted (`PROVED`/`COUNTEREXAMPLE`):** for `lambda>=2`, `D=1+6lambda^2`, `mu_lambda=(1/(2D))(delta_I+delta_-I)+(6lambda^2/D)(1+chi_1/lambda)dU` is a positive central probability measure with `r_1=3lambda/D`, `r_{2k}=1/D`, `r_{2k+1}=0 (k>=1)`, `W_n=0` all `n>=1`, non-Wilson, not centre-supported (earlier report; earlier report allows `|lambda|>=2`; earlier report realizes all `c in (0,1/25]`). Therefore unrestricted probability-measure `W_n=0` rigidity is **false**. The correct surviving theorem requires `r_n->0`/no centre atom/`L^1` density; earlier report's finite-zero-set branch (`W_n=0`, `r_n->0`, finite `{r_n=0}` => Haar/Wilson) is `PROVED` and consistent (the counterexample has infinitely many zeros and non-decaying even ratios). earlier report's positivity Hankel witness for bounded zero-pattern sequences is `PROVED`; its arbitrary infinite-zero classification remains `OPEN`.
- **earlier report/earlier report errata accepted:** earlier report Prop. 2.3(a) flat-angle density `(1/2pi)(1+a cos theta)dtheta` is not SU(2) Haar; for SU(2) Haar class function `q_a=1+a cos theta` gives `r_1=a/4`, `r_n=0 (n>=2)`, `W_1=a^2/8`, not the centre tail. earlier report's `W_1=-3a(1-a)` on `r_{2k}=1,r_{2k+1}=a` is an algebra error: actual `W_1=0` for all `a in [-1,1]`; `r_6=961/64` belongs to `N=2`, `N=1` gives `541/36`. earlier report needs the density/`r_n->0` hypothesis.
- **earlier report character-chaos monotonicity counterexample accepted:** `w=1-(1/8)chi_2>=5/8` strictly positive has `E[X^2]=7/8<1`, `E[X^4]=13/8<2`, variance gap `-1/8`; pointwise positivity alone does not give higher-character monotonicity; need `t_n>=0`.

---

## 3. C15 adjudication (single thread earlier report)

earlier report is the only C15 report (no dossier, 16 threads absent). Its exact compression theorem is valid finite algebra: `L^2=A' direct-sum A'^perp`, `Q=0,P=I,T_c=0` on `A'^perp`, hence `C_A^{min,full}=max(C_A^{min,gi},1/lambda_min^perp)` and `C_B^{min,full}=C_B^{min,gi}` above the floor. Referee exact recheck: `H^2(T^2,Z2)=Z2` has two cocycle classes (corrects earlier report's "four"); toy `2x2->1x1` rational brackets are internally consistent and `S_gi(1,1)` twisted positive while untwisted negative at `m=1/2,4/5`; `lambda_min^perp<1` gauge-artifact witness stands. Labels: finite-toy `PROVED`/`NUMERICAL` only; no actual Wilson claim. **Coverage flag:** provisional acceptance pending replication; C15 not fully staffed.

---

## 4. C16 adjudications (O4c/LOC2/c2/B_L/history/B_eff)

### 4.1 earlier report Lemma 1 is false; earlier report wins over earlier report
earlier report's top-spike sequence `Delta_j^{(N)}=1` on `N-floor(sqrt N)<=j<N`, else `0`, has bulk `[eps N,(1-eps)N]` identically zero for every fixed `eps>0`, yet `W_N(Delta)=sum_{m=1}^{floor sqrt N}1/(h+Am)~(1/(2A))log N`. **Ruling:** earlier report Lemma 1 is **false as stated**. earlier report §1.4 point 2 (claiming the hypothesis implies pointwise convergence via `N=2j`) is **wrong**: that controls only the diagonal `Delta_{N/2}^{(N)}`, not fixed-`j` pointwise limits. earlier report's own Theorem 1(i)-(ii) (pointwise/bounded-partial-sum criteria) and Theorem 2 (Cesaro block counterexample) are correct; its late-boundary proof diagnostic is correct. earlier report's logged exact `W_100` fraction does not equal the `h=A=1,N=100` top-spike sum `H_11-1=55991/27720` (minor numeric typo in its log; positivity and asymptotic remain correct). Public chain must use Theorem 1(i)-(ii)/Abel, not the false bulk lemma.

### 4.2 Period-orbit, moving CFN, and exact classification (consistent across C16/C17)
- earlier report Theorem 1 (`PROVED`): for `p`-periodic affine contraction `F_k(x)=M_kx+g_k`, `||M_k||<=rho<1`, the bounded periodic coboundary coefficient is `B_orb=(1/p)sum c_k(delta_k^*)` (period orbit `delta_k^*`), unique; explicit `a_k` quadratic works. earlier report §3.1 explicit coboundaries `a_0^+ = -2delta`, `a_1^+ = 1/2-2delta`, `a_0^- = 2delta`, `a_1^- = -1/2+2delta` are correct for the affine maps `x/2+1/2`, `x/2`; the report's shorthand `a_{k+1}(F_k delta)` must be written with the translation `+G_k` to avoid a convention ambiguity (no effect on B_orb).
- This is consistent with earlier report Theorem M2 for `F_k(delta)=lambda delta` (`F_k(0)=0`): exact bounded moving coboundary iff centered partial sums `sum_{k<N}(b_k-B)` bounded; periodic `b_k` gives period mean `B`; block drift has unbounded partial sums and no bounded coboundary. earlier report Theorem 1 (power-bounded `M`, `1 notin sigma(M)`, explicit O_h(1) bound) and Theorem 2 (`PROVED-CONDITIONAL` on `(LIN_pb)+(QM)`) stand; earlier report's affine-quadratic classification (`Q_{avg,u}` obstruction; repeated-angle `bar Q_theta equiv 0` replacing trace criterion) is `PROVED`, and its `(SI+)`-compatible Gaussian model with quadratic `c_2(R)=(c+R)^2+s` gives `B_eff(Delta)=9/100+Delta^2` straddling `B_L(13)` - `(SI+)` alone does not give history independence; contraction or quadratic-channel closure is indispensable.
- earlier report repeated-angle counterexample `M=diag(J90,J90)`, `Q=x_1x_2+y_1y_2` (trace zero but `Q(M^j A)=1`) is accepted as `COUNTEREXAMPLE` to earlier report's trace-only criterion; corrected criterion is `Q_{avg,theta} equiv 0` on each isotypic component `W_theta`.

### 4.3 O4c/N_b/torus-split/conditional branch reconciliation
- earlier report torus-split `ell^{24}->ell^{30}` erratum is accepted (`c_2=sum_{x in T}x_mu x_nu partial_0 partial_x z_2` adds `O(ell^4)` background points weighted `O(ell^2)`); exponential decay/`kappa_V>0` unchanged; all explicit `ell^{24}` constants must be corrected.
- earlier report exponent erratum `(15j-70)/16` instead of `(7j-35)/8` for the `N_b^{6+j/2}g^j` route is accepted as non-propagating (both positive for `j>=6`); `a=3`/`log^20` is the conditional row-sum route, distinct from the `N_b^2 L_N^3`/asymptotic `32->30` route (earlier report). Do not quote `M=32` or `20` as sharp without naming the row-sum/`B3(a,b)` inputs. earlier report/260/273 use `M=32` as a chosen non-sharp remainder exponent; that is consistent when labeled non-sharp.
- Real-balanced `23/463/271` combinatorics, constants `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121`, `B_L/A_L=17/(11pi^2)` are confirmed; no stale `17/(22pi^2)`.

---

## 5. C17 adjudication (single thread earlier report)

earlier report is the only C17 report (no dossier, 16 threads absent); provisional acceptance. Its `PROVED` results:
- **Theorem M1** normalized moving-CFN needs no `a_k(0)=0`; requiring it is inconsistent with the periodic rescue (`a_odd(0)=-1/4`). Explicit `C_v` and uniqueness of `B` are correct; `a_k(0)=0` obstruction is a valid `COUNTEREXAMPLE` to the old normalized statement.
- **Theorem M2** exact scalar affine-quadratic classification `S_N=sum_{k<N}(b_k-B)` bounded iff bounded moving coboundary; periodic mean, zero-mean primitive, block drift no-go; verified with exact checks.
- **Sharp asymptotic `(SI+)`:** rates `u_k^{-1}(1+log u_k)^beta` absorb iff `beta<=32` at `M=32`; `alpha<1` and `alpha=0` fail at fixed early steps; tube-uniformity counterexample `c_{2,k}(0)=1/20`, alternating slopes gives `B_eff=2/5,1/5`; stationary vs moving CFN adjudication.
- **Sharp Abel lemma** `|sum eps_j/v_j|<=2M/h` with exact extremal `eps_0=-M`, `eps_{N-1}=2M`; transient saturated model `c_{2,k}=B_L-2^{1-k}`, partial sums `4(1-2^{-N})` (with k=0..N-1 indexing), minimax `1`, moving coordinate `a=-2delta`, `k_*=0` at `M=32,u_0=200` (inherited `k_*=55` erratum correct).
- **`L_min` clauses** and dependency DAG are conditional sufficiency with model-class witnesses; no clause follows from others. Actual Wilson `(SI+)`, `B_eff<=B_L`/`=B_L`, transient constancy, literal L10/E1 remain `OPEN`.

---

## 6. Integrator corrections (priority order)

1. **earlier report all-`d` singleton-max:** remove `PROVED`; commit errata that Lemma D is false (earlier report counterexample), earlier report §1.1 audit is wrong, earlier report/earlier report/README carried the invalid line; keep single-link constant, d=1/collinear, and earlier report two-link theorem.
2. **C14 dossier:** set C14-1 to earlier report proof (`C=1`, sharp); mark earlier report full-C=1 status superseded; fix higher-chaos C14-7 to distinguish sub-legal `L=4` all-m stabilization from legal `L=8` m=4 `beta/eps_D` cross; add earlier report all-chaos `kappa<=1/(2n'^2)` and earlier report legal `L=8` table; fix earlier report wording.
3. **Rigidity public text:** state `W_n=0` + `L^1`/`r_n->0` (or finite zero set with decay, earlier report) only; quote `mu_lambda` positive zero-tail counterexample; add earlier report flat-angle erratum and earlier report `W_1`/`r_6` errata.
4. **Dobrushin:** publish corrected thresholds: hidden-only `J<(1/4)ln3` (`lambda=sqrt3` for `lambda=e^{2J}`, not `3`), equal-coupling joint `J<(1/4)ln(5/3)`; correct earlier report's `lambda=3` table label and earlier report's `lambda=3` convention; earlier report's earlier report erratum accepted.
5. **C13 constants:** earlier report `d=1` `C_sec` limit `2(2-rho)/(1-rho)` (`6` at rho=1/2), not `4/(1-rho)`; earlier report finite formula and blow-up stay. Keep earlier report/earlier report/earlier report labels; note earlier report `C_B^sep` numeric only.
6. **C16/mass-gap route:** retract earlier report Lemma 1 (`COUNTEREXAMPLE` earlier report); retract earlier report §1.4 claim that statement survives; adopt `ell^{30}` torus polynomial; adopt `(15j-70)/16` erratum; separate conditional `a=3/log^20` row-sum branch from `N_b^2L_N^3`/`32->30` branch; do not quote `M=32`/`20` as sharp.
7. **C15/C17 coverage:** earlier report and earlier report are single-thread provisional results; no C15/C17 dossier exists; do not treat as replicated campaign closure. All actual 4D SU(2) Wilson targets and Clay remain `OPEN`.

---

## 7. Final labels (once)

`PROVED`: finite/model-class theorems and exact arithmetic listed above (earlier report ladder lower bounds/`D_x=0`; earlier report tube `C_A^min<=1`; earlier report 1D Ising exponential `p=1`; earlier report two-link tail dominance; earlier report product-Gaussian coherence `C=1`; earlier report all-chaos `kappa<=1/(2n'^2)`; earlier report finite-zero rigidity; earlier report positivity witnesses; earlier report Banach theorem; earlier report monotone/coboundary/Blaschke; earlier report periodic-orbit theorem; earlier report affine-quadratic classification; earlier report M1/M2/Abel/transient; earlier report finite-toy compression/rational brackets; referee exact checks 609/0).
`PROVED-CONDITIONAL`: earlier report Theorem 2 on `(LIN_pb)+(QM)` and named readings; earlier report/C16/C17 conditional chains; earlier report conditional row-sum/exponent-20 reconciliation; earlier report `L_min` sufficiency.
`COUNTEREXAMPLE` (model-class): earlier report Lemma D; earlier report `(LD)` AR(1); earlier report hidden-ladder H2 divergence; earlier report/Dobrushin earlier report joint threshold; earlier report/231/233 positive `W_n=0` non-Wilson law; earlier report legal `L=8` m=2-anchor failure and character monotonicity reversal; earlier report bounded nonpositive zero patterns; earlier report bulk lemma/repeated-angle trace; earlier report `(SI+)` history dependence; earlier report local/periodic `B_orb`; earlier report `a_k(0)=0` obstruction and saturated transient.
`ERRATUM`: earlier report Lemma D/all-d proof; earlier report/earlier report/earlier report audit line; earlier report/earlier report Dobrushin threshold conventions; earlier report earlier report joint threshold (accepted); earlier report `4/(1-rho)`; earlier report `L=8` wording; earlier report flat-angle density; earlier report `W_1`/`r_6`; earlier report Lemma 1; earlier report §1.4 point 2; earlier report `ell^{24}->ell^{30}`; earlier report `(15j-70)/16` and minor exact `W_100` value; earlier report inherited `k_*=55->0`; earlier report period-mean scope.
`NUMERICAL`: C15 twist/tube brackets (`C_B^sep` probe), earlier report/209/214 finite display tables not needed for proofs, earlier report finite-shooting displays.
`OPEN`: actual 4D SU(2) Wilson `(H2)`, `(X_avg)`, `(BL)`, `(LD)`, `(SC)`, `(O4c)`, `(SI+)`, `B_eff<=B_L`/`=B_L`, history independence, Smith `E`, mass gap; earlier report all-d singleton-max beyond two links; earlier report uniform `C_B^sep`; C15/C17 unstaffed threads.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
