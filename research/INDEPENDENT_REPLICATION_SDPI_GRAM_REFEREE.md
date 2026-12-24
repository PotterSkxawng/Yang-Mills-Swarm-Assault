# Independent replication and referee report: sharp SDPI Gram chain, exact-product optimizers, and Cor. 102 constants

## Integrator card

- **Exact claims / labels.** Clean-room independent replication of the sharp SDPI Gram chain:
  (i) `PROVED` sharp cross-leakage `delta^2 <= alpha*beta*kappa` and general-block closure `C_B*(n) = (1+K_0/n)(1 + (u/m)K_1/(n-K_1))`, with the scalar extremizer saturating `77/60` (PASS);
  (ii) `PROVED` exact dyadic-product optimizer and boundary thresholds: root bracket `1.4000636 < m* < 1.4000637`, certified `0.063245729 < Phi_max < 0.063245735`, `K_1^{**}` in `(0.59417, 0.59418)`, `n^{-2}` threshold in `(2.0834, 2.0835)` and `n^{-2}` benchmark `0.2538 < Phi < 0.2540` (PASS);
  (iii) `PROVED` tower-summability criterion and critical growth, dyadic product bound (PASS);
  (iv) `PROVED-CONDITIONAL` Cor. 102 arithmetic and exact rational ceiling certificate `8/(625 e^2) < 61407/23338112 < log(3425/3416)` (PASS);
  (v) `PROVED` no-margin closure and exact `COUNTEREXAMPLE` families (vanishing margin; `c >= 1` obstruction) (PASS);
  (vi) landed finite-level optimizer claims: `PROVED` sharp three-norm frontier `delta^2 <= alpha*beta_0*kappa/(1-kappa)`, exact finite-level product optimizer `Phi_k(m)` with thresholds `K_1^{(k)}` (`k=1..8` table, `K_1^{(1)}=2`, `K_1^{(2)}=(sqrt(33)-3)/3`), monotone convergence, `k=1` closed forms, `k=2` cubic, `(K_0,K_1)` factorization/`k=1` frontier and linear-slice crossover `B=2*lambda-4` (PASS);
  (vii) `ERRATUM` (non-load-bearing): the general-`sigma` tower remark in the sharp-closure seed has a factor-2 inconsistency and fails its dyadic specialization (FAIL as written; dyadic main results unaffected);
  (viii) `ERRATUM` (minor certificate rounding): the landed finite-level report's printed `k=1` improved-gap bracket is slightly tighter than its displayed rational `e` interval certifies; corrected outward-safe endpoints are given below (values themselves are true for actual `e`);
  (ix) `ERRATUM` (wording only): one exact-product seed restates `beta = beta_0/(1-kappa)` for every block; only `beta <= beta_0/(1-kappa)` holds in general (scalar computations and all theorems survive).
- **Scope.** All replicated statements are exact Hilbert-block/scalar algebra, exact product/optimizer analysis, finite-model testbeds, and conditional consumer arithmetic. Actual 4D SU(2) Wilson inputs `(M1)-(M4)`, `(H1)` on all tori, diagonal-limit/regularity hypotheses, mass gap, and continuum existence remain `OPEN`; no seed proof or replication check closes them.
- **Constants.** `77/60` (extremal Gram frontier); `m* ~ 1.4000636250`; `Phi_max ~ 0.0632457319`; `K_1^{**} ~ 0.5941737946`; `n^{-2}` threshold `~2.083448864`, `n^{-2}` benchmark `~0.2539024`; `m_* = 16*varpi/(625 e^2 ell)`, `m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*`; benchmark `m_* > 1.0955e-4`, `m_*^{imp} > 2.6745e-4` at `ell=2`; finite-level `k=1` `Phi_1=1/6` exactly with `m_*^{Cor102}=4/(1875e^2) ~ 2.88715e-4`, `m_*^{imp}=1/(192e^2) ~ 7.04871e-4`; ceiling `8/(625 e^2) ~ 0.00173229 < log(3425/3416) ~ 0.00263120`.
- **Files.** `REPORT.md` (this referee report), `checks.py` (pure-stdlib clean-room replication, deterministic), `checks.log` (captured run: **59 PASS / 0 FAIL**).
- **One-line public summary.** Independent exact-arithmetic replication confirms the sharp SDPI Gram/optimizer/Cor. 102 chain and the finite-level optimizer/frontier, and identifies three non-load-bearing presentation errata (general-tower factor 2, a `k=1` gap bracket rounding, and an over-general scalar identity wording); actual Wilson inputs stay open.
- **Opening exploited.** Sharp-closure, exact-product, general-block threshold, and Lean-audit seed reports plus the Gaussian/character testbed dossier: all core formulas, constants, brackets, and counterexamples were recomputed from scratch in `fractions.Fraction` and 80-digit `Decimal` with independent algorithms (direct PSD determinants, independent bisection roots, explicit geometric tail bounds, independent rational `e`/`log` enclosures).
- **Ledger item moved.** Optimized constants and Cor. 102 propagation (referee replication): seed claims independently confirmed at documented scope, three non-load-bearing presentation/certificate errata adjudicated, no change to constants, theorems, or the actual-Wilson `OPEN` status.

---

## 1. Referee verdict table

| Item | Seed claim (short) | Independent verdict | Label after replication | Exact evidence |
|---|---|---|---|---|
| R1 | Sharp cross-leakage `delta^2 <= alpha*beta*kappa`; `beta <= beta_0/(1-kappa)`; scalar exact identities | **PASS** | `PROVED` | 5 rational scalar blocks exact; 60 deterministic rational diagonal `2+2` blocks exact |
| R2 | General-block closure `C_B*(n)` and `77/60` scalar extremizer | **PASS** | `PROVED` | Extremizer `S=81/1000, alpha=1, beta0=11/10, kappa=1/10, beta=11/9, delta2=11/90`; Gram det `=0` at `77/60`, `<0` below; 60-block closure test |
| R3 | Strict non-scalar gaps: `beta < beta_0/(1-kappa)` (`2<8/3` or `2<16/7`); `beta(2) < beta+delta2/(2-alpha)` | **PASS** | `COUNTEREXAMPLE` to equality wording only | Exact 4×4 rational blocks; gap `6/245` reproduced |
| R4 | Exact dyadic-product optimizer, root bracket, certified `Phi` bracket, leading surrogate comparison | **PASS** | `PROVED` exact algebra + rational brackets | `q(1.4000636)>1>q(1.4000637)`; exact `Phi(7/5) in (0.063245731824, 0.063245731825)`; certified `Phi* in [0.06324573187181, 0.06324573450698]`; `Phi(phi) ~ 0.062779085746`; leading surrogate `0.075739334826` |
| R5 | Boundary threshold `K_1^{**}=0.59417379456...` | **PASS** | `PROVED` + certified bracket | Exact geometric-tail bounds: `S(0.59417)<1/2<S(0.59418)` with margins `2.7e-6`, `4.4e-6` |
| R6 | `n^{-2}` branch threshold, benchmark, interior `K_1=2.5` point | **PASS** | `PROVED` + certified brackets | `G(2.0834)<1/2<G(2.0835)`; exact `Phi_n2 in [0.253902435536, 0.253902436166]`; `q2(1.115)>1>q2(1.116)`; `Phi_n2(1.115642)=0.0761577064` |
| R7 | Optimizer table rows and `K_0` budget `P(x)` | **PASS** | `NUMERICAL` (7 rows) / exact functional identity | 7 rows match to `1.7e-6` relative worst error; `P(1.644302)=10.000003` |
| R8 | Tower summability criterion, critical growth, dyadic bound, polynomial-log frontier | **PASS** | `PROVED` / `NUMERICAL` sanity | Exact `c=1,2` critical products; `c=1/2` ratio `1.000002` at `k=200000`; dyadic product bound for `k<=29`; polylog growth diff `0.1206` vs `0.0105` |
| R9 | General-`sigma` tower remark (`c_sigma`, `K_1^*`, `m^*`) | **FAIL / ERRATUM** | `COUNTEREXAMPLE` to stated formula (non-load-bearing) | Dyadic `sigma=2`: seed gives `c_sigma=2`, `m^*=1+sqrt3=2.732`, `K_1^*=0.25`; direct dyadic leading objective gives `m^*=phi=1.618`, `K_1^*=0.50`, derivative at `2.732` is `-0.1339 != 0` |
| R10 | Cor. 102 ratio, benchmark gaps, ceiling certificate | **PASS** | `PROVED-CONDITIONAL` + exact arithmetic | `m_* > 1.09550e-4`, `m_*^{imp} > 2.67456e-4`, ratio `625/256`; `8/(625*2.7182818^2)=0.00173229166 < 61407/23338112=0.00263118970 < log(3425/3416)`; required `varpi` `0.759455` (literal) / `0.311073` (repaired) |
| R11 | No-margin theorem, saturation, limit, vanishing-margin and `c>=1` counterexamples | **PASS** | `PROVED` / `COUNTEREXAMPLE` | Exact `CBmin=1.174829931972789...=1+K_no(10)/10`; `K_no(1e6)->5/3`; `Gamma_no=2.68991362`, `Phi_no=0.1858795`; vanishing-margin sequence `3.0202, 3.0002, 3.000002 -> 3`; `n/(n+1)>1-1/n` for finite `n` |
| R12 | Testbed separators: Wilson `V_2` channel, aligned pair, sector `1/81`, dense RP Gaussian `720/47` | **PASS** | `PROVED` finite/model identities; NOT actual-Wilson | Exact rational checks for `n'=2..29`, pair values `1/11`, `4/21`; `kappa(1/2,1/4)=1/81 != 1/25`; `3M(N-V)/(3N-V)=720/47` |
| R13 | Seed's `beta = beta_0/(1-kappa)` phrasing in one exact-product report, Lemma A | **FAIL as written / ERRATUM** | `PROVED` only for scalar/rank-one blocks; general case inequality | Same 4×4 rational block gives `beta=2 < 8/3`; downstream scalar proofs and bounds use `<=` and survive |
| R14 | Lean/CI formalization and statement fidelity flags | **NOT RE-RUN** | `PROVED` statement-level algebra only; public-doc flags carried | Formal Lean compile not rerun; all rational identities independently checked in Python; flagged `sorry` placeholders, sanitizer debris, and missing paths remain documentation issues, not mathematical errors |
| R15 | Actual-Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/regularity, gap/existence | **NOT A REPLICATION TARGET** | `OPEN` | No actual 4D SU(2) Wilson estimate is proved or refuted by the seed chain or here |
| R16 | Landed finite-level optimizer: exact `Phi_k`, stations `q_k=1`, thresholds `K_1^{(k)}`, `k=1..8` table, convergence to infinite optimizer | **PASS** | `PROVED` + certified brackets | `q_k` brackets for `k=2..8`; exact `Phi_1=1/6`; table values match to `5e-8` relative; exact `Phi_k(midpoint) > Phi_k(m_inf_lo)` for `k=2..8`; thresholds strictly decreasing to the `K_1^{*,ex}` bracket |
| R17 | Sharp three-norm frontier `delta^2 <= alpha*beta_0*kappa/(1-kappa)`; scalar attainment; strict 4×4 example | **PASS** | `PROVED` / `COUNTEREXAMPLE` to equality | Scalar rational block attains `delta^2=1/2`; 4×4 example has `delta^2=4/9 < 8/9` |
| R18 | `k=1` closed forms, `k=2` cubic/threshold, `(K_0,K_1)` frontier, linear-slice crossover, finite gap constants | **PASS** with minor bracket rounding | `PROVED` exact algebra + brackets | `K_1^{(1)}=2/9` at `a=1/2`; interior `Phi_1=2/9`; cubic `8m^3-7m-2` sign change on `(1.05454,1.05455)`; `3K^2+6K-8` sign change on `(0.91485,0.91486)`; slice at `lambda=B=4` endpoints `1/6`, mixed `3/20`; frontier formula exact at 3 samples |
| R19 | Landed finite-level `k=1` improved-gap bracket `(7.048712298e-4, 7.048712816e-4)` from `e in (2.7182818, 2.7182819)` | **ERRATUM (certificate rounding)** | true for actual `e`, not certified by displayed interval | Exact interval bound is `(7.048712297551e-4, 7.048712816166e-4)`; outward-safe bracket `(7.048712297e-4, 7.048712817e-4)` |
| R20 | Finite-scale Cor. 102 consumer theorem under `(M1)-(M3)`; Wilson instantiation | **PASS as conditional; OPEN for Wilson** | `PROVED-CONDITIONAL` | `Phi_1=1/6`, gap constants `4/(1875e^2)`, `1/(192e^2)` verified; no actual-Wilson `(M1)-(M4)` or `(H1)` proof |

---

## 2. What was independently recomputed

All checks are in `checks.py` (pure Python 3 standard library: `fractions.Fraction`, `decimal.Decimal`, no file reads, no network, deterministic LCG only). Every rational claim is checked in exact `Fraction` arithmetic; decimals are 80-digit `Decimal` displays. The run captured in `checks.log` reports **59 PASS / 0 FAIL**.

### 2.1 Sharp block algebra and Gram closure (`S1`, `S2`)

- Scalar `2×2` block identities `beta = beta_0/(1-kappa)` and `delta^2 = alpha*beta*kappa` verified exactly on five rational blocks; the factorization `beta + delta^2/(u-alpha) = beta*(1+(r-1)kappa)` verified exactly.
- Extremizer `(A,C,D,B_c)=(9/100,1/10,10/9,99/1000)`: `S=81/1000`, `alpha=1`, `beta_0=11/10`, `kappa=1/10`, `beta=11/9`, `delta^2=11/90`, frontier `77/60`, and `C_B*(10; K_0=K_1=1,u/m=3/2)=77/60`; exact Gram determinant is `0` at `77/60` and strictly negative below.
- Two exact 4×4 diagonal-block counterexamples reproduced: `beta=2 < 8/3 = beta_0/(1-kappa)` (with `delta^2=4/9 <= alpha*beta*kappa=2/3`), and the non-scalar Gram-threshold gap `beta(2)=6/5 < 60/49 = beta+delta^2/(2-alpha)` with exact difference `6/245`; also `beta=2 < 16/7` for the strict Schur-gain variant.
- 60 deterministic random exact rational diagonal `2+2` blocks satisfy `delta^2 <= alpha*beta*kappa`, `beta <= beta_0/(1-kappa)`, and the closure inequality `beta + delta^2/(u-alpha) <= (1+K_0/n)(1+(u/m)K_1/(n-K_1))` whenever the scalar bounds and `n>K_1` hold.

### 2.2 Exact-product optimizer and thresholds (`S3`, `S4`)

With `u_0=1+a`, `u=u_0+m`, `r=u/m`, `n_l=2^l n_0`, `Gamma(m)=prod_l (1+K_0/n_l)(1+rK_1/(n_l-K_1))`, and `Phi(m)=min(1/2,1/u)/Gamma(m)`:

- At the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, exact rational partial products plus geometric tail bounds give `Phi(7/5) in (0.0632457318244604505, 0.0632457318244607532)`, so both `Phi(7/5)>0.06324` and `<0.06325` are certified independently.
- The stationarity function `q(m)=u_0K_1(u_0+m)/m * sum_{k>=0} 1/(m n_0 2^k+u_0K_1)` satisfies `q(1.4000636)>1` (lower partial sum) and `q(1.4000637)<1` (partial sum plus exact geometric tail), giving the root bracket. Combining `Phi(m_L)` with a lower bound on `Gamma(m_H)` over weights gives the certified maximum bracket `0.06324573187181 < Phi_max < 0.06324573450698`.
- Decimal evaluation reproduces `m* ~ 1.4000636250`, `log Gamma ~ 1.8852323865`, `Gamma ~ 6.5878851998`, `Phi_max ~ 0.0632457319`; at `m=phi` the exact product value is `0.062779085746 < Phi_max`, while the leading surrogate is `0.075739334826`.
- The exact `n^{-1}` boundary threshold bracket `S(0.59417)<1/2<S(0.59418)` is proved with exact partial sums and geometric tail; true value `0.59417379456...` is confirmed. The `n^{-2}` threshold `G(2.0834)<1/2<G(2.0835)` is confirmed likewise.
- `n^{-2}` benchmark at `(K_0,K_1,n_0,a)=(0,1,2,0)`: exact rational product bounds give `0.2539024355355 < Phi_n2 < 0.2539024361662`, matching `0.2539024` and `log Gamma_n2=0.6776580173`.
- The `K_1=2.5` sentence in the `n^{-2}` corollary is consistently on the `n^{-2}` branch: `q_2(1.115)>1>q_2(1.116)` and `Phi_n2(1.115642)=0.0761577064`. (This point is easy to misread as an `n^{-1}` check, where `n_0=2<K_1` and that product is not defined.)
- Seven optimizer table rows (including boundary, interior, `a=0.5`, `K_1=1.8`, and the `K_1=0.1` rows) match to `1.7e-6` relative worst error. `P(1.644302)=10.000003`, versus leading `log(10)/2=1.1512925`.

### 2.3 Tower summability (`S5`)

- Exact critical-product identities `prod_{j<=k}(j+c)/j = k+1` (`c=1`) and `(k+1)(k+2)/2` (`c=2`) verified for `k=1..14`; `c=1/2` ratio to `k^{1/2}/Gamma(3/2)` is `1.000002` at `k=200000`.
- Dyadic product bound `prod_{m<k}(1+K n_0^{-1}2^{-m}) <= exp(2K/n_0)` checked in exact/interval arithmetic up to `k=29`.
- Polynomial-log frontier: numerical growth differences over `[50000,200000]` are `0.12056` for `ps=1` (slow divergence consistent with `log log k`) and `0.01050` for `ps=2` (convergent tail).
- `sigma=n_0 sum_{j>=1}1/n_{j-1}=2` for dyadic towers; polynomial `q=2` gives `zeta(2)=1.644934` (partial sum `1.644884`).

### 2.4 Cor. 102 arithmetic (`S6`)

- Rational `e` bounds `2.7182818 < e < 2.7182819` certified by 20-term Taylor lower and 14-term Taylor remainder upper bounds.
- With the certified `varpi>0.06324`, exact rational arithmetic gives `m_* > 1.09550e-4 > 1.09e-4` and `m_*^{imp} > 2.67456e-4 > 2.67e-4` at `ell=2`, with exact ratio `m_*^{imp}/m_* = 625/256`.
- Exact rational ceiling certificate: `8/(625*2.7182818^2) = 0.0017322916617 < 61407/23338112 = 9/3416 - (1/2)(9/3416)^2 = 0.0026311897038 < log(3425/3416) = 0.0026311957`. Required `varpi` is `0.759455` for literal Cor. 102 (impossible since `varpi<=1/2`) and `0.311073` for the repaired consumer constant (benchmark `0.06325` remains below).

### 2.5 No-margin theorem and counterexamples (`S7`)

- Exact rational scalar saturation at `n=10, c=3, K_0=1, K_1=2`: `C_B^{min}=1.1748299319727891...=1+K_{no}(10)/10`.
- Limit `K_{no}(10^6)=1.666667333... -> K_0+K_1/c=1.666666666...`.
- Ideal tower `c=1, K_0=0, K_1=1, n_0=2`: `Gamma_no=2.68991362`, `Phi_no=0.1858795`, about `2.94x` the fixed-margin exact `0.063246`.
- Vanishing-margin scalar blocks: `C_B^{min}(n)=3.020202, 3.000200, 3.000002 -> 1+uK_1=3` at `n=10,100,1000`; and `n/(n+1) > 1-1/n` strictly for every finite `n`, so `c>=1` is incompatible with the product-Haar lower bound.

### 2.6 Testbed separators (`S8`)

- Wilson `V_2` leading channel `n'^2(2n'^2-2n'+1)/(2n'-1) < n'^3` for exact rational `n'=2..29`.
- Aligned pair `2(1-2/n')^2/(3+10/n')` gives `1/11` (`n'=4`) and `4/21` (`n'=6`), limit `2/3`.
- Single-edge sector `kappa(1/2,1/(2n))=1/(4n+1)^2 <= 1/(16n^2)`; erratum witness `kappa(1/2,1/4)=1/81 != 1/25`.
- Dense RP Gaussian `3M(N-V)/(3N-V)=720/47` at `N=16, V=1, M=16`.
- These are finite-model/testbed statements; none is an actual-Wilson estimate, and the seed dossiers label them as such.

### 2.7 Landed finite-level optimizer report (`S9`)

A concurrent finite-level report landed during this replication and was refereed with the same clean-room method:

- Three-norm frontier `delta^2 <= alpha*beta_0*kappa/(1-kappa)` verified exactly on a rational scalar block (attainment) and on the strict 4×4 block (`4/9 < 8/9`).
- `k=1` closed forms: at benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `q_1(1)=2/3<1` is boundary-optimal, `Gamma_1=3`, and `Phi_1=1/6` exactly. At `a=1/2,n_0=2`, the threshold `K_1^{(1)}=n_0(1-a)^2/(1+a)^2=2/9` satisfies `q_1(m_b)=1`; at `K_1=1/2`, `m_1^*=3/4` and the interior formula gives `Phi_1^*=2/9` exactly.
- `k=2` benchmark: `q_2(m)=1` is equivalent to the cubic `8m^3-7m-2=0`, with exact sign change on `(1.05454, 1.05455)`; the threshold quadratic `3K^2+6K-8=0` has root `(sqrt(33)-3)/3` bracketed in `(0.91485, 0.91486)` by exact square comparisons.
- Finite-level table (`k=2..8`): all `q_k(m_low)>1>q_k(m_high)` brackets hold exactly; all `Phi_k^*` table values match to `5e-8` relative; exact rational comparisons confirm `Phi_k(midpoint) > Phi_k(m_{inf,low})` for every `k=2..8`; thresholds satisfy `K_1^{(2)}>...>K_1^{(8)}>K_1^{*,ex}` with all brackets exact.
- Linear slice `K_0+lambda K_1=B` at `lambda=4,B=4`: both endpoints give `1/6` and the mixed point `(2,1/2)` gives `3/20 < 1/6`; explicit `k=1` frontier formula `K_0^{max}=n_0[(1/(2varpi))((n_0-K_1)/(n_0+K_1))-1]` verified exactly at three parameter triples, with rate failing above and passing below the frontier.
- `k=1` gap constants at `ell=2`: `m_*^{Cor102}=4/(1875e^2) in (2.887152557e-4, 2.887152770e-4)` and `m_*^{imp}=1/(192e^2)` true value `~7.04871267e-4`; the printed `m_*^{imp}` bracket is slightly tighter than the displayed rational `e` interval certifies (see E3).

---

## 3. Errata and adjudications

### E1 (non-load-bearing). General-`sigma` leading-surrogate remark has a factor-2 inconsistency

The sharp-closure report's final remark defines `sigma := n_0 sum_{j>=1} 1/n_{j-1}` and states for the leading surrogate `C_{B,j} <= 1+K(m)/n_{j-1}`, `K(m)=K_0+rK_1`:
`c_sigma = 2*sigma*(1+a)*K_1/n_0`, `K_1^* = n_0(1-a)^2/[4(1+a)*sigma]`, `m^* = (c_sigma + sqrt(c_sigma^2+4c_sigma(1+a)))/2`, and `Phi_max = min(1/2,1/u^*) exp[-sigma(K_0+rK_1)/n_0]`.

Direct differentiation of the stated exponent gives the correct stationarity equation
`-1/u + sigma*K_1*u_0/(n_0 m^2) = 0`, i.e. `m^2 = (sigma*u_0*K_1/n_0)(u_0+m)`. Hence the consistent constants are
`c_sigma = sigma*(1+a)*K_1/n_0` (no factor 2), boundary `K_1^* = n_0(1-a)^2/[2(1+a)*sigma]` (`/2`, not `/4`), and interior `m^*=(c+sqrt(c^2+4c(1+a)))/2`. Equivalently, if the exponent were `-2*sigma(K_0+rK_1)/n_0`, the stated `c_sigma` and `/4*sigma` threshold would be mutually consistent.

Independent check at the dyadic specialization `sigma=2`, `(K_1,n_0,a)=(1,2,0)`: the stated formulas give `c_sigma=2`, `m^*=1+sqrt(3)=2.73205`, `K_1^*=0.25`; but the direct dyadic leading objective `Phi(m) ~ (1+m)^{-1} exp[-(1+1/m)]` has derivative `-1/(1+m)+1/m^2`, zero at `m=phi=1.61803` (derivative at `2.73205` is `-0.1339`), and its exact boundary threshold is `K_1^*=1/2`. The stated formula therefore fails its own dyadic specialization. The error is confined to the optional general-tower remark; the dyadic optimizer, thresholds, and all main theorems are unaffected and verified (R4-R6).

### E2 (wording only). `beta = beta_0/(1-kappa)` restated as a general-block identity

One exact-product seed report (Lemma A) states `beta = beta_0/(1-kappa)` for every positive block, and another seed report prints the same phrase while immediately listing the strict-gain correction. The wave already contains the exact rational 4×4 counterexample (`A=D=I_2`, `C=diag(1/2,0)`, `B_c=diag(1,2)`) with `beta=2 < 8/3=beta_0/(1-kappa)`; the strict variant gives `beta=2<16/7`. The correct general statement is the inequality `beta <= beta_0/(1-kappa)`. All scalar-block identities, optimizer computations, and closure theorems use either scalar blocks (where equality holds) or the inequality, so no numerical constant or theorem changes. The seed report's closure proof should read `beta <= ...` rather than `beta = ...`.

### E3 (minor certificate rounding). Landed finite-level `k=1` improved-gap bracket is tighter than its displayed `e` interval

The landed finite-level report states the `k=1` improved-gap bracket `7.048712298e-4 < m_*^{imp} < 7.048712816e-4` "using `e in (27182818/10^7, 27182819/10^7)`". Direct exact interval arithmetic with that coarse `e` interval gives only
`7.048712297551e-4 < 1/(192e^2) < 7.048712816166e-4`;
the printed lower endpoint `7.048712298e-4` is above the certified lower bound and the printed upper endpoint `7.048712816e-4` is below the certified upper bound. Both printed endpoints are in fact true for the actual value of `e` (`1/(192e^2)=7.048712668...e-4`), so the mathematical claim is correct; only the displayed rational certificate is over-tight. Use the outward-safe bracket `7.048712297e-4 < m_*^{imp} < 7.048712817e-4` when deriving it from the stated rational `e` bounds, or state a sharper rational `e` interval. The corresponding `m_*^{Cor102}` bracket `(2.887152557e-4, 2.887152770e-4)` is valid from the stated interval.

### E4 (scope / documentation, carried from seed audit)

- Lean/CI seed claims are statement-level rational algebra: the abstract Hilbert-space operator lemma and all actual-Wilson/(M1)-(M4) statements are explicitly out of formal scope. The formal seed's published CI flags (three declared code `sorry` placeholders, sanitizer debris, nonexistent `lean/...` path references in docs) are documentation/statement-fidelity issues, not failures of the replicated rational identities. The kernel build was not rerun here; the rational cores were independently re-verified in exact Python arithmetic.
- No toy-to-Wilson leak was found in the seed reports: Gaussian/character/coherence identities, the Wilson `V_2` channel, aligned-pair and sector calculations are labeled finite/testbed results, and actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/regularity, and mass-gap/existence targets remain `OPEN`.
- One tiny typo in the landed finite-level report's strict 4×4 witness line duplicates `D`: it writes `A=D=I_2, C=diag(1/2,0), D=diag(1,2), B_c=diag(1,2)`, where the quoted invariants correspond to `D=I_2`; the invariant values and the strict frontier inequality are independently confirmed as `delta^2=4/9 < 8/9`.

---

## 4. Scope statement

This replication proves no new actual 4D SU(2) Wilson estimate, no continuum mass gap, and no existence theorem. It independently confirms the exact algebra/analysis behind the sharp SDPI Gram chain, its exact-product optimizers and thresholds, the tower-summability frontier, the conditional Cor. 102 constants, the finite-level optimizer/frontier, and the finite-model separators; it flags the general-`sigma` remark as an erratum, the general-block identity wording as corrected to an inequality, and one finite-level gap-bracket endpoint rounding. All actual-Wilson inputs remain `OPEN`.

## 5. Reproducibility

From this report's directory:

```sh
python3 checks.py > checks.log 2>&1
tail -1 checks.log   # SUMMARY PASS=59 FAIL=0
```

No external papers, repositories, or unlicensed material were copied or used; all checks are original pure-standard-library code.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
