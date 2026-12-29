# earlier report - Campaign C21 Proof/Breach 4: Finite-group, Gaussian and character attack on coherence/fibre/SDPI bridge lemmas

## Integrator card

- **Exact claims/labels:**
  1. **`ERRATUM` / `COUNTEREXAMPLE` to a claimed counterexample (finite-bit coherence testbed; earlier report C05-T3b).** The earlier report anti-correlated fair-half-bit model does **not** give `R_coh=(3/2)n'^3`; its exact true block-map coherence is `R_coh(g)=0` for every mean-zero coarse `g` and every correlation parameter `0<a<1/4` (single two-half path). earlier report computed `w_x=h(x_out)-g(c)` instead of the required `w_x=P P'_x Jg=h(x_out)-Qh(c)`. For its own model and `g=c`, `Qh=2a c`, not `g`; summing the two cuts cancels pointwise (`W_+ + W_-=0`). The flawed `h-g` functional exactly reproduces earlier report's claimed `2(1-2a)n'^3` (`=3/2 n'^3` at `a=1/8`), while the true `R_coh` is `0`. Scope: finite non-gauge two-half-bit testbed; not actual Wilson.
  2. **`PROVED` exact corrected finite-bit testbed.** For product two-edge fair-bit laws (`g=c_e c_f`): adjacent collinear pair gives exact true `R_coh=n'^3` for `a=1/8,1/4` (`n'=4,6`); transverse pair gives `R_coh/n'^3=1/11` at `a=1/4,n'=4` (matching product-Gaussian) and `3/37` at `a=1/8,n'=4`. Thus the corrected non-Gaussian product testbed is consistent with `C<=1` on these configurations and supplies no counterexample to the product-Gaussian `C=1` mechanism. Scope: finite-bit product testbed only.
  3. **`PROVED` algebraic robustness + `NUMERICAL` finite-group testbed.** The Schur bracket `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` and the scalar `T_c` fibre-only blow-up `alpha_D=1, alpha_SDPI=1/(1-c^2)` survive exact rational checks. Independent 1D `Z_2` block-map spectra (`M=4,n'=2` recomputed and `M=6,n'=2` dense numerical) have `lambda_min(D_block)` untouched by `B=C^*A^{-1}C` (equivalently `alpha_SDPI=alpha_D=1` after the earlier report normalization), so these finite-group maps do **not** realize strict `alpha_SDPI>alpha_D`; the abstract `T_c` strict-gap family is retained, finite-group realization remains open in the scanned class.
  4. **`PROVED` Gaussian consistency check.** In the product-Gaussian single-edge `m=1` model the true block-map coherence is exactly `0`, while the earlier report `h-g` functional would produce `R/n'^3=1`; this mismatch independently diagnoses the missing `Q` projection and is not an actual-Wilson statement. The earlier report `beta_W=0` product-Haar character baseline `lambda_min=1+2/n'` (group-independent over compact/finite groups) is retained as a character-testbed robustness anchor.
  5. **Actual 4D SU(2) Wilson coherence, weighted `(W)`, uniform fibre margin, SDPI margin, and mass gap remain `OPEN`.** No model-class result here promotes any actual-Wilson row.
- **Scope:** exact finite-dimensional finite-bit/Gaussian/finite-group testbeds and block algebra; no actual 4D SU(2) Wilson theorem or counterexample is claimed.
- **Constants:** true fair-bit single-edge `R_coh=0`; flawed `h-g` value `2(1-2a)n'^3` (`a=1/8`: `3/2 n'^3`); collinear product fair-bit `R_coh=n'^3`; transverse `a=1/4`: `1/11`, `a=1/8`: `3/37`; Gaussian `m=1` true `R_coh=0` vs flawed `R/n'^3=1`; `T_c` values `alpha_SDPI=100/19,10000/199,1000000/1999` at `c=9/10,99/100,999/1000`; 1D Z2 `M=4,n'=2` `alpha_D=alpha_SDPI=1`, `kappa=1/49`, `W=1/7` (earlier report; matched by our independent operator build).
- **Files:** `the working archive/earlier report/{CLAIM.md,REPORT.md,checks.py,checks.log,fairbit_coh.py,explore_finitegroup.py,explore_ising.py}`; `checks.py` -> `checks.log` **44 PASS / 0 FAIL**, pure Python 3 stdlib exact `Fraction`.
- **One-line public summary:** Exact finite-bit computation shows the published anti-correlated fair-half-bit coherence counterexample is an artifact of a missing conditional-expectation projection (true coherence zero), while corrected product fair-bit tests stay within the coherence constant one and finite-group block maps preserve the Schur/fibre bounds.
- **Opening exploited:** earlier report C05-T3b fair-half-bit counterexample and its `h-g` functional; earlier report full-Gram/product-Gaussian coherence engine (`exact_coh.py`); earlier report exact Schur/fibre block algebra and 1D Z2 testbed; earlier report product-Haar SU(2) character baseline; earlier report sibling claim (weighted `K_W=2`, distinct lane, not duplicated).
- **Ledger item moved:** **C21-L4** - coherence/fibre/SDPI bridge-lemma attack with finite-group, Gaussian and character testbeds: moves from `OPEN` to a scoped kill/retain register with one exact new erratum (dead fair-bit counterexample), corrected exact product fair-bit testbed values, and finite-group Schur-gap non-realization in scanned 1D Z2 maps. Actual-Wilson inputs remain `OPEN`.

---

## 1. Opening -> result -> ledger status change

**Opening.** earlier report introduced an anti-correlated fair-half-bit model (`X_0,X_1 in {+-1}`, `P(++ )=P(--)=a`, `P(+-)=P(-+)=1/2-a`, `c=(X_0+X_1)/2`, `g(c)=c`) claiming `R_coh=(3/2)n'^3 > n'^3` at `a=1/8`, as a counterexample to "marginal conservation alone implies `C=1`". Its `scope_checks.py` section D defined `W_+=E[g|X_1]-g(c)` and `W_-=E[g|X_0]-g(c)`.

**Result.** The block-map definition is `w_x(g)=P P'_x Jg=(I-Q)E[Jg | exterior(V_x)]`, so the correct seam functions are `W_+=E[g|X_1]-Q E[g|X_1]`, not `h-g`. For the fair-bit law and `g=c`, `h(X)=2a X`, `Qh=2a c`, hence `W_+=h(X_1)-2a c` and `W_-=h(X_0)-2a c`; on every state `W_++W_-=2a(X_0+X_1)-4a c=0` pointwise. For the other mean-zero coarse function `c^2-2a`, `E[c^2-2a|X_i]=0` identically. Therefore `||sum_x w_x||^2=0` and `R_coh=0` for every mean-zero coarse `g` and all `a`. Our exact Fraction code reproduces both facts: true `R=0`, and the flawed `h-g` functional gives exactly `2(1-2a)n'^3` (`3/2 n'^3` at `a=1/8`), confirming that earlier report's number came from the unprojected functional.

**Corrected product fair-bit testbed.** We next computed the true coherence for the product two-edge fair-bit law (`4^2=16` fine states, exact 4D cut-state counts) for `g=c_e c_f`. For the adjacent collinear pair, `R_coh=n'^3` exactly (`n'=4,6`, both `a=1/8,1/4`); for the transverse pair, `R_coh/n'^3=1/11` at `a=1/4,n'=4` (same as product-Gaussian) and `3/37` at `a=1/8,n'=4`, all `<=1`. Hence the corrected finite-bit law supplies no counterexample to `C=1` on these configurations and the "marginals alone refute C=1" claim loses its only explicit witness.

**Ledger status change.** C21-L4 moves from bare `OPEN` to the kill/retain register below: one accepted report counterexample is killed (`C05-T3b`), the corrected testbed is recorded, and fibre/SDPI finite-group tests are scoped. No actual-Wilson G-row changes.

---

## 2. C21-L4 kill/retain register

| Lemma / testbed claim | Verdict | Exact evidence | Scope |
|---|---|---|---|
| earlier report C05-T3b fair-half-bit `R_coh=(3/2)n'^3>n'^3` | **KILLED (`COUNTEREXAMPLE` to claimed witness / `ERRATUM`)** | True `R_coh=0` for every mean-zero coarse `g`, all `a`; flawed `h-g` reproduces `2(1-2a)n'^3`; `checks.log` D1-D3 | finite non-gauge model; not Wilson |
| earlier report C05-T3a universal anchor ceiling `R_coh<=N_active` | RETAINED (`PROVED` algebra) | Cauchy-Schwarz; unaffected | general algebra |
| Product-Gaussian `C_*=1` coherence theorem | RETAINED (`PROVED` testbed) | independent exact checks; corrected fair-bit product pair gives `n'^3`, transverse `<=1` | product-Gaussian testbed only |
| Product fair-bit corrected testbed | NEW (`PROVED` exact finite) | collinear `R=n'^3`; transverse `1/11` (`a=1/4`), `3/37` (`a=1/8`) | finite-bit testbed only |
| Gaussian `m=1` true vs flawed `h-g` | NEW (`PROVED` exact) | true `R=0`; flawed `R/n'^3=1`; `checks.log` F1-F2 | product-Gaussian testbed |
| Schur bracket `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)` | RETAINED (`PROVED` algebra) | exact rational checks on `T_c`; earlier report theorem | block algebra |
| `T_c` fibre-only blow-up `alpha_D=1, alpha_SDPI=1/(1-c^2)` | RETAINED (`PROVED` algebra); strict gap not realized in scanned finite-group maps | `checks.log` G1-G2; 1D Z2 `M=4,6,n'=2` give `alpha_D=alpha_SDPI=1` | abstract block family vs 1D Z2 finite-group maps |
| Product-Haar `beta_W=0` character baseline `lambda_min=1+2/n'` | RETAINED (`PROVED`, earlier report; group-independent over compact groups) | minimal gauge-invariant closed-loop support has three base sites | product-Haar testbed only |
| Actual-Wilson coherence/weighted/fibre/SDPI inputs | `OPEN` | no actual-Wilson proof or counterexample claimed | actual 4D SU(2) Wilson |

---

## 3. Finite-group and character testbed details

- **1D `Z_2` product block maps.** Using `T=n'^{-1} sum_{x=0}^{M-1}(I-P'_x)` and `Q` the projection onto block-sum functions (earlier report conventions): `M=4,n'=2` gives spectra `D_block={1,1,3/2,7/4,2,2,2}`, `S_V={1,1,3/2,12/7,2,2,2}`, `alpha_D=alpha_SDPI=1`, `kappa=1/49`, `W=1/7`, reproducing earlier report. `M=6,n'=2` (64 states, dense float eigensolve) gives `lambda_min(D_block)=lambda_min(S_V)=1/3` before the `M/n'=3` normalization, i.e. `alpha_D=alpha_SDPI=1`; `M=6,n'=3` similarly gives `lambda_min=1/2` before factor 2, `alpha_D=alpha_SDPI=1`. The lowest eigenspace is not lowered by `B`, so these genuine finite-group block operators do not realize strict `alpha_SDPI>alpha_D`; `M=6` values are labelled `NUMERICAL` exploratory, while the algebraic bracket and `T_c` arithmetic are exact.
- **1D `Z_2` Gibbs exploratory check.** M=4,n'=2 Ising-cycle Gibbs weights `x=e^{-2K}` for `x=1/2,1/4,2,4` still give `alpha_D=alpha_SDPI` at the bottom (e.g. `x=2`: both `7/4=1.75`); no strict-gap realization in this scan.
- **Character testbed.** earlier report's exact SU(2) character result at `beta_W=0`, `lambda_min=1+2/n'`, is unchanged; the killed fair-bit model is unrelated to SU(2) character sums. No new actual-Wilson character bound is claimed.

---

## 4. Reproducibility

- `fairbit_coh.py`: pure stdlib `Fraction` exact evaluator of the true `w_x=(I-Q)E[g|exterior]` and the flawed `h-g` functional on 4D straight-path cut states; supports single edge, collinear and transverse pairs, `g=c` and product `g=c_e c_f`.
- `checks.py` -> `checks.log`: `TOTAL PASS=44 FAIL=0`, deterministic exact arithmetic; covers D (single-edge true `0` vs flawed `2(1-2a)n'^3`), E (corrected product fair-bit two-path values), F (Gaussian `m=1` comparison), G (`T_c` bracket/blow-up).
- `explore_finitegroup.py`, `explore_ising.py`: exploratory dense float spectra for 1D Z2 product/Gibbs block maps, labelled `NUMERICAL`; not used as exact certificates.
- Credits: earlier report `scope_checks.py` (read-only; its section D functional was tested and corrected), earlier report `exact_coh.py`/REPORT (cut-state geometry and product-Gaussian formulas), earlier report REPORT/checks (Schur algebra and 1D Z2 conventions), earlier report REPORT (SU(2) character baseline). No external material copied; no independent workers, no git, no `the public repository` edits.

## 5. Remaining OPEN items

1. Actual 4D SU(2) Wilson all-`g` coherence `R_coh<=C n'^3`, weighted `(W)`, uniform fibre margin `alpha_D`, SDPI margin `alpha_SDPI<=u-m` along dyadic towers remain `OPEN`.
2. Whether a valid non-product/Gaussian/finite-group counterexample to `C=1` from marginal conservation exists after the earlier report fair-bit witness is killed: open; corrected fair-bit product pair tests are consistent with `C<=1`.
3. Finite-group realization of strict `alpha_SDPI>alpha_D` in dimension >=2 remains open; scanned 1D Z2 product and Gibbs maps have equality at the bottom.
4. Actual-Wilson character chaos beyond `beta_W^2` and common-mode/seam elimination remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
