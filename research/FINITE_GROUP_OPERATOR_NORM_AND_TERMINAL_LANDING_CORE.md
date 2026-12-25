# Kernel-checked finite-group operator-norm thresholds, mean-zero sharpness, and terminal-landing algebra for constructive RG

## Integrator card

- **Exact claims and labels.**
  1. **Q8 exact operator-norm core (`PROVED` finite exact, kernel-checked).** On all 32 class-function vertices `f in {-1,1}^5` of `Q8`, the unweighted nontrivial character-`l1` numerator over `8` has maximum `14`, i.e. `7/4`, with exact distribution `{7/4:12, 3/2:8, 5/4:4, 1:6, 0:2}`. The explicit extremizer `f*=(1,-1,1,1,-1)` has nontrivial coefficients `(1/4,1/4,-3/4,1/2)`, mean `1/4`, and `l1=7/4`; `(7/4)^2=49/16<4`, so the Hilbert-Schmidt bound `sqrt(4)=2` is not sharp. The dual 16-sign table has maximum `7/4` with distribution `{7/4:12, 3/2:4}`. Normalized uniform weights `w=1/2` give exact constant `7/8` and `(7/8)^2=49/64<1`. Rational symmetric-weight boundary/equal-weight instances are exact: `C(4/7,4/7)=1`, `C(2/3,1/3)=1`, `C(0,2)=1`, `C(2/3,0)=1`; at `c=4/7`, `4*(4/7)^2=64/49>1`. The Hilbert-Schmidt sufficiency core is `PROVED`: `3a^2+b^2<=1` implies `a<=2/3` and `5a+2b<=4`, via the exact identity `37(3a^2+b^2)-3(5a+2b)^2=(6a-5b)^2`.
  2. **Mean-zero Q8 perturbation table (`PROVED` finite exact, kernel-checked vertex table plus LP vertex principle).** The polytope `{f in [-1,1]^5 : sum_C |C| f_C=0}` has 18 vertices, all integer and mean-zero; the maximum unweighted character-`l1` over the 18 vertices is `12/8=3/2`, with distribution `{3/2:12, 1:6}`, attained by `phi=(-1,1,-1,0,1)`. Since `3/2<7/4`, the mean-zero extremizer is strictly below the unconstrained operator norm.
  3. **Tightened Q8 non-implication rational core (`PROVED` finite/rational; `COUNTEREXAMPLE` in the finite single-site Q8 class-function model class).** At `a=1`, `theta*=1/4=a/4`, `eps=1/11`, `f_+-=1+-phi/11` are positive and normalized (`mean=1`), the KP clause is certified by the rational  `e<68/25` giving `e*eps<68/275<1/4`, `(1+1/11)/(1-1/11)=6/5`, `log(6/5)>9/50` gives lower bound `(3/2)*(9/50)=27/100`, `e>65/24>27/10` gives upper bound `1/(2e)<5/27`, and `27/100>5/27` (`729>500`) closes the contradiction.
  4. **Rank-aware `(CB1)` terminal-landing algebra (`PROVED` rational/algebraic).** For `Q(m,K,y)=(m-K)y^2+2Ky-K(m+1)`, kernel-checked identities give `Q=m y^2-K(y-1)^2-Km`, `m y^2<=K(m+(y-1)^2) <=> Q<=0`, and `(m-K)Q=0` under the root substitutions `y(m-K)=R-K`, `R^2=K m(m+1-K)`. The rank-free limit is `1/8192-(1/4097)/2=1/33562624`; the same-budget slack criterion `E>=1/33562624+E/2` is equivalent to `E>=1/16781312`, with `1/33562624+(1/16781312)/2=1/16781312`.
  5. **2D SU(2) strip-decimation leading residuals (`PROVED` 2D model-class algebra; independent exact certificate).** For `n=2..6`, the exact leading spin-1 residuals at order `2n` are `-1/24, -5/288, -19/3456, -65/41472, -211/497664`, and spin-3/2 residuals at order `3n` are `-1/72, -1/432, -13/41472, -5/124416, -121/23887872`; these are kernel-checked rational equalities and strict negativity of all ten values, re-derived independently from the Bessel-series coefficients by series reversion through degree 20, and checked negative for all `n=2..6`; the general closed forms `2^{-(2n-1)}((2/3)^{n-1}-1)` and `2^{-(3n-2)}(3^{-n}-1/3)` are independently verified against series for `n=2..6` and negative for `n=2..200`.
  6. **Audit (`PROVED` finite source audit).** The Lean module `lean/C10Core.lean` imports only `Init`, contains 68 theorems, zero `sorry`, zero custom axioms, zero `native_decide`, zero `unsafe`/`implemented_by`/`extern`/`opaque`/`Mathlib`; the compile log is empty; every theorem's `#print axioms` uses only subsets of `{propext, Classical.choice, Quot.sound}` or no axioms (49 full standard, 5 `{propext, Classical.choice}`, 14 axiom-free); `cert.py` reports `PASS=125 FAIL=0`; `audit.py` reports `PASS=26 FAIL=0`.
- **Scope.** Rational, finite-table, and finite-sum algebra only, plus a 2D SU(2) Wilson strip model-class coefficient calculation. The Q8 claims are finite-group / finite single-site class-function model-class results. **No actual 4D SU(2) Wilson theorem is claimed:** actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, spin-network global sign / closed-support positivity, the mass gap, and Clay remain `OPEN`.
- **Constants.** `7/4`, `7/8`, `49/16`, `49/64`, `64/49`, `3/2`, `4/7`, `2/3`, `1/3`, `37/3`, `27/100`, `5/27`, `9/50`, `68/25`, `65/24`, `27/10`, `1/11`, `1/4`, `1/8192`, `1/8194`, `1/4097`, `1/33562624`, `1/16781312`, `-1/24`, `-1/72`, `-5/288`, `-1/432`, `-19/3456`, `-13/41472`, `-65/41472`, `-5/124416`, `-211/497664`, `-121/23887872`.
- **Files.** `lean/C10Core.lean`, `lean/AxiomAudit.lean`, `cert.py`, `audit.py`, `gen_axiom_audit.py`, `logs/c10core_compile.log`, `logs/axiom_audit.log`, `logs/cert.log`, `logs/audit.log`, `REPORT.md`.
- **One-line public summary.** A kernel-checked finite/rational core for sharp Q8 operator-norm thresholds, mean-zero sharpness, the tightened finite-group obstruction certificate, rank-aware terminal-landing algebra, and 2D strip-decimation leading couplings, with independent exact certificate and axiom/statement audit.
- **Opening exploited.** Prior campaign exact finite-group operator-norm results (dual finite maximum, Q8 `7/4` vs `2`, normalized `7/8`, symmetric-weight formula/region, equal-weight `4/7`, mean-zero sharp `3/2`, tightened `a=1, eps=1/11` certificate), the rank-aware `(CB1)` quadratic/root feasibility algebra and end-point slack constants, the exact all-`n` 2D strip-decimation nonclosure theorem, and the prior Init-only Lean/axiom-audit template. The prior Lean package kernel-checked weighted Cauchy-Schwarz `3/4`, `phi` `3/2`, wrapping `17` vs `32`, and the finite-sum envelope; the operator-norm tables, mean-zero vertex sharpness, tightened rational certificate, quadratic root algebra, and strip residual tables are new kernel-checked content.
- **Ledger item moved.** Primary: **C10-L5** (UCA*/nonabelian character-basis and weight thresholds; exact norm contraction) moved from analytic/audited finite-group constants to kernel-checked exact finite/rational core. Secondary: **C10-L2** (terminal landing `(CB0)/(CB1)` algebra) and supporting **C10-L6** (2D strip decimation nonclosure), with finite checks for **C10-L1/C10-L7**. All actual 4D Wilson targets remain `OPEN`.

---

## 1. Opening exploited -> result -> ledger status change

The finite-group layer of the constructive-RG bridge previously had exact audited constants and rational certificates, but only a smaller subset was kernel-checked. This package formalizes the missing exact finite/algebraic core in Lean 4 `Init` only (pinned toolchain `v4.37.0-rc2`) without Mathlib, `sorry`, custom axioms, or `native_decide`, and independently re-derives every number in pure-stdlib Python.

The result is a statement-faithful kernel-checked core plus an independent exact certificate. The Q8 finite-group part moves C10-L5 to `PROVED` finite exact (with a formalized `COUNTEREXAMPLE` in the finite single-site Q8 model class); the CB1 algebra and strip coefficients support C10-L2/C10-L6 at the rational/algebraic level. No actual-Wilson premise is claimed.

## 2. Q8 exact operator-norm core (C10-L5)

For a finite group with real characters, the sharp weighted class-function constant is

`C(G,w) = max_{eps in {+-1}^c} sum_{rho != 1} w_rho |(1/|G|) sum_j n_j eps_j chi_rho(C_j)|`.

The proof is the finite polytope argument: the class-function unit ball `[-1,1]^c` is the convex hull of its `2^c` vertices, and `f -> sum_rho w_rho |a_rho(f)|` is convex, so the maximum is attained at a vertex. The Lean module kernel-checks the resulting finite tables and exact rational instances:

- `q8_vertex_max`: maximum over all 32 class vertices is `14/8 = 7/4`; `q8_vertex_dist` records the full distribution.
- `q8_fstar_coeffs`, `q8_fstar_l1_num`, `q8_fstar_mean`, `q8_fstar_l1_value`: explicit extremizer `f*=(1,-1,1,1,-1)` with coefficients `(1/4,1/4,-3/4,1/2)` and `l1=7/4`.
- `q8_unw_sq_lt_hs`: `(7/4)^2=49/16<4`.
- `q8_dual_unw_max`, `q8_dual_unw_dist`: dual 16-sign maximum `7/4` with distribution `{7/4:12, 3/2:4}`.
- `q8_norm_half_value`, `q8_norm_half_sq_lt_one`: normalized weights `1/2` give `7/8`, not `1`, and `(7/8)^2=49/64<1`.
- `q8_cstar_value`, `q8_cstar_weight_sq`: equal weights `4/7` give constant `1` while `sum w^2=64/49>1`.
- `q8_bdry1_value`, `q8_bdry2_value`, `q8_bdry3_value`, `q8_bdry1_hs`, `q8_bdry2_hs`: boundary points `(2/3,1/3)`, `(0,2)`, `(2/3,0)` have constant `1`; `(2/3,1/3)` and `(0,2)` lie outside the Hilbert-Schmidt ellipsoid (`13/9>1`, `4>1`).
- `q8_hs_sufficient`: `3a^2+b^2<=1` implies `a<=2/3` and `5a+2b<=4`, using the square identity `37(3a^2+b^2)-3(5a+2b)^2=(6a-5b)^2` and `37/3<16`.

The general symbolic formula `C(alpha,beta)=max(3alpha/2, 5alpha/4+beta/2)` and its region equivalence `C<=1 <=> alpha<=2/3 and 5alpha+2beta<=4` are proved in the prior audited report via orbit reduction; `cert.py` independently checks the formula and region on a `7x7` rational grid by direct 16-sign enumeration and verifies every kernel-checked rational instance. The Lean core checks the exact rational instances and the Hilbert-Schmidt sufficiency algebra rather than the full symbolic formula; this residual gap is explicit in the statement-fidelity table below.

## 3. Mean-zero Q8 perturbation sharpness

For normalized perturbations `f=1+eps*h` one needs `mean(h)=0`. The feasible polytope `{f in [-1,1]^5 : sum_C |C| f_C=0}` is convex and its maximum of the convex function `f -> ||f||_{CF,1}` is attained at a vertex; every vertex has at least four box coordinates active. Enumerating the four-active coordinates yields exactly 18 vertices, all integer and mean-zero. The Lean module states the exact vertex list `q8MeanVertices`, proves:

- `q8_mean_vertices_len : length = 18`;
- `q8_mean_vertices_mean`, `q8_mean_vertices_box`: all 18 are mean-zero and in `[-1,1]^5`;
- `q8_mean_vertices_max : max numerator = 12`; `q8_mean_sharp_value : 12/8=3/2`;
- `q8_mean_vertex_dist : {3/2:12, 1:6}`;
- `q8_phi_in_mean_vertices`, `q8_phi_l1_value`, `q8_phi_mean`: `phi=(-1,1,-1,0,1)` is a vertex with `mean=0`, coefficients `(-1/2,0,1/2,-1/2)`, and `l1=3/2`;
- `q8_mean_below_unw : 3/2<7/4`.

`cert.py` independently reconstructs the 18 vertices from the four-active box construction and confirms the same distribution and maximum. The convex vertex principle is written in the report; the finite vertex table and exact maximum are kernel-checked.

## 4. Tightened Q8 finite-group obstruction rational core

The tightened certificate uses `a=1`, `theta*=1/4=a/4`, `eps=1/11`, `phi=(-1,1,-1,0,1)`, `w_+-=+-eps*phi`, `f_+-=1+-eps*phi`. The Lean module proves:

- `q8_tight_fplus_pos`, `q8_tight_fminus_pos`, `q8_tight_fplus_norm`, `q8_tight_fminus_norm`: integer numerators `(10,12,10,11,12)` and `(12,10,12,11,10)` are positive and weighted sums are `88=8*11`.
- `q8_tight_e_upper_`, `q8_tight_kp_`: `68/25<11/4` and `(68/25)*(1/11)<1/4`; combined with the certified series enclosure `e<68/25`, this gives the KP clause `e*eps<theta*`.
- `q8_tight_ratio`: `(1+1/11)/(1-1/11)=6/5`.
- `log65Lb_value`, `q8_tight_lower_bound`: `log65Lb=9/50` and `(3/2)*(9/50)=27/100`.
- `e_lower_65_24`, `q8_tight_upper_bound`: `1+1+1/2+1/6+1/24=65/24>27/10` and `1/(2*(27/10))=5/27`.
- `q8_tight_contradiction`: `27/100>5/27`.

`cert.py` additionally verifies the Taylor-series bounds `e>65/24>27/10`, `e<68/25` (partial sum through `1/7!` plus geometric tail), the alternating-series bound `log(6/5)>1/5-1/50=9/50`, positivity/normalization of `f_+-`, class ratios `6/5`, `5/6`, `1`, and controls. The analytic Taylor/log inequalities themselves are not encoded in `Init` (no real exp/log); the Lean module checks their exact rational proxies and the contradiction arithmetic. Scope is the finite single-site Q8 class-function model; no actual-Wilson `(UCA*)` or `(CF)_SN` claim is made.

## 5. Rank-aware `(CB1)` terminal-landing algebra (C10-L2)

In the rank-aware envelope, `h_m(x)=2x-log(1+(e^x-1)^2/m)`. Setting `x=b-delta`, `y=e^x`, `K=e^{tau-E}`, `b=1/8192`, `tau=1/4097`, the condition `h_m(x)<=tau-E` is algebraically equivalent to

`y^2 <= K(1+(y-1)^2/m)  <=>  (m-K)y^2+2Ky-K(m+1) <= 0  =:  Q(m,K,y) <= 0`.

The Lean module kernel-checks the polynomial/algebraic skeleton:

- `cb1_quad_identity`: `Q(m,K,y)=m y^2-K(y-1)^2-K m`.
- `cb1_quad_equiv`: `m y^2 <= K(m+(y-1)^2) <=> Q(m,K,y)<=0`.
- `cb1_root_identity`: if `R^2=K m(m+1-K)` and `y(m-K)=R-K`, then `(m-K)Q(m,K,y)=0`; for `m!=K` this certifies the root `y_max=(sqrt(K m(m+1-K))-K)/(m-K)`.
- `cb1_rank_free_limit`: `1/8192-(1/4097)/2=1/33562624`.
- `cb1_slack_threshold`, `cb1_slack_at_threshold`: `1/33562624+E/2<=E <=> 1/16781312<=E`, and `1/33562624+(1/16781312)/2=1/16781312`.
- `cb1_linear_slack`: `2*(1/8194)=1/4097`, `2/8192-1/4097=1/16781312`, and `1/8192-(1/4097)/2=1/33562624`.

The square-root, exponential/log, monotonicity, and sharpness-at-rank-`(m+1)` parts remain the analytic theorem of the prior report and are replayed by `cert.py` on rational examples; no actual-Wilson `(CB0)/(CB1)` or `A_K` claim is made.

## 6. 2D SU(2) strip-decimation leading coefficients (C10-L6)

For the exact `n`-plaquette strip weight `W_{n,x}(V)=sum_j c_j(x)^n/d_j^{n-1} chi_j(V)` with `c_j(x)=d_j I_{d_j}(2x)/x`, matching the spin-1/2 coupling gives `y_n(x)=x^n/2^{n-1}+O(x^{n+2})`. The spin-1 residual has leading order `x^{2n}` with coefficient `2^{-(2n-1)}((2/3)^{n-1}-1)`; the spin-3/2 residual has leading order `x^{3n}` with coefficient `2^{-(3n-2)}(3^{-n}-1/3)`.

The Lean module defines `stripRes1` and `stripRes3` and kernel-checks exact values and negativity for `n=2..6`:

- spin-1: `strip_res1_n2..n6` give `-1/24, -5/288, -19/3456, -65/41472, -211/497664`;
- spin-3/2: `strip_res3_n2..n6` give `-1/72, -1/432, -13/41472, -5/124416, -121/23887872`;
- `strip_res1_table_neg`, `strip_res3_table_neg`: all ten are strictly negative.

`cert.py` re-derives the coefficients from scratch via exact `Fraction` power-series reversion through degree 20 for `n=2..6`, reproduces the `n=2` matched coupling `y_2=x^2/2-x^4/6+11x^6/144-7x^8/180+241x^{10}/11520-2809x^{12}/241920+...` and residual series `-x^4/24+x^6/24-161x^8/5760+...` and `-x^6/72+x^8/60-71x^{10}/5400+...`, and checks strict negativity of both closed-form coefficients for `n=2..200`. This is a 2D model-class statement; no 4D RG closure or actual-Wilson `A_K` claim is made.

## 7. Axiom, `sorry`, and statement-fidelity audit

`audit.py` strips Lean comments, requires imports exactly `["Init"]`, rejects `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, and `Mathlib`, parses `logs/axiom_audit.log`, requires every theorem in the source to appear with only standard axioms or none, requires the compile log to be empty, requires `cert.log` to have zero failures, and spot-checks constants/theorem names and the explicit scope guard.

| Claim | Kernel-checked content | Fidelity / residual gap |
|---|---|---|
| Q8 operator-norm constants | 32-vertex table max `7/4` + distribution, `f*`, dual 16-sign max/distribution, normalized `7/8`, `c*=4/7`, boundary points, `(7/4)^2<4`, HS sufficiency SOS core | General symbolic `C(alpha,beta)` formula and region equivalence are proved by prior orbit reduction and verified on a rational grid in `cert.py`; Lean checks exact rational instances and the HS algebra, not the full symbolic formula. |
| Mean-zero sharp `3/2` | 18-vertex table, mean/box membership, max `12/8=3/2`, distribution, `phi` membership, `3/2<7/4` | Convex vertex principle proved in report; finite vertex table and exact maximum kernel-checked. |
| Tightened Q8 counterexample | Positivity/normalization, KP rational , ratio `6/5`, `9/50` , lower `27/100`, upper `5/27`, contradiction | Taylor enclosures `e<68/25`, `e>65/24`, `log(6/5)>9/50` and the final analytic substitution are checked in `cert.py`/report, not in `Init` Lean (no exp/log). Finite single-site Q8 model only. |
| Rank-aware `(CB1)` | Quadratic identity/equivalence, root identity, rank-free limit, slack threshold, linear slack identities | Square-root/monotonicity/sharpness analytic parts are prior-report content replayed in `cert.py`; Lean covers exact rational algebra. |
| 2D strip residuals | Exact table values and negativity for `n=2..6`; definitions of closed forms | General all-`n` negative proof is prior analytic theorem; `cert.py` re-derives series `n=2..6` and checks signs `n=2..200`. 2D model class only. |
| Actual 4D SU(2) Wilson targets | Not formalized; scope boundary only | `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign/closed-support positivity, mass gap, Clay all remain `OPEN`. |

## 8. Reproduction

Using the pinned `leanprover/lean4:v4.37.0-rc2` toolchain, from this package directory:

```sh
lean -o lean/C10Core.olean lean/C10Core.lean          # empty log = 0 errors
python3 gen_axiom_audit.py                            # writes lean/AxiomAudit.lean (68 theorems)
LEAN_PATH=lean lean lean/AxiomAudit.lean > logs/axiom_audit.log
python3 cert.py > logs/cert.log                       # SUMMARY: PASS=125 FAIL=0
python3 audit.py > logs/audit.log                     # SUMMARY: PASS=26 FAIL=0
```

`cert.py` uses only Python 3 stdlib (`fractions`, `itertools`, `math`), deterministic, reads no files. `audit.py` reads only files inside this package.

**Final labels.** Kernel-checked rational/finite/algebraic cores: `PROVED` finite exact where stated, with independent `Fraction` certificates for analytic-adjacent bounds and residual gaps explicit. Q8 `(UCA*)` non-implication: `COUNTEREXAMPLE` in the finite single-site Q8 class-function model class. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, spin-network global sign / closed-support positivity, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
