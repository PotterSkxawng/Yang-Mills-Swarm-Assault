# report REPORT - B2 Breach-Independent, Opening 24 (Lindeberg/cumulant boundary budget)

**Slot:** report (B2 Breach-Independent) · **Wave:** report · **Date:** 2026-12-23
**Independent second-method target:** separate boundary-only vs global density-ratio budgets; 1D/4D boundary localization; cumulant matching; operator BC/G0 estimates; exact product-toy ratios.
**Files/reproducibility:** all files in `the working archive`; pure Python 3 stdlib; `python3 checks.py > checks.log 2>&1` gives **43 PASS / 0 FAIL**.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing here is a proof of actual 4D SU(2) Wilson `(H2)_diag`, `(BC)`, `(G0)`, mass gap, or Clay; no a breakthrough claim.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No proof of Wilson boundary source `(BC)`, all-chaos Gaussian baseline `(G0)`, `(H2)_diag`, or a summable boundary-only density-ratio budget is obtained. The new positive results are exact finite-measure/product-model identities, exact rational weak-coupling series, exact arithmetic, and a counterexample to a relaxed transfer lemma.

2. **`PROVED` (finite exact; full operator) - the v7 product-spin toy is not diagonal in the naive coarse/residual block basis when `p != 1/2`.** For product Bernoulli(p) spins, blocks `{2y,2y+1}`, coarse variable `c_y=x_{2y}x_{2y+1}`, and v7 normalizations `A(f)=mu Var(f|c)`, `B(f)=n^{-d}\sum_y mu^c((Qf-R_yQf)^2)`, `C(f)=(n')^{-d}\sum_x mu((f-P_xf)^2)`, the forms `A,B` are diagonal in the block basis `{1,b_1(c),b_2,b_3}`, but `C` has exact off-diagonal coupling between the coarse mode `b_1=c-t^2` and the residual mode `b_3` whenever `t=E[x]=2p-1 != 0` (conditioning on one spin of a biased block is correlated with `c=x_0x_1`: `P_x b_1=t psi`). A naive diagonal product table therefore misses `O(t)` mixing. The exact full-operator calculation (dimension 64 at `N=6,n'=4`) gives exact rational checks:
   - `p=1/2`: `(C_A^min,C_B^min)=(1,1)` **PROVED** (`C-A-B` PSD; `C_A=99/100` and `C_B=99/100` both infeasible by exact rational LDL);
   - `p=2/3`: `C_A^min=1` is feasible with `B` removed, while `(1,1)` and `(1,1003/1000)` are infeasible by exact rational LDL; float generalized-eigenvalue values (`C_B^min≈1.0029` at `C_A=1.1`, `≈1.0022` at `C_A=2`) are `NUMERICAL`.
   Exact rational data and checks are in `mat_toy.py`, `check_ldl.py`, `checks.log` §2.

3. **`PROVED` (exact product-toy + exact arithmetic) - bulk cancellation is real but normalization-dependent.** With `lambda=(L/n')^d`, `P(f)=n^{-d}\sum_y Phi(f|G_y)` and `B=P-lambda A`, the exact v7 identity is `C=lambda||f||^2-(1/n')\sum_x||P_xf||^2` for centered `f`; the product-toy optimal constants are `O(1)` in volume (exact `(C_A^min,C_B^min)=(1,1)` at `p=1/2, N=6,n'=4`), while the global density-ratio theorem costs `kappa^3` with `kappa=(p/q)^N` (for `p0=1/2 -> p1=2/3`, `kappa=4^N` and `kappa^3=4^{3N}`, versus true product-toy constants `1` and `≈1.002`). This confirms and quantifies report's exact cancellation in the v7-normalized setting (`COUNTEREXAMPLE` to sharpness of the global `kappa^3` bound, not to H2).

4. **`PROVED` (exact LP) - counterexample to the literal `kappa^3` transfer pair in the rectangle relaxation used by separate form bounds.** In v7 coordinates `(A,P)` with `B=P-lambda A` and `alpha_i=1/C_{A,i}`, `beta_i=1/C_{B,i}`, `gamma_i=alpha_i-lambda beta_i`, the sharp form comparisons are `A_1 in [m A_0,M A_0]`, `P_1 in [m P_0,M P_0]`, `C_1 >= m C_0`. We solve the resulting exact linear program:
   - if `gamma_0>=0` (`C_B^0 >= lambda C_A^0`), `(kappa C_A^0, kappa C_B^0)` is feasible;
   - if `gamma_0<0` (`s:=lambda C_A^0/C_B^0>1`), let `kappa=M/m>1`:
     - if `kappa < s/(s-1)`, `(1/(alpha_0-lambda(kappa-1)beta_0/kappa), kappa C_B^0)` is feasible;
     - if `kappa >= s/(s-1)`, `(kappa C_A^0, kappa lambda C_A^0)` is feasible.
   The pair `(kappa^3 C_A^0, kappa^3 C_B^0)` is feasible in this relaxation iff either `gamma_0>=0` or `s <= kappa^2+kappa+1`. **Exact `COUNTEREXAMPLE`:** `lambda=1, kappa=11/10, C_A^0=1000, C_B^0=1` (`s=1000 > 331/100=kappa^2+kappa+1`): with `A_0=1,B_0=0,P_0=1,C_0=1/1000`, the rectangle corner `A_1=1,P_1=11/10,B_1=1/10` gives `alpha_1 A_1+beta_1 B_1=101/1331`, so `lhs/(mC_0)=101000/1331≈75.88>1`. Thus the literal `kappa^3` pair is **not** a consequence of separate form bounds; the proven safe transfer is the `kappa`-linear piecewise pair above (matching report's `P-lambda A` cases) or report's repaired pair. This does **not** refute actual split-form feasibility of `kappa^3` (correlated `A_1,P_1,C_1` are not an arbitrary rectangle), which remains `OPEN`; no actual-toy counterexample was found.

5. **`PROVED` (exact formal series + quadrature verification) - exact SU(2) single-plaquette cumulant matching through order `t^7` (`t=1/beta`).** Using exact `Fraction` Laplace/Edgeworth algebra (`cumulant_series.py`):
   - `sigma^2=E[theta_1^2]=4t+(2/3)t^2-(5/18)t^3-(7/6)t^4-(1423/480)t^5-(191/24)t^6-(43571/1792)t^7+...`
   - `kappa_4/sigma^4 = t+(6/5)t^2+(533/360)t^3+(3421/2700)t^4-(227567/86400)t^5+...` (earlier working reports leading `1` confirmed; new coefficients)
   - `kappa_6/sigma^6 = 9t^2+(3937/126)t^3+(115903/1260)t^4+...`, `kappa_8/sigma^8 = 225t^3+...`
   - KL to variance-matched 3D Lie Gaussian: `D_plaq=(5/48)t^2+(53/432)t^3+(1261/17280)t^4-(10859/51840)t^5-(896681/604800)t^6+(6462172063/261273600)t^7+...` (report's exact `5/48` confirmed; new `c3..c7`). Verified against 192-node Gauss-Legendre at `beta=5,10,20,50,100,1000` (matches report table; `checks.log` §1).
   - **Cumulant matching:** variance-matched Gaussian leaves `D=5/(48)t^2+...`; matching variance and fourth cumulant removes the degree-4 Edgeworth score, leaving degree-6 cumulant squared `O(t^4)` (since standardized `kappa_6=9t^2+...`). Any fixed finite-order matching still leaves per-torus volume growth `P_j D ~ n_j^4 t_j^m -> infinity`; only all-order matching or normalized boundary localization can be summable.

6. **`PROVED` (exact arithmetic) - separation of four budgets along the tuned tower.** With `beta_j=c_tune j`, `c_tune=11log2/(3pi^2)=0.2575118068`, `g_j^2=4/beta_j=c0/j`, `n_j=2^{j+1}` (`n0=2`), exact 4D cut fraction `b4(n)=4/n+1/n^3` (`=8/n'+8/n'^3` at `n'=2n`), 1D `b1(n)=1/n`:
   - global density-ratio exponent `3log kappa ~ 3 M_j g_j^2/2 ~16^j/j` (`j=20: 1.43e24`) - non-summable;
   - boundary-only global oscillation of an action supported on `O(n^3)` boundary cubes `~ n_j^3/j` - non-summable;
   - local KL diagnostic `P_j D_plaq ~16^j/j^2` (`j=20: 5.0e23`) - non-summable; only a diagnostic;
   - normalized form boundary budget `g_j^2 b4(n_{j-1}) ~1/(j 2^j)`: partial sums `j<=2:40.896`, `j<=10:45.1364`, `j<=20:45.14154`, `j<=200:<45.15` (tail geometric) - summable. Exact rational `b4(2)=17/8`, `b4(4)=65/64`, `b4(8)=257/512`, `b4(16)=1025/4096`. Independently confirms report/177/178/181 arithmetic.

7. **Operator BC/G0 estimates / product toy.** For the product toy `(G0)` holds with explicit finite constants: exact `(C_A^0,C_B^0)=(1,1)` at `p=1/2,N=6,n'=4` (`delta=0`); biased `p=2/3` has `C_A^0=1` exactly feasible with `C_B^0` finite (`>1003/1000`, numeric `≈1.002-1.003` at `C_A=1..2`), still uniform in volume for fixed aspect. The full-operator result shows that naive diagonal `(BC)` estimates fail at `O(t)` for biased blocks. For actual 4D SU(2) Wilson, `(BC)` and `(G0)` remain `OPEN`; no Wilson/photon operator norm theorem is claimed.

---

## 1. Product-toy framework and exact full-operator result

v7 forms (`QUOTE` H2_NONGAUSSIAN_RG §1.1, CORE_REDERIVATION Def. 99):
`A(f)=mu Var(f|c)`, `B(f)=n^{-d}\sum_y mu^c((Qf-R_yQf)^2)`, `C(f)=(n')^{-d}\sum_x mu((f-P_xf)^2)`.
Define `P(f)=n^{-d}\sum_y Phi(f|G_y)` with `G_y` coarse-cube exterior σ-field; exact identity `B=P-lambda A`, `lambda=(L/n')^d` (`PROVED`, report). Sharp density-ratio variational lemma (`PROVED`, report/180/181): for `mu_1=r mu_0`, `m<=r<=M`, every fixed σ-field `Phi_mu(f|G)=min_{g in G} E_mu(f-g)^2` gives `m Phi_0<=Phi_1<=M Phi_0`, hence `A_1 in [mA_0,MA_0]`, `P_1 in [mP_0,MP_0]`, `C_1 in [mC_0,MC_0]` (all `0<m<=M`, no `M<=2m` restriction).

For a 1D product Bernoulli(p) model on `N=2Mblk` sites with blocks `{2y,2y+1}`, `c_y=x_{2y}x_{2y+1}`, `t=2p-1`, centered single-site `psi_i=x_i-t`, the block orthogonal basis is
`b0=1`, `b1=c-t^2=t(psi0+psi1)+psi0psi1`, `b2=psi0-psi1`, `b3=(1-t^2)(psi0+psi1)-2t psi0psi1`,
norms `d0=1`, `d1=1-t^4`, `d2=2(1-t^2)`, `d3=2(1-t^2)^2(1+t^2)`.
- `A` diagonal: eigenvalue `||b_labs||^2` iff any block label in `{2,3}`, else 0.
- `B` diagonal on coarse labels `{0,1}`: support `T={y:label=1}`, eigenvalue `||b_labs||^2 * (1/n)#\{anchors Y_y: Y_y cap T != empty\}`.
- `C`: `C(f)=lambda||f||^2-(1/n')\sum_x||P_xf||^2`; `P_x` factorizes over blocks. On a cut block (one site outside the fine window), `P_x b1=t psi_out`, `P_x b2=±psi_out`, `P_x b3=(1-t^2)psi_out`. Thus `C` mixes `b1` and `b3` when `t != 0`; `C_{b1,b3} != 0` is checked exactly in `checks.log` §2 (zero at `p=1/2`, nonzero at `p=2/3`).
Exact matrices: `mat_toy.py` (rational block projections `P_S`, `Q_S=P_S^T diag(d) P_S`, full `C=lambda D-(1/n')\sum_x tensor_y Q_{S_y}`); exact PSD test: `check_ldl.py`; float sharp constants: `solve_fast.py` (printed in `solve_fast_out.txt`).

**Exact finite verdicts (`PROVED`):**
- `p=1/2, N=6, n'=4, dim=64` (toy wrap; not v7-legal `L>=2n+4`, but exact): `C-A-B` PSD at `(1,1)`; infeasible at `C_A=99/100` and at `C_B=99/100`; hence exact `C_A^min=C_B^min=1`.
- `p=2/3, N=6, n'=4`: `C-A` PSD at `C_A=1`; `C-A-B` infeasible at `(1,1)` and at `(1,1003/1000)`; numerical sharp values `C_A^min≈1`, `C_B^min(1.1)≈1.002876`, `C_B^min(2)≈1.002220`.
- `N=8,n'=4` (v7-legal 1D `L=8=2n+4` with coarse `n=2`): float result `p=1/2: C_A^min=C_B^min=1`; `p=2/3: C_A^min≈1`, `C_B^min≈1.0018-1.0020` (`NUMERICAL`, `solve_fast_out.txt`).

## 2. Density-ratio transfer LP proof and exact counterexample

The exact LP derivation is given in §0.4. Proof of cases:
- `gamma_1>=0`: max of `gamma_1 A_1+beta_1 P_1` over rectangle is at `(MA_0,MP_0)` and equals `M(alpha_1 A_0+beta_1 B_0)`; requiring `M alpha_1<=m alpha_0`, `M beta_1<=m beta_0` gives `C_A^1>=kappa C_A^0`, `C_B^1>=kappa C_B^0`; with `gamma_1>=0` (`C_B^1>=lambda C_A^1`), minimal pair is `(kappa C_A^0, kappa max(C_B^0,lambda C_A^0))`, yielding cases `(i)` and `(iii)` of report.
- `gamma_1<0`: max is at `(mA_0,MP_0)`, equal to `[m alpha_1+lambda(M-m)beta_1]A_0+M beta_1 B_0`; conditions `M beta_1<=m beta_0` and `m alpha_1+lambda(M-m)beta_1<=m alpha_0`; maximizing `alpha_1` over `beta_1<=beta_0/kappa` gives `beta_1=beta_0/kappa` and `alpha_1=alpha_0-lambda(kappa-1)beta_0/kappa>0`, i.e. `kappa<s/(s-1)`.
Substituting `(alpha_0/kappa^3,beta_0/kappa^3)` gives the exact `kappa^3` condition `gamma_0>=0` or `s<=kappa^2+kappa+1`. The exact Fraction counterexample is in `checks.py` §3; it is a `COUNTEREXAMPLE` to the rectangle relaxation only, not to actual split forms. The actual-product-toy search (`solve_fast.py`, `checks.log`) found no violation of literal `kappa^3`; that question remains `OPEN` (consistent with report's toy search).

## 3. Exact SU(2) cumulant matching series (method)

Formal series in `t=1/beta` (`cumulant_series.py`): substitute `alpha=sqrt(t)u`, expand `sin^2 alpha` and `exp(beta(cos alpha-1))` around `alpha=0` using Gaussian moments `(2n-1)!!`; all coefficients are exact `Fraction`. Moments `E[alpha^{2m}]` give `mu_2=(4/3)E alpha^2`, `mu_4=(16/5)E alpha^4`, `mu_6=(64/7)E alpha^6`, `mu_8=(256/9)E alpha^8`; cumulants from isotropic 3D formulas; KL from `E[log S+beta(cos alpha-1)]-log Z_theta+(3/2)log(2pi mu_2)+3/2`, `S=sin^2 alpha/alpha^2`. Independent 192-node Gauss-Legendre quadrature (`quadrature.py`) reproduces the report table and confirms the series at `beta=1000` (`D` to `<1e-9` relative) and `beta=100` (`std4`, `std6`; `checks.log` §1). Exact `5/48` agrees with report. Cumulant-matching implication: degree-4 Edgeworth score removed by matching `mu_2,kappa_4`; residual degree-6 score is `O(t^2)` (`kappa_6/std=9t^2`), KL residual `O(t^4)`; any fixed finite matching leaves `n_j^4 t_j^m` global divergence, so normalized boundary control remains necessary.

## 4. Boundary budgets and external comparison

Exact arithmetic tables in `checks.log` §4 (`b4(n)=4/n+1/n^3`, `b1(n)=1/n`, tuned partial sums `40.896, 44.855, 45.1364, 45.14143, 45.141541` at `j=2,5,10,15,20`, `j<=200 <45.15`; global `3log kappa_M=6.524e6, 2.704e12, 1.833e18, 1.427e24` at `j=5,10,15,20`). Boundary-only DR gives `O(n_j^3/j)` oscillation, still non-summable; normalized form budget gives summable `O(1/(j2^j))`. This independently confirms report/177/178/181. External comparison from report survey: rStation paper #10 claims Dobrushin estimates with bounded remainders `beta<1/9` but is AI-generated, unrefereed, no explicit licence, fixed-spacing strong-coupling; it supplies no weak-coupling normalized boundary budget and no `(BC)/(G0)` estimate, so it is only a comparator (cite URL only; no file copied). report exact Lindeberg cancellation (product spectrum, `5/48`, `kappa^3` loss) is confirmed in v7 normalization and extended by the full-operator mixing finding and exact transfer LP.

## 5. Operator BC/G0 summary (`PROVED` finite toy / `OPEN` Wilson)

In the product toy, exact/float nonnegative-form checks give the sharp `(C_A^0,C_B^0)` values above; `C_A^0=1` is feasible for `p=1/2,2/3` at `N=6,n'=4`, with `C_B^0=1` exact at `p=1/2` (`delta=0` G0) and `C_B^0≈1.002-1.003` at `p=2/3` (finite uniform in `L` for fixed aspect). The exact `C` matrix shows coarse-residual mixing at `O(t)` for biased blocks, so diagonal `(BC)` estimates are invalid there. For actual 4D SU(2) Wilson, `(BC)` (boundary source `|R_{1,1}^0(f_0)|<=K_R delta_n B_0(f_0)`), `(G0)` all-chaos Gaussian baseline, `(XS)/(P)` and H2 remain `OPEN`; no a breakthrough claim; no actual-Wilson counterexample is produced.

## 6. Credits and external references (accurate attribution)

- Internal prior work quoted/compared: report `H2_LINDEBERG` (`kappa^3` transfer, SU(2) quadrature, naive Lindeberg blow-up); report `H2_NONGAUSSIAN_RG` (`(G0),(XS),(BC),(X)` conditional theorem); report `BULK_CANCELLATION`; report (block-product boundary-cut identity, tuned sum), report (exact product 2-state spectrum, `5/48`, `kappa^3` loss), report (three budgets/boundary DR obstruction), report/179/180/181 (sharp `m,M` comparison, `B` counterexamples, `P-lambda A` decomposition and transfer cases), report `BL_BCK`, report `GREEN_ESTIMATES`.
- External (via report survey; not copied, not treated as proof): Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (https://shoal.club/shoal/yang-mills-mass-gap); an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, explicitly no unique limit/no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence; existence only, no gap); rStation paper #10 (AI-generated, unrefereed, no explicit licence; cite URL only, https://rstation.ai/problems/yang_mills/papers); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not 4D pure YM); Piazza-Shen arXiv:2610.35286 (2D LSI all couplings), Nissim arXiv:2510.22788, Grover arXiv:2611.07400, an external public claim Haldane (purity bootstrap comparators only). No external claim is promoted to a 4D SU(2) Wilson input.

## 7. Files and exact reproduction

- `REPORT.md` - this report.
- `checks.py` → `checks.log` - consolidated **43 PASS / 0 FAIL** (exact series, quadrature fits, exact toy LDL brackets, LP counterexample, boundary fractions/sums).
- `cumulant_series.py` → `cumulant_out.txt` - exact SU(2) formal series (`Fraction`).
- `quadrature.py` - 192-node Gauss-Legendre moments/KL.
- `mat_toy.py` - exact full-operator block-basis construction (`P_S`, `Q_S`, v7 `A,B,C`).
- `check_ldl.py` → `ldl_out2.txt` - exact rational LDL PSD checks.
- `solve_fast.py` → `solve_fast_out.txt`, `refine.py` - float Cholesky/power sharp constants (`NUMERICAL`).
- `explore_toy.py`, `solve_toy.py` - earlier diagonal/float exploration retained for audit trail (superseded by full-operator `mat_toy.py`).

## 8. Open / blockers

- Actual 4D SU(2) Wilson `(BC)`, `(G0)`, `(H2)_diag`, mass gap: `OPEN`.
- Literal `kappa^3` transfer pair for actual split forms (rectangle counterexample does not refute it): `OPEN`.
- High-order `std8` coefficients beyond leading `225t^3`, and exact closed-form biased-toy `C_B^min` rational values: `OPEN`/numeric only (`NUMERICAL`).
- External rStation #10 Dobrushin certificate not replayed (AI-generated, no licence); no usable weak-coupling input found.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
