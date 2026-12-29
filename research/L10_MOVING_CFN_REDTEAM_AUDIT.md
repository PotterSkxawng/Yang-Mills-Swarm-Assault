# Red-team audit of two-scale/multi-scale moving CFN, weighted forcing, currency, and the actual-Wilson autonomy reading

## Integrator card

- **Exact claims and labels.**
  1. `COUNTEREXAMPLE` / `ERRATUM` (abstract two-scale moving-CFN class, not 4D Wilson): the earlier report Theorem 1 threshold at `U_*` only and the consequent step bounds `u_{k+1}>=u_k/2`, `|u_k-u_{k+1}|<=K` are false as stated for `M=32` when `U_*<e^{M/2-1}`. Certified rational counterexample: `A=10^-8`, `U_*=1`, `M=32`, `C_r=A/(8*2^32)`, `r_0=3u_0/5`, `u_0=3269017`, all other constants zero; all printed thresholds and the residual bound hold, yet `u_1/u_0=0.4<1/2` and `|u_0-u_1|/K>10^14`. Independent confirmation of the threshold erratum and of the earlier report `exp(M/2-1)`/`Phi(U_*)` repair; repair excludes this witness and costs nothing on the route (`U_*~10^29.8 >> e^15`).
  2. `PROVED` (abstract Master Theorem, repaired threshold), with **proof-line errata**: earlier report's Master Theorem final constant `C_w` remains valid, but its displayed conversion `u_k<= (4/3)w_k => u_k^-2 <= (16/9)w_k^-2` is the wrong direction; the actual hypotheses give `3u_k/4<=w_k<=5u_k/4`, hence `u_k^-2 <= (25/16)w_k^-2 < (16/9)w_k^-2`. Thus `16/9` is valid but not "already optimal", and may be replaced by `25/16`. Also `(1+log w_k)^M>=1` fails for `w_k<1` when `0<M<2+2log(4/3)≈2.575` (e.g. `w=3/4,M=2`: `0.507<1`), so the proof must replace it by `max(1,(1+log w_k)^M)` or check `w<1` separately (no counterexample to the final `C_w` was found in admissible spot checks); the uniqueness summation uses `2C_a` where `|h_N-h_0|<=4C_a` is the actual bound (non-load-bearing).
  3. `ERRATUM` (quantifier/constant wording, abstract): earlier report Theorem 2's coupling-rate "iff" is true only as a uniform statement over all defects with `|eps_k|<=omega(u_k)`; for a fixed defect `eps_k==0`, `omega(v)=1/log v` makes the sum diverge while accumulated forcing is `0`. earlier report Corollary 2.2's "without changing `C_v`" is false when absorbing `Delta_k/u_k` into `r_k`: `C_r -> C_r+C_Delta`, `M -> max(M,M_Delta)`, and `C_v` must be re-evaluated.
  4. `ERRATUM` / live coordination conflict (`M=20` vs `M=32`): earlier report and earlier report declare `M=20` the canonical C12-L4 currency and say C12-L4 "must be stated at `M=20`"; earlier report's L1 conditional theorem and earlier report still state `M=32` constants. The Master Theorem is valid for arbitrary `M>=0`; `M=20` (row-sum `(LOC2*)` branch) and `M=32` (polydisc/Smith fallback) are two conditional branches, not a single sourced exponent. `must` is overstrong until the row-sum readings are accepted; route must be named on every card.
  5. `PROVED-CONDITIONAL` (C12-L1, abstract + printed line audit), with **scope erratum**: earlier report's autonomy line-lock supports actual-Wilson `(SI+)` only after adjoining the new unit-lattice kernel reading `(K)` to the named Smith/Balaban readings. `(K)` is not an explicit printed formula (earlier report §4.2 admits this); the claim that "no separate autonomy estimate remains as an open leaf" is therefore overstated: the autonomy leaf is reclassified as the retained open reading `(K)`, not discharged from print. earlier report row 3's `PASS` on `C_v` also inherits the `U_*`-only margin gap healed in earlier report/228; its conditional theorem must import the uniform margin. Theorem D1 (leading-level `(SI+)_as` collapse) is valid subject to the `u`-independent leading-coefficient split.
  6. `OPEN` (actual 4D SU(2) Wilson): literal L10, `(E1)`, actual-Wilson `(SI+)`/moving coboundary, actual `b_k^0=c_{2,k}^0(R_*^G)`, `B_eff<=B_L`/`=B_L`, transient centering, mass gap. No 4D Wilson theorem or counterexample is claimed.
- **Scope:** abstract difference-equation/model-class counterexamples and proofs; line-locked source/formula audit of report and report C12 reports. All model-class counterexamples are explicitly not 4D Wilson counterexamples.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ_2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`; key audit constants `C_M=max(25/16,κ^M)`, `κ=1/(1+log(3/4))=1.4038675166…`, peak `u=e^{M/2-1}` (`e^15=3.269017×10^6` at `M=32`, `e^9≈8103` at `M=20`), `Phi(e^15)=(M/2)^M e^{2-M}=16^32 e^{-30}=3.184×10^25`; counterexample `u_0=3269017`, `r_0=3u_0/5`, `K=10^-8+A/(8*2^32)`, `r_0/K>10^14`.
- **Files:** `REPORT.md`; `CLAIM.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads only the named source reports for line-lock assertions); `checks.log` (**SUMMARY PASS=59 FAIL=0 TOTAL=59**).
- **One-line public summary:** Independent red-team audit of the C12 moving-CFN chain confirms the repaired multi-scale Master Theorem but records an explicit two-scale margin counterexample, proof-line conversion and quantifier errata, an `M=20`/`M=32` currency conflict, and the fact that the actual-Wilson `(SI+)` claim still rests on a newly named, unprinted kernel-autonomy reading.
- **Opening exploited:** the report C17 two-scale/weighted-forcing/scalar-reduction corpus (`earlier report/276/277/284/286/289`) and the newly landed report claims on C12-L4 (`earlier report`, `earlier report`, `earlier report`) and C12-L1 (`earlier report`, `earlier report`), audited adversarially for quantifiers, constants, uniformity, circularity, and inherited source fidelity.
- **Ledger item moved:** `C12-L4` and `C12-L1` - red-team verdict: Master Theorem abstract statement survives with proof-line errata and a live currency inconsistency; earlier report threshold and several inherited wording claims are explicitly corrected; earlier report `(K)` retained as a new open reading; actual-Wilson L1/L4 remain `OPEN` (no 4D input discharged).

## 1. Opening -> result -> ledger status change

The campaign entered report with C12-L4 (`Two-scale/multi-scale moving CFN, weighted forcing/autonomy, O(u^{-1} log^M u)`) and C12-L1 (`Actual-Wilson (SI+)/(SI+)_as^{32} or bounded moving coboundary`) both `OPEN`. During this lane, earlier report landed a Master Theorem for L4 (repaired threshold, `C_w`, `M=20` claim), earlier report landed an autonomy line-lock claiming C12-L1 `PROVED-CONDITIONAL` with `(K)`, earlier report landed the sharper `C_v` and margin counterexample, and earlier report/231 adopted conflicting `M=20`/`M=32` conventions. This red-team report attacks those claims directly:

- **C12-L4:** The abstract multi-scale Master Theorem is **not refuted**; its repaired threshold is adequate and its `C_w` inequality is valid. Its printed proof of the `(16/9)` conversion is invalid (wrong direction), its optimality claim is false (`25/16` is sharper), and two minor non-load-bearing slips remain. The inherited earlier report two-scale theorem is refuted as stated by an explicit rational witness; the earlier report repair closes it. Currency must be stated per branch (`M=20` row-sum vs `M=32` polydisc): the claim that L4 "must be stated at `M=20`" conflicts with still-live `M=32` C12-L1/L3 reports and is overstrong.
- **C12-L1:** earlier report's autonomy theorem survives as `PROVED-CONDITIONAL` **with `(K)` retained as an independent open reading**; `(K)` is not an explicit printed formula in Smith and cannot be absorbed into the pre-existing named readings without saying so. The "autonomy leaf closed" wording and row-3 `PASS` on the old pointwise margin are corrected; earlier report/earlier report's uniform-margin repair must be imported.

## 2. Explicit counterexample to the inherited two-scale threshold (earlier report)

### 2.1 Data and verification of every hypothesis

Take the abstract real scalar model of earlier report Theorem 1 (`E=R`, ball `B_1`):

```
M = 32,  A = 10^-8,  U_* = 1,  E = C_a = C_c = C_theta = 0,  B = 0,
C_r = A / (8 * 2^32) = 10^-8 / (8 * 4294967296) = 2.9103830456733704e-19,
delta_0 = 0,  F_k(delta) = delta/2  (rho=1/2),  Psi_k = 0,  a_k = 0,  c_k = 0,  alpha_k = 0.
```

Then `(M0)` holds with `alpha=0`; `(M1)` holds with `c=0` and `|r_k|<=C_r u_k^-2(1+log u_k)^32`; `(M2)` holds with `r=1`, `rho r+C_psi/U_*=1/2<=1`; `(MC)` holds with `a=0`, `B=0`, `theta=0`. The printed threshold components are `max(1, 2Δ=0, 4(A+E+C_a)=4e-8, 4(|B|/A+Δ)=0, 3A=3e-8)=1=U_*`. The printed constant is `C_v=4*2^32*C_r=A/2`, so `C_v U_*^-2(1+log U_*)^M=A/2` holds with equality.

Choose the rational point `u_0=3269017` (`ln u_0=14.999999886…`, just below `15=log e^15`) and the rational remainder

```
r_0 = (3/5) u_0 = 1961410.2,     r_k = 0 for k>=1,     c_k = 0.
```

A rational lower bound `ln(3269017) > LB` is computed in `checks.py` by a positive-term atanh series (`LB=14.999999886…`), giving `C_r u_0^-2 (1+LB)^32 = 9.2673e6 > r_0`. Hence `|r_0| <= C_r u_0^-2(1+ln u_0)^32` holds exactly (the verifier checks the strict rational lower bound, no floating point). The orbit is exact rational:

```
u_1 = u_0 - A - r_0 = (2/5)u_0 - A = 1307606.8 - 1e-8 > 0,
u_2 = u_1 - A > 0,
```

both `>=U_*=1`, so `0<=k<=2` is a finite tube orbit.

### 2.2 Consequence

```
u_1 / u_0 = 0.4 < 1/2,
|u_0 - u_1| = A + r_0 = 1961410.2 > K = A + C_r = 1.0000000000000001e-8,
```

with ratio `>1.96e14`. Both displayed conclusions of earlier report Theorem 1 (`u_{k+1}>=u_k/2`, `|u_k-u_{k+1}|<=K`) fail; the orbit still stays above `U_*`, so this witness refutes the comparability/step-size claims (a negative jump or larger `r_0` can also exit the tube). The `e_k` residual inequality itself still holds at this step (`r_0=1.96e6 < C_v u_0^-2(1+LB)^32=1.592e17`).

The defect is structural: `phi(u)=u^-2(1+log u)^M` has derivative `phi'(u)=phi(u)[M/(1+log u)-2]/u`, so it increases on `(1,e^{M/2-1})` and peaks at `u=e^{M/2-1}`. At `M=32`, `phi(e^15)=16^32 e^{-30}=3.184e25`, while `phi(1)=1`; the ratio to `phi(4)` is `4.17e14`. The same nonmonotonicity underlies the earlier report/earlier report findings. **Independent confirmation and repair:** adding `U_*>=e^{M/2-1}` (or replacing `phi(U_*)` by `Phi(U_*)=sup_{u>=U_*} phi(u)`, which equals `(M/2)^M e^{2-M}` below/at the peak) excludes this witness; on the actual route `U_*~10^29.8 >> e^15`, so the repair costs nothing numerically. The existing earlier report §3 witness is different (`A=1,U_*=4,u_0=16,r_0=-3`, negative jump); the present witness is independent and also refutes the upper comparability claim rather than only `|du|<=K`.

## 3. Red-team audit of earlier report Master Theorem

earlier report §2 proves: under `(M0)-(M3)`, the repaired threshold `(T*)` including `U_*>=exp(M/2-1)`, and the uniform margin `(M*)`, the coordinate `w_k = u_k+alpha_k+(a_k+sigma_k)/u_k-S_k` obeys

```
w_k>=u_k/2,  |w_k-u_k|<=Delta+F_w,  |u_j-u_{j+1}|<=K,  u_{j+1}>=u_j/2,
w_{k+1}=w_k-A-B/w_k+e^w_k,  |e^w_k|<=C_w w_k^-2(1+log w_k)^M,
```

with `C_w=(16/9)[2DK+4|B|(K+Delta)+(1+log(4/3))^M(C_r+2C_theta)]+2|B|F_w`, `Delta=E+C_a+F`, `D=C_a+C_c+F`, `K=A+2E+(C_c+2F)/U_*+2F_w+C_r U_*^-2(1+log U_*)^M`.

### 3.1 What survives

- The exact `w`/`v^0` identities (2.1)-(2.2) are correct; the `eta_k` and `sigma` differences cancel as claimed.
- Under `(T*)`: `|v^0-u|<=Delta<=u/4`, `|w-u|<=Delta+F_w<=u/4`, so `3u/4<=w<=5u/4`; `beta in [A/2,K]`; `|u_k-u_{k+1}|<=K<=U_*/2<=u_k/2`; all step comparability claims hold.
- The residual bound `|e^0|<=[2DK+4|B|(K+Delta)]u^-2+(C_r+2C_theta)u^-2(1+log u)^M` is correct, and `|B S/(w v^0)|<=2|B|F_w w^-2`.
- Therefore `C_w` is a valid constant (the `16/9` factor is conservative; see below). Numerical/adversarial tests in earlier report (`M=0` rational orbit `C_w=178487/187500`, `max |e^w|w^2=0.020676`) are consistent; our checks independently verify the rational value and the test formula.

### 3.2 Errata requiring correction in earlier report

1. **Wrong-direction conversion and false optimality (line 119/131).** earlier report writes: "Now `u_k <= (4/3)w_k` ... so `u_k^-2 <= (16/9)w_k^-2`." This implication is false: `u<=4w/3` gives `u^-2 >= (9/16)w^-2`. Exact counterexample to the implication: `u=3,w=5` satisfies `u<=4w/3=20/3` but `u^-2=1/9 > 16/225=(16/9)w^-2`. The intended conclusion does follow from the other side of comparability: `w<=5u/4 => u>=4w/5 => u^-2 <= (25/16)w^-2`, and `25/16=1.5625 < 16/9=1.7778`. Thus:
   - the final `C_w` with `16/9` is valid (conservative);
   - the sentence in Remark (i) that `(16/9)` is "already optimal for the ratio `u_k<=(4/3)w_k`" is false: the correct sharp factor from the stated `|w-u|<=Delta+F_w<=U_*/4<=u_k/4` is `25/16`, and replacing `(16/9)` by `25/16` in `C_w` (both the bracket and the `2|B|F_w` term is outside) still gives a valid (sharper) constant. The same direction error was already exposed for earlier report by earlier report/earlier report; earlier report repeated it.
2. **False log-factor lower bound for `w<1` (line 121).** The line uses `(1+log w_k)^M>=1`. When `U_*=1` is allowed and `w_k` can lie in `[3/4,1)` (e.g. `M<=2`, since `exp(M/2-1)<=1`), this is false: at `w=3/4,M=2`, `(1+log w)^2=0.5074<1`; more generally the log-conversion inequality `(1+log u)^M <= (1+log(4/3))^M(1+log w)^M` also fails for `w<1` (at `w=3/4,u=1`, `1 > 1.2877*0.7123=0.9173`). The proof must replace `(1+log w_k)^M` by `max(1,(1+log w_k)^M)` or verify the joint ratio directly in the `w<1` region. We did not find a counterexample to the final `C_w` constant in admissible spot checks (`M=0,1,2` and earlier report's rational orbit); the displayed line alone does not prove it.
3. **Uniqueness summation constant (line 129).** With `h_k=a'_k-a_k`, `|h_k|<=2C_a`, so the summed left side satisfies `|h_N-h_0|<=4C_a`, not `2C_a`; the printed `|B-B'|N<=2C_a+2C_theta sum...` should read `4C_a+...`. The conclusion `B=B'` is unaffected since `sum u_k^-1(1+log u_k)^M=o(N)` on the stated depth-uniform tube.
4. **Currency conflict (`M=20` vs `M=32`).** earlier report §4 is labelled "sourced `M=20`" and says "C12-L4 must be stated at `M=20`". The row-sum transfer `M(a)=4a+8` with `a=3` indeed yields `M=20` under the row-sum `(LOC2*)` readings, while the polydisc/Smith branch yields `M=32`; earlier report explicitly says to cite `M=20` for row-sum/`LOC2*` and `M=32` only for polydisc/Smith-route statements, and to state the route. earlier report's C12-L1 conditional theorem and earlier report still display `M=32`/`C_v^(32)`; earlier report adopts `M=20` canonical with `M=32` fallback. Since earlier report's abstract theorem is valid for every `M>=0` with explicit constants, the correct adjudication is: **both branches are conditional; the Master Theorem holds for each `M`; "must at M=20" is overstrong unless the row-sum readings are accepted, and all cards must display the route and matching exponent.** No numerical or logical inconsistency in the theorem itself, but a live cross-lane contradiction in C12-L4/L1 constants.

## 4. Other inherited L4 errata

1. **earlier report Theorem 2 coupling-rate "iff" quantifier.** The theorem states that for fixed `eps_k` with `|eps_k(R)|<=omega(v_k)`, accumulated forcing is bounded "iff `sum_m omega(h0+A m)/(h0+A m)<∞`". A fixed defect `eps_k==0` satisfies the bound with `omega(v)=1/log v` (`v>1`), has accumulated forcing identically `0`, yet `sum 1/((m+1)log(m+1))` diverges (partial sums `2.325, 3.015, 3.421` at `N=10^2,10^4,10^6`, growing like `log log N`). The "iff" is correct only if read uniformly over all admissible defects with `|eps|<=omega` (saturating `eps=omega` realizes divergence); for a single defect it must be "if the sum converges then bounded; sharp when saturated". This is a quantifier clarification, not a failure of the coarse suffices.
2. **earlier report Corollary 2.2 "without changing `C_v`".** Absorbing a Jacobi/state-independent `Delta_k/u_k` with `|Delta_k|<=C_Delta u_k^-1(1+log u_k)^{M_Delta}` into `r_k` changes `C_r -> C_r+C_Delta` and `M -> max(M,M_Delta)`. Hence `C_v` changes both through the additive `C_r` and through `2^M` (and thresholds change); at the rational test point `A=2/5,B=1/16,C_c=13/80,C_a=1/10,M=0`, `C_r:0->1/10` moves `C_v` from `478/675` to `598/675`. The corrected wording is "`C_r' = C_r+C_Delta`, `M' = max(M,M_Delta)`, re-evaluate `C_v`"; no structural theorem is lost.
3. **earlier report uniqueness proof assumes `Psi_k(0)=0`** (earlier report §2 line 113) while its setting only assumes `sup||Psi_k||<=C_psi/u_k`; evaluating the `d`-difference at `delta=0` gives `d_{k+1}(Psi_k(0))-d_k(0)`, not `d_{k+1}(0)-d_k(0)`. Example: `d_{k+1}(delta)=delta`, `d_k=0`, `Psi_k(0)=1/10` gives LHS `1/10` vs `0`; the omitted term is bounded by `Lip(d)C_psi/u_k`. earlier report's proof handles this correction; earlier report's uniqueness proof along the orbit avoids the issue. Non-load-bearing repair: add the Lipschitz correction.
4. **earlier report proof-line coefficient (already noted by earlier report):** the line `|B(1/v_k-1/u_{k+1})|<=2|B|(K+Delta)u_k^-2` does not follow from `v_k,u_{k+1}>=u_k/2` alone (which gives `4`), though earlier report's 30,000-sample stress finds ratio `<=0.712<1` and the final constant survives. Our counterexample in §2 refutes the stronger threshold claim, not this constant.

## 5. Red-team audit of earlier report C12-L1 autonomy claim

earlier report Theorems A/C/D are exact abstract statements; Theorem A (`(K)` => `(SI+)` => bounded moving coboundary) is algebraically correct; Theorem D1 (tube-uniform `O(u_k^-1(1+log u_k)^M)` bound on the `u`-independent leading coefficient `c_k^0` forces `c_k^0=c_2` by exact shooting) is valid; Theorem B is a line audit of Smith's `sec03.tex`. The red-team verdict:

1. **`(K)` is a new named reading, not a printed formula.** earlier report §4.2 explicitly admits: "The only statement not written as an explicit formula in Smith is that the covariance/vertex/old-activity functionals in `(B3)(b)` are the same functions ... because `C^{(k)}` carries a superscript ...". Reading `(K)` is therefore an independent autonomy input, not a consequence of the existing lines and not one of the pre-report named readings `(B1)-(B3)(d),(B5'),(F1-lin),(CH2),(O4a),(O4b+),(O4c)/(LOC2*)`. The current ledger correctly lists "named Smith/Balaban readings + kernel reading (K)" for C12-L1; earlier report's own headline "no separate autonomy estimate remains as an open leaf" should be corrected to "autonomy reclassified as retained open reading `(K)`". Under the corrected ledger wording, `PROVED-CONDITIONAL` survives; unconditional actual-Wilson `(SI+)` stays `OPEN`.
2. **The `(K)` package under-specifies the state.** The source line `A_k(V)=-g_k^{-2}A(U_k(V))+E_k(U_k(V))` writes a step-indexed background lift `U_k(V)` and history-dependent increments `β_{k+1}(g_0,...,g_k)`. To derive `c_{2,k}(R)=c_k(R)` as a function of the current tail coordinate alone, one needs autonomy of the background lifting `U_k` and Markov factorization of the inherited effective action `E_k` into the current state, not only equality of the covariance/vertex symbols in `(K)`. These should be listed as part of `(K)` (or as residual leaves) before claiming the autonomy line-lock is complete.
3. **Stale `PASS` on the old `C_v` margin.** earlier report row 3 marks the sharpened `C_v=(16/9)[...]` formula "PASS" under margin `A_L-C_c/U_*-C_r U_*^{-2}(1+log U_*)^M >= A_L/2`. This pointwise-at-`U_*` margin has the same unimodality gap repaired in earlier report/228: at `M=32`, `A=3/10`, `U_*=1`, `C_c=0`, `C_r=1/10`, the margin at `U_*` holds (`1/5>=3/20`), but at `u=e^15`, `C_r u^-2(1+log u)^32 > 3.184e24 >> A/2=0.15`. The `PASS` should be conditional on importing the uniform margin `C_c/U_*+C_r Phi(U_*)<=A/2` (or `U_*>=e^{M/2-1}`). The final constant is valid under the repaired margin; the displayed hypothesis is not.
4. **M=32 in L1 vs M=20 in L4.** earlier report's conditional theorem uses `M=32` and `C_v` with `2^M`; earlier report/235 declare `M=20` canonical. Since `(K)` route uses Smith's `O(g^2 log^20)` / polydisc fallback conventions, the two lanes must state their exponent explicitly; no single exponent is simultaneously "the sourced" one without the route hypothesis.

## 6. Reproducibility

From the campaign workspace:

```
python3 the working archive/earlier report/checks.py > the working archive/earlier report/checks.log 2>&1
tail -1 the working archive/earlier report/checks.log   # SUMMARY PASS=59 FAIL=0 TOTAL=59
```

Coverage:
- **S0/S1:** rational atanh lower bound for `ln(3269017)`; exact verification of every earlier report hypothesis and threshold at `M=32,A=10^-8,U_*=1`; `r_0=3u_0/5` within the allowed bound; `u_1/u_0=0.4<1/2`; `|u_0-u_1|/K>1.9e14`; residual `e_k` bound still holds; peak ratio and route comparison.
- **S2:** exact `u=3,w=5` counterexample to the printed `16/9` implication; actual `25/16` factor and its validity (`25/16<16/9`).
- **S3:** `omega=1/log v` divergence partial sums and `eps=0` boundedness (quantifier erratum).
- **S4:** `Psi_k(0)!=0` uniqueness evaluation missing-term example.
- **S5:** `C_v` changes `478/675 -> 598/675` under `C_r:0->1/10`; `2^M` shift.
- **S6:** line-lock of task/LANES/LEDGER assignments (current ledger `earlier report` X1 on L1/L4, statuses `PROVED-CONDITIONAL`/`PROVED` abstract with actual Wilson OPEN); exact source-line strings in earlier report/277/284/286.
- **S7-S11:** earlier report conversion direction and `16/9` non-optimality; `(1+log w)^2<1` at `w=3/4`; uniqueness `2C_a` factor; live `M=20`/`M=32` conflict across earlier report/228/231/235; earlier report `(K)` new-reading scope and margin-at-peak counterexample; repair `e^15` and `Phi` formula verification.

## 7. Limits and credits

- **Actual 4D SU(2) Wilson status:** unchanged `OPEN` for literal L10, `(E1)`, `(SI+)`/`(SI+)_{as}^{32}`/moving coboundary, actual scalar sequence `b_k^0`, `B_eff<=B_L`/`=B_L`, transient centering, named readings and `(K)`, UV transfer and mass gap. No model-class result here is a 4D Wilson theorem or counterexample.
- **External credits:** inherited from the seed reports (Smith Zenodo `10.5281/zenodo.24094979`, CC-BY-4.0, unrefereed conditional source; Balaban RG papers; an external public claim `yang-mills-group/YM` commit `319ecd5…` Apache-2.0 existence only; other comparators as listed in the seeds). No unlicensed material copied; no external source used as a new proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
