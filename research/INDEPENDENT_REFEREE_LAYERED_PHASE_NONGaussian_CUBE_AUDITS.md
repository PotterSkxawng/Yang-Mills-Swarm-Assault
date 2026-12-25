# earlier report REPORT - Independent replication and referee verdicts for layered separators, operator-norm erratum, non-Gaussian barrier, cube margins, and thin-rectangle audit

## Integrator card

- **Exact claims / labels:**
  1. `PASS` (replication of exact erratum): the layered sign-character phase rule `||P_x phi||^2 <= m^4` is false; independent exact enumeration reproduces `E[delta_out^2]=2/5` at `K=2`, `m=1/2`, cube norm `m^2 E[delta_out^2]=1/10 > 1/16=m^4`, and the values `29/224` (`K=3`), `31/205` (`K=4`), `5471/29930` (`K=6`); `K=1` is the degenerate `m^4` case; `K=240` legal minimum gives `E[delta_out^2] > 0.999999` (exact rational). Corrected ceiling `m^2` confirmed. Scope: constrained layered sign-character model only.
  2. `PASS` / erratum confirmed: the operator-norm claim `beta_{n'}(g)=max_rho |c_rho|/d_rho^{(n'+1)/2}` is NOT `||R_g||`. Independent exact `D8` brute force for `g=chi_2` gives single-chain `||R_g phi||^2 = 1/8` (`n'=2`), `1/32` (`n'=4`), coherent state quotient `1/4=Lambda^2` in both (`2^1=2`, `2^3=8` ratio), and full operator norm squared `1/4` via exact `8x8` Gram matrix (`(A^*A)^2=(1/4)A^*A`, `trace=1`). At `m=1/4` (legal, `m Gmax=1/2`), exact `rho_8=79429921779019309/214738561342504960 ≈ 0.369891 > 1/8`; monotone martingale `rho_240 >= rho_8` implies `m^2 Lambda^2 rho_240 > 1/512 = m^2 beta_4^2`, so the `m^2 beta_{n'}^2` cube bound is false. Boundary `m=1/2` (`m Gmax=1`) confirmed non-strict/full-support failure; corrected SU(2) `Tr_fund` legal `m=1/4` rate `63/64`, boundary limit `15/16`; `127/128`/`511/512` remain withdrawn.
  3. `PASS` + `FAIL/ERRATUM` (earlier report): Theorems 1-2 (product non-Gaussian barrier `E_n >= Var`; Holley-Stroock comparison `lambda_n(mu) >= (c/C)lambda_n(nu)`) and Proposition 3 (full-support identity-covariance parity family `E_1/Var = 1-eps^2`) are `PROVED` and independently checked. Theorem 4's first inequality `E_n^{mu_beta}(f) >= exp(-12 beta_W L^4) Var_{mu_beta}(f)` for all real `f` is `PROVED` under the stated plaquette normalization `cos theta_p=(1/2)Re Tr U_p` (`P=6L^4`). **However earlier report Theorem 4's gauge-invariant clause using `(1+1/n)^2` and its claimed sharp constants are FALSE / ERRATUM:** at `beta_W=0`, the single-plaquette gauge-invariant function has exact quotient `N/n^4 = 1+2/n < (1+1/n)^2` (`n=2: 2<9/4`; `n=3: 5/3<16/9`; `n=4: 3/2<25/16`; `n=5: 7/5<36/25`). Corrected valid enhanced margin is `exp(-12 beta_W L^4)(1+2/n)` (or the unconditional `exp(-12 beta_W L^4)`); the claimed `9/4,16/9,25/16,81/64,289/256` values are wrong (correct `1+2/n = 2,5/3,3/2,5/4,9/8`).
  4. `PASS` (replication of exact cube audit): earlier report's thin-rectangle counts in the minimal legal `Z2` layered geometry `(M,n')=(16,4)` are independently reproduced: `4x1` rectangle has `N_B=624`, `608` invalid cubes, matched histogram `{(1,1):16}` (no even `(2,0)` cubes), exact quotient `39/16 - rho_240/64`, strictly larger than inherited `549/256`; `1x1` plaquette has `N_B=384`, no matched cubes, quotient `3/2`; our independent exact `rho_240` has 5577-digit numerator/denominator. Scope: layered `Z2` model only; `BP_loc(n',1-m^4)` remains `OPEN`.
  5. `PASS` (replication of core separator theorem): earlier report deterministic common-mode separator seam cancellation is independently verified by integer-potential consistency on all cycles of the non-path subgraph for `(M,b)=(8,2)`, boxes `s=2,3,4` across shifts (`1190` non-path edges, zero cycle residual); legal geometry `n'^2<|S|` and `n'+1<M` checked; the product-Haar ANOVA reduction and `E'_{n'}(f_4)=0`, `Var=v>0` split obstruction `v/C_A<=0` are confirmed. Scope: constrained pure-link layered class only, not actual finite-`beta` Wilson.
- **Scope:** every replicated positive/negative statement is an exact finite-model, finite-group, finite-dimensional, or fixed-finite-torus statement in the stated model class. No infinite-volume, all-tori uniform, continuum, mass-gap, or Clay claim; actual 4D SU(2) Wilson `(H2)`, `(H1)`, `BP_loc`, `E`, `FVC`, UV-wing, mass gap remain `OPEN`.
- **Constants:** `1/10 > 1/16`; `2/5, 29/224, 31/205, 5471/29930`; `E[delta^2]_{K=240} > 0.999999`; `beta_2^2=1/8`, `beta_4^2=1/32`, `Lambda^2=1/4`; `rho_8=79429921779019309/214738561342504960`; `m^2 Lambda^2 rho_8 > 1/512`; `63/64`, `15/16`; corrected zero-coupling sharp `1+2/n` (`2,5/3,3/2,5/4,9/8`) vs refuted `(1+1/n)^2` (`9/4,16/9,25/16,81/64,289/256`); `exp(-12 beta_W L^4)`; earlier report `(N_B,invalid,hist)=(624,608,{(1,1):16})`, quotient `39/16 - rho_240/64`, inherited `549/256`; `384`, `3/2`; earlier report `(n_0/L_0)^4`.
- **Files:** `REPORT.md`, `CLAIM.md`, `referee.py` (pure Python 3 stdlib, deterministic, exact `Fraction`/integer), `referee.log` (**94 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** Independent exact replication confirms the layered phase erratum, the D8 operator-norm/`beta` erratum, the non-Gaussian bounded-density barrier (while refuting its superseded `(1+1/n)^2` Wilson gauge-invariant constant in favor of `1+2/n`), the earlier report thin-rectangle cube audit, and the deterministic common-mode seam-cancellation separator.
- **Opening exploited:** earlier report/earlier report phase erratum and corrected formula; earlier report `beta_{n'}` vs `Lambda` D8 erratum; earlier report non-Gaussian density-bounded barrier and finite-volume Wilson margin; earlier report thin-rectangle cube audit; earlier report deterministic common-mode separator; earlier report/earlier report zero-coupling anchor-count correction.
- **Ledger item moved:** C08-L2 (`BP_loc` margins / corrected constants), C08-L3/C08-L7 (layered separator scope/constants), with a direct erratum to earlier report Theorem 4's gauge-invariant Wilson constant `(1+1/n)^2` (C08-L2/L6) and `PASS` referee verdicts for the campaign's strongest replicated results.

---

## 1. Verdict table

| Target | Independent method | Verdict | Scope |
|---|---|---|---|
| earlier report/earlier report phase erratum `||P_x phi||^2 <= m^4` | Brute-force `Z2` sign configurations `K<=8`; exact grouped multinomial `K=240` | **PASS** (erratum and corrected `m^2 E[delta^2]` confirmed) | constrained layered sign model |
| earlier report `beta_{n'}` vs `Lambda` D8 erratum | Exact `D8` group/representation, brute-force `R_g` on `8^{n'}` tuples (`n'=2,4`), `8x8` exact Gram, exact `rho_K` multinomial | **PASS** (single `1/8,1/32`; coherent/full `1/4`; cube-bound counterexample certified) | constrained layered class |
| earlier report Theorems 1-2, Proposition 3 | Proof audit + exact product ANOVA / parity-family enumeration `N=4` | **PASS** | finite-product measures / abstract family |
| earlier report Theorem 4 first inequality | Proof audit: density oscillation `<=12 beta_W L^4`; product barrier + Holley-Stroock | **PASS** (`exp(-12 beta_W L^4) Var`, all real `f`) | actual Wilson, fixed finite torus |
| earlier report Theorem 4 gauge-invariant `(1+1/n)^2` clause | Independent 4D anchor counting for unit plaquette; exact quotient `1+2/n` | **FAIL / ERRATUM**: refuted at `beta_W=0`; `1+2/n < (1+1/n)^2`; corrected constant `1+2/n` | actual Wilson `beta=0`; finite torus |
| earlier report thin-rectangle cube audit | Independent cube/translate enumeration `(M,n')=(16,4)`, `L=1,4`; exact `rho_240` | **PASS** (`624/608/{(1,1):16}`; `384`; `3/2`) | layered `Z2` model |
| earlier report deterministic separator | Independent non-path graph potential on `M=8,b=2` boxes; geometry/split checks | **PASS** (seam cancellation, `BP_loc(n',1)`, `E'=0`, `C_A=infinity`) | constrained pure-link layered class |

## 2. R1 - Layered sign-character phase erratum (PASS)

The independent enumeration uses the exact marginal weight `P(chi)=2^{-K} * 1/2[prod(1+m chi_l)+prod(1-m chi_l)]` and `delta_out=O/E`. At `m=1/2`:

- `K=1`: `E[delta^2]=1/4=m^2`, `m^2 E[delta^2]=1/16=m^4` (degenerate two-line case).
- `K=2`: `E[delta^2]=2/5`, `m^2 E[delta^2]=1/10 > 1/16`.
- `K=3`: `E[delta^2]=29/56`, cube norm `29/224`.
- `K=4`: `E[delta^2]=124/205`, cube norm `31/205`.
- `K=6`: `E[delta^2]=10942/14965`, cube norm `5471/29930`.
- `K=240`: exact grouped sum `E[delta^2] > 0.999999`, and `m^2 E[delta^2] < m^2=1/4`.

Strict monotonicity in `K=1..10` holds; the corrected per-mode ceiling is `m^2`, not `m^4`.

## 3. R2 - D8 operator-norm erratum (PASS / erratum confirmed)

Using the real 2D faithful representation of `D8` and `g=chi_2` (`v=1`, `Gmax=2`, `d=2`), exact enumeration over all `8^{n'}` tuples gives:

- normalized chain tensor norm² `=1`; `||R_g phi_chain||^2 = 1/8` (`n'=2`), `1/32` (`n'=4`), equal to `|c|^2/d^{n'+1} = beta_{n'}^2`;
- coherent sum over all `d^{n'-1}` intermediate indices has norm² `2` (`n'=2`) and `8` (`n'=4`), and quotient `||R_g sum||^2 / ||sum||^2 = 1/4 = Lambda^2` in both cases; ratio `2^{n'-1}` (`2,8`);
- full operator `A_{D,x}=chi_2(xD)/8` satisfies `(A^*A)^2=(1/4)A^*A`, `trace(A^*A)=1`, so `||R_g||^2=1/4` exactly.

At `m=1/4` (`m Gmax=1/2<1`), exact `rho_K = E[delta_t^2]` values are monotone, e.g. `rho_1=1/16`, `rho_2=19/160`, `rho_4=159053/734720`, `rho_8=79429921779019309/214738561342504960 ≈ 0.369891 > 1/8`. Since `rho_K` is a bounded martingale `E[delta_t^2]` in `K`, `rho_240 >= rho_8 > 1/8`, so `m^2 Lambda^2 rho_240 > m^2 Lambda^2 rho_8 > 1/512 = m^2 beta_4^2`. Thus earlier report Lemma 3/Proposition 5's `m^2 beta_{n'}^2` cube bound is false as claimed; the certified replacement is `m^2 Lambda^2 rho_K`.

Boundary verification: at `m=1/2`, `m Gmax=1`, `q_+(identity)=1/4` and `q_+(r^2)=0` (and swapped for `tau=-1`), so a `K=2` joint configuration mixing `identity` and `r^2` has zero density: the strict-domain hypothesis `m Gmax<1` and full support matter. Corrected rates: `Tr_fund` legal `m=1/4` gives `63/64`; boundary limit `m->1/2` gives `15/16`; `127/128`/`511/512` are withdrawn (consistent with earlier report's independent boundary audit).

## 4. R3 - earlier report barrier and Wilson margin (PASS + ERRATUM)

- **Theorem 1 (`PASS`).** Orthogonal coordinate ANOVA under any product measure gives `P_x f_B=0` for `B cap V_x != empty`, `N(B)>=N({e})=n^4`, hence `E_n^nu(f)>=Var_nu(f)`, sharp at a centered single-coordinate function. Exact diagonal check on the 4D `L=2,n=1` torus: `N(A)>=1` for all `2^{16}-1` nonempty supports, minimum 1.
- **Theorem 2 (`PASS`).** For `0<c<=rho<=C`, `P_x^mu f` is exterior measurable, so `E_mu[(f-P_x^mu f)^2] >= c E_nu[(f-P_x^mu f)^2] >= c E_nu[(f-P_x^nu f)^2]`; `Var_mu(f)<=C Var_nu(f)`; hence `lambda_n(mu)>=(c/C)lambda_n(nu)`. Checked exactly on the parity family.
- **Proposition 3 (`PASS`).** For `N=4`, `eps in {1/2,3/4,9/10,24/25}`, exact enumeration confirms full support (`min mu=2^{-N}(1-eps)>0`), mean 0, covariance `I`, `Var(x_1)=1`, `E_1(x_1)=1-eps^2`, and `1-eps^2 >= (c/C)=(1-eps)/(1+eps)` with exact ratio `(1+eps)^2`.
- **Theorem 4 (`PARTIAL`).** Under its stated normalization `cos theta_p=(1/2)Re Tr U_p in [-1,1]` and `P=6L^4`, `max log rho_beta - min log rho_beta <= 2 beta_W P = 12 beta_W L^4` is exact (`L=4,6,8` checked). Theorem 2 with product Haar `lambda_n>=1` gives the valid actual-Wilson fixed-torus margin `exp(-12 beta_W L^4)` for all real `f`.
- **earlier report erratum (`FAIL` of gauge-invariant `(1+1/n)^2` clause).** The report's gauge-invariant second inequality and its zero-coupling sharp constants rely on the superseded earlier report four-corner count. A unit plaquette has four links but only **three link-base sites** `{0,e_1,e_2}`; the corner `e_1+e_2` is the base of no plaquette link. Independent anchor enumeration on `L=2n+4` gives `N=n^3(n+2)` for `n=2,3,4,5` (`32,135,384,875`), so the gauge-invariant single-plaquette quotient is `N/n^4 = 1+2/n`, strictly below `(1+1/n)^2` by `1/n^2`. At `beta_W=0`, `mu_beta` is product Haar, so earlier report Theorem 4's assertion `E_n(f)>=(1+1/n)^2 Var(f)` is false (`n=2: 2<9/4`; `n=4: 3/2<25/16`). The exact Z2 four-link plaquette character verifies mean 0, variance 1, and zero conditional mean in every link (single ANOVA component). Corrected valid enhanced statement: `E_n^{mu_beta}(f) >= exp(-12 beta_W L^4)(1+2/n) Var_{mu_beta}(f)` for gauge-invariant `f` (using the corrected product-Haar constant independently confirmed here and in earlier report/earlier report); the unconditional `exp(-12 beta_W L^4)` bound is valid without it. earlier report check E and its constants list must be revised; convention caveat: if the unnormalized action `exp(beta sum Re Tr U_p)` is used, the oscillation exponent doubles to `24 beta_W L^4`.

## 5. R4 - earlier report thin-rectangle cube audit (PASS)

Independent literal cube-convention enumeration (`V_x` contains links whose base vertex lies in `x+{0,...,n'-1}^4`, `M=16,n'=4`):

- `1x1` unit plaquette: `N_B=384`, all 384 meeting cubes matched-zero, quotient `384/256=3/2`.
- `4x1` thin rectangle (10 links, certified cycle): `N_B=624`; `608` cubes have `P_x f=0` (invalid/partial/connector overlap); exactly `16` valid matched cubes all with `(T,o)=(1,1)`; zero `(2,0)` cubes. Exact quotient `(624 - 16 m^2 rho_240)/256 = 39/16 - rho_240/64`; at `m=1/2`, at `rho=1` this is `155/64 > 549/256`; with `rho_240<1` it is slightly larger.
- Our independent exact `rho_240` has 5577-digit numerator and denominator, matching the report's precision claim.

Scope: Z2 sign-character layered pure-link model only; the corrected loop still does not refute `BP_loc(n',1-m^4)`, which remains `OPEN`; actual-Wilson targets remain `OPEN`.

## 6. R5 - earlier report deterministic common-mode separator (PASS)

Independent graph enumeration for `(M,b)=(8,2)` boxes of vertex side `s=2,3,4` across multiple torus shifts (`1190` non-path edges) finds an integer potential `p` with `p(v)-p(u)=1` on every special non-path direction-1 edge and `0` on every other non-path edge; every cycle residual is zero. This independently confirms Lemma A (seam cancellation) in the checked geometry. Legal rows `(n_0,L_0,b)=(2,8,2),(2,8,4),(3,10,4),(2,16,2),(2,8,8)` satisfy `n'^2<|S|`, `n'+1<M`, and `eps=(n'/M)^4=(n_0/L_0)^4`. Combined with the independent product-Haar ANOVA check (`E_prod>=Var`) and the split logic (`Var(f_4)>0`, `E'_{n'}(f_4)=0` because every cube misses a line and outside links determine `f_4=g(sigma_1)`), the obstruction `v/C_A<=0` is impossible for finite `C_A>0`: `E+FVC+(H1)+RP+BP_loc(n',1) ⇏ (H2)_diag`. Scope: constrained pure-link layered class only; this does not touch actual finite-beta Wilson, whose missing input is quantitative volume-uniform isotropic temporal-spatial plaquette curvature coupling.

## 7. Remaining open frontier

All actual-Wilson targets remain `OPEN`: all-tori/all-`beta` `(H2)`, `(H2)_diag`, `(H1)`, `BP(n_0,varpi)`, `BP_loc`, uniform `lambda_min^perp`/four-block `W`-`K_g`, `(X_avg)`, `(BL)`, UV-wing `(GC*)/(CD-poly-W)/(SVG-W)`, `E/FVC`, mass gap, Clay. earlier report's qualitative skeleton and weak-isotropic reweighting counterexamples were read but not independently re-enumerated here; its boundary rates `63/64` (legal `m=1/4`) and `15/16` (limit) are confirmed by the D8/SU(2) computations above.

## 8. Reproducibility

From this report's directory: `python3 referee.py > referee.log 2>&1` (pure Python 3 standard library, deterministic exact `Fraction`/integer arithmetic, no sibling code read or imported). Expected `SUMMARY: 94 PASS, 0 FAIL`, exit 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
