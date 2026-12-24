# Adversarial Audit: Positive-Transfer Monotonicity Gap and Live Exact-Claim Rechecks

## Integrator card

- **Exact claims/labels:**
  1. `PROOF GAP REPAIRED` + `ERRATUM` (abstract positive-transfer proof text, not a counterexample to the theorem): the written sufficiency proofs in the positive-transfer threshold note infer `X <= x` from `g(X) <= g(x)` by global monotonicity of `g(u)=2u-log(1+(e^u-1)^2)`. `g` is strictly increasing only on `[0,ln 2]`; `g(u)=g(x)` has a second root `u_2=9.010974381814657...` and `g(u)=1/4097` has a second root `u_M=9.011157448175739...`. The inference is invalid as written because it lacks an a priori `X_f < ln 2`. The statements `(0.1)` consequence, `(CB1-X sharp)` `2 delta-C >= eps_c`, and `(CB1-psi)` survive with one added line: since `r_i in [0,1]`, `x_i=r_i^T in [0,1]`, hence `q=sum x_i^2 <= sum x_i = s`; for `s>=1` (`X>=ln 2`), `psi=2X-log(1+q) >= 2X-log(1+s)=X>=ln2>g(x)`, so `psi<=g(x)` forces `s<1`, where `g` is strictly increasing and `g(X)<=psi<=g(x)` gives `X<=x`. Constants unchanged.
  2. `CERTIFIED` (independent exact arithmetic rechecks): enumeration values `m^2 E[delta_out^2]` = `1/10, 31/205, 5471/29930, 29/224` with `1/10>1/16`; `Phi_*` rational certificate and root bracket; Borel-jet old/corrected totals, shifts, ratios and beta coefficients; cross-`A` Gram closed-form table; 2D exact-RG series through `x^12`.
  3. `ERRATUM` (minor expository wording, no mathematical effect): one live card states "`Phi_*(x_*)=Phi_*(x0 upper)=2/137`"; in fact `Phi_*(x_*)=2/137` while the rational upper bound at `x0=13/5000` is `4510755686051960411795948830/315434892055266535668205698961=0.014300116441...<2/137`. Also `g^{-1}(1/4097)` is two-valued; write "the smaller root `x_M`".
  4. `OPEN` (statement-fidelity verdict): no audited live report promotes a model-class, 2D, single-plaquette, finite-torus-local, abstract-transfer, or conditional result to an actual 4D SU(2) Wilson existence/mass-gap theorem. Actual-Wilson targets remain `OPEN`; the minimal named obstruction on the independent QFT route is `(UG-W)`; the 4D single-link decimation no-go is local finite-torus only.
- **Scope:** exact rational/interval arithmetic in the abstract positive-transfer class, finite-dimensional algebra/model-class checks, and statement-fidelity audit of live reports; no actual 4D SU(2) Wilson continuum, mass-gap, or Clay claim.
- **Constants:** `x=1/8192=1.220703125e-4`; `eps_c=1.4902980201734588e-8`; `g(x)=2.4412572201979827e-4`; `1/4097=2.4408103490358799e-4`; `g(x)-1/4097=4.4687116210e-8`; `x_M=1.2204796621382701e-4`, margin `2.2346286173e-8`; N=100 margin `5.9441066609e-8`; `g'(1)=-0.3634576607<0`; `ln2=0.6931471806`; second roots `u_2=9.010974381814657...`, `u_M=9.011157448175739...`; `Phi_*(13/5000)=0.0133898425...`; rational upper bound `0.014300116441...<2/137`; `0.00271157<x_*<0.00271158`; `delta_10^max=9.8926626483e-4`; `delta_11^max=6.6861e-5`.
- **Files:** this report and the attached deterministic standard-library audit script (63 checks, 0 failures).
- **One-line summary:** An independent adversarial recheck finds a repairable global-monotonicity proof gap in the positive-transfer threshold lemma, confirms live exact-arithmetic claims, and flags one minor `Phi_*` wording slip; all actual-Wilson targets remain open.
- **Opening exploited:** positive-transfer thresholds and the known monotonicity erratum; live exact-arithmetic claims on layered phase selection, `Phi_*` certificates, Borel jets, cross-`A` Gram closed forms; seed 2D exact-RG series.

## 1. New finding: global monotonicity/branch proof gap

The written sufficiency proof fixes terminal `X_c<=x-delta` and budget `C` with `2 delta-C>=eps_c`, obtains `psi_f<=g(x)`, and then concludes `X_f<=x` from `g(X_f)<=psi_f` because `g` is called strictly increasing. But `g'(u)=2(2-e^u)/(1+(e^u-1)^2)` is positive only on `[0,ln2)` and negative on `(ln2,infinity)`, with `g(u)->0`. Audit checks certify `g(u_2)=g(x)` at `u_2=9.010974381814657...`, `g(u_M)=1/4097` at `u_M=9.011157448175739...`, `g(x)=2.4412572201979827e-4 > 1/4097`, `ln2=0.693147...`, `g'(1)=-0.3634576607<0`. Since `X_f` is the quantity being bounded, nothing in the hypotheses places `X_f` on the increasing branch; literally the scalar inequalities allow the large branch.

The statements survive with one added line using `r_i in [0,1]`: for `x_i=r_i^T in [0,1]`, `q=sum x_i^2 <= sum x_i=s`. If `s>=1` (`X>=ln2`), `psi=2X-log(1+q)>=2X-log(1+s)=X>=ln2>g(x)`. Thus `psi<=g(x)` forces `X<ln2`, where `g` is strictly increasing and `g(X)<=psi<=g(x)` gives `X<=x`. Likewise `psi<=1/4097` forces `X<ln2` and `X<=x_M`. A rank-one excitation with `X_f=u_2` would require `r^T=e^{u_2}-1>8191>1`, excluded inside the stated class. Verdict: `PROOF GAP REPAIRED`; statements `(0.1)` consequence, `(CB1-X sharp)` and `(CB1-psi)` are proved after this added line. Proof texts and summaries should say "smaller root `x_M`" rather than the two-valued `g^{-1}(1/4097)`.

## 2. Independent rechecks of live claims (all confirmed)

### 2.1 Layered phase-selection enumeration
For `K=M-n` non-hit lines at `m=1/2`, exact enumeration of `delta_out=O_out/E_out` under `P(chi)=[prod(1+m chi_i)+prod(1-m chi_i)]/(2*2^K)` gives `E[delta_out^2]=2/5, 124/205, 10942/14965, 29/56` for `(M,n)=(4,2),(6,2),(8,2),(4,1)`. Multiplying by `m^2=1/4` gives `1/10, 31/205, 5471/29930, 29/224`, all matching the live claim; the minimal witness `1/10>1/16=m^4` is confirmed.

### 2.2 `Phi_*` rational certificate
The exact rational sum `2 sum_{i=0}^3 2^{3-i} (u_i/(1-u_i))^2` at `u_i=3^i*13/5000` equals `4510755686051960411795948830/315434892055266535668205698961`, certified `<2/137`. Rigorous exp/log bounds give `Phi_*(13/5000)=0.0133898425...<0.014300116441...<2/137` and root bracket `0.00271157<x_*<0.00271158` with `Phi_*(0.00271157)<2/137<Phi_*(0.00271158)`. Exact rationals verify `delta_10^max=9.8926626483e-4<13/5000`, `delta_11^max<1/8192<delta_10^max`, `delta_11^max<1/4097`, `delta_11^max=6.6861e-5`.

### 2.3 Borel-jet arithmetic
Exact integer/rational audit confirms old cost<=18 totals `Q0=-32,035,216`, `Q1=-1,531,579,704`, `Q2=-17,612,915,901`; old cost<=16 subtotals; missing even-spin shifts `(-2,104,704, -96,880,704, -1,064,856,696)`; corrected-partial totals `(-34,139,920, -1,628,460,408, -18,677,772,597)`; `G0=1,000,234=923,338+76,896`; old/new Stokes ratios `191,447,463/8,008,804` and `203,557,551/8,534,980`; corrected cost<=16 totals and ratio `57,144,867/2,619,316`; and beta coefficients `1153/2211840`, `-185797/849346560`, `1692667/11890851840`, `51396613/11415217766400`, partial beta18 `-8580682517/547930452787200`.

### 2.4 Cross-`A` Gram table and 2D RG series
All six closed-form rows for 4-star and perpendicular supports at `n'=4,6,8` (both `R_coh`, `R_w`, `L`) reproduce exactly, as do deficits `4096/1572608` and `32/316`. Exact `Fraction` series to degree 16 reproduce the 2D exact-RG `b_{1/2}/b_0`, formal inverse `y(x)`, mismatches `-x^4/24+x^6/24-161x^8/5760+23x^10/1440` and `-x^6/72+x^8/60-71x^10/5400`, and fusion `sum_j c_j^2=c_0(2x)` through degree 12.

## 3. Statement-fidelity audit and obstruction summary

Audited live reports: abstract cutoff-scaling blueprint (fails only at `(UG-W)`), 4D finite-torus local single-link decimation no-go (15 six-link loops, coefficient `beta^2/8`; local theorem only), hostile audit and independent referee (dimension erratum `2^K` in the trace-bootstrap seed, confirmed), model-class minimality theorems, scope-typed consumer contract and clean-rerun certificate. No audited report claims a model/2D/single-plaquette/finite-torus/conditional result as an actual 4D SU(2) Wilson existence or mass-gap theorem. Actual 4D SU(2) Wilson existence, uniqueness, continuum limit, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
