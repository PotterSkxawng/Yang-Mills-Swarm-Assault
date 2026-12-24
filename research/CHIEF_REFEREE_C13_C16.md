# Chief Referee Verdicts for Campaigns C13-C16: Labels, Constants, Errata, Source Fidelity, and Actual-Wilson Scope

## Integrator card

- **Exact claims / labels:**
  1. **COUNTEREXAMPLE / ERRATUM (C13-L4 trajectory thresholds):** the unqualified trajectory-sharp terminal-`h` theorem of the C13 seed report (conditions `D'/h <= R1(beta)` and `rho/h <= R2(beta)` with terminal `h = u_N = g_N^{-2}`) is **false as stated on the admitted band class**. Witness `A=1, E=2, beta=1/10, gamma=1/5, h=29, u=(31,51/2,29)`: all band inequalities and `u_j >= gamma^{-2}` hold; `D'/h=11/58 <= 21/100=R1`; `rho/h=7/58 <= 21/121=R2`; yet `g_1^2/g_0^2 = u_0/u_1 = 62/51 > 121/100=(1+beta)^2` (violates both the stated comparison and the universal `(1+beta)` comparison). The proof silently assumes the missing hypothesis `u_j >= h` for all `j <= N`. The repaired all-band terminal-`h` criterion `D'/(h-rho) <= R1` correctly rejects the witness (`11/51 > 21/100`). The terminal-floor class `T1` (`u_j >= h`) retains `D'/h <= R1` and is `PROVED`; `T0` (printed band `D' gamma^2 <= R1`) and `T2` (step-invariant, `(3A/2)/h <= R1`) survive. Critical exponent `nu=2` exact, `kappa_*=6` minimal for the bounded power-sum form, sharp `n0 = ceil(8E/A_L)` survive (`PROVED`). All actual 4D SU(2) Wilson C13 targets remain **`OPEN`**.
  2. **PROVED finite + ERRATUM/repair (C14-L2/L3):** independent 384-element `B_4` character enumeration gives the ambient table `Hom_{B4}(Sym^m R^4 x R^4 x V4, V6big) = (0,1373,0,6841,0,19142,0)` (`m=0..6`), `Hom(Sym^m R^4 x R^4 x V4, 1) = (0,3,0,12,0,31,0)`, `Hom(R^4 x V4,V5)=53`, and order-zero `d_C=6` vanishing. The landed physical-quotient computation is independently reproduced at character level: `dim V6=500` via `V6 = Lambda^3 L2 (+) L2 (x) J4 (+) Sym^2 L3` (`dim 20 + 270 + 210`), giving the **physical** table `Hom_{B4}(Sym^m R^4 x R^4 x V4, V6) = (0,889,0,4413,0,12326,0)`; the 90-dimensional differentiated-Bianchi kernel kills `1373-889=484` ambient first-order maps. The nonzero scalar `C_6 = sum <F_{mu nu} x F_{nu rho}, F_{rho mu}>` has `C_6(F_0)=6` and is invariant under all 384 signed permutations, giving an independent (non-sharp) lower bound `dim Hom_{B4}(S_1,V_6) >= 3*1 = 3 > 0`. The seed inference from ambient `1373` to actual `V_6` is an **ERRATUM**, and `1373` must be corrected to physical multiplicity `889`. Consequently the seed `sigma=0, kappa<2` upgrade is valid **only at order zero**; the full first-order source has `sigma=1` and weight-loss threshold `kappa<1`. Channel formula `sigma(w,d;kappa,theta)=max(7-w-theta, 7-d+kappa-theta)` verified; unique inclusion-minimal coincident subtraction `{0,4,5}` (connected `{4,5}`) at `kappa=0`; all actual 4D SU(2) Wilson C14 targets remain **`OPEN`**.
  3. **PROVED + CERTIFIED (C15-L6) and COUNTEREXAMPLE (C15-L4 seed strengthening):** exact rational Taylor/alternating-log bounds certify `1027 < q=1/(exp(2/2055)-1) < 1028` and `D(1027)=15 log(1028/1027) > 2/137 > D(1028)=15 log(1029/1028)`. The seed claim that the coexistence tower defeats every admissible weight `K(w)<inf` is **REFUTED** by explicit `w(2^j 3^k)=3^{4k} 8^j`, with `K(w)=1/8` and tower ratio exactly `1`. Operator core (`H(eps)/q^4`, `(J+1)/q^4`, `zeta(b)/q^4`, `17/15`, `C_D^*=11.3249...`) is `PROVED`/`NUMERICAL` in the abstract positive-partition class; all actual 4D SU(2) Wilson C15 targets remain **`OPEN`**.
  4. **PROVED model-class barriers + COUNTEREXAMPLES (C16-L3/L5):** even-parity measure has mean `0`, covariance `I_3`, `Var(X_1)=1` and conditional variance `0` given `(X_2,X_3)`; the smooth isotropic mixture has exact ratios `13/20`, `301/10100`, `30001/100010000` for `(3 eps^2+eps^4)/(1+eps^2)`, verifying failure of covariance/smoothness-only barriers; the Gaussian tensor lemma `q/k <= 1_{q>=1}` holds for `k<=8`. Gaussian `m/M` and bounded-density `a/b` barriers are `PROVED` model-class theorems; smooth/parity/U(1)-hidden-mode families are `COUNTEREXAMPLE` abstract-model only; all actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)` targets remain **`OPEN`**.
  5. **Source fidelity + label audit:** nineteen line-locked Smith TeX anchors from `sec01`-`sec10` match their expected labels/statements; the Lean lock erratum anchor `Main10_1.lean:93` literally contains `0 <= c.betaB` and `7 <= c.kappa_s`. Present C13-C16 claim/report corpus is scope-labelled; no file mentions actual/Wilson without an `OPEN` marker.
- **Scope:** exact finite representation theory, exact rational/band arithmetic, finite/abstract model barriers, source-text line anchors, and conditional implications. No actual 4D SU(2) Wilson theorem, continuum construction, Wightman reconstruction, or mass gap is proved or refuted; Clay remains open.
- **Constants:** `R1(1/10)=21/100`, `R2(1/10)=21/121`, `D'=11/2`, `rho=7/2`, `h=29`, `u=(31,51/2,29)`, `u_0/u_1=62/51`, repaired threshold `11/51`; `dim V6big=780`, ambient `1373`, physical `dim V6=500`, physical `889` (`m=1`), kernel `1373-889=484` in 90 dimensions, `Hom(S_1,1)=3`, `C_6(F_0)=6` lower bound `>=3`, order-zero `d_C=5` multiplicity `53`, `{0,4,5}`; Smith `C_*=1708/25`, `s_*=2/137`, `C_* s_*=3416/3425`, `log(3425/3416)=0.002631195787865213...`; two-state `C_D^*=11.324910344...`; `1027<q<1028`, margin excess/deficit `~1.152e-9 / -1.419e-5`; `K(w)=1/8`; `17/15`; `1/15,1/14,1/12,1/8`; `13/20, 301/10100, 30001/100010000`.
- **Files:** `REPORT.md` (this integrator card, verdict cards, errata, checks), `checks.py` (pure Python 3 stdlib, deterministic; independent referee certificate), `checks.log` (machine-readable PASS/FAIL log), `CLAIM.md` (lane claim record).
- **One-line public summary:** Independent referee audit confirms campaign verdicts and exact constants while isolating and repairing seed errata: the unqualified C13 trajectory-sharp terminal-`h` theorem fails on a certified band witness, the C14 first-order `d_C=6` channel is genuine with physical multiplicity 889 (ambient 1373 corrected via a 90-dimensional quotient kernel; invariant `C_6` yields an independent lower bound 3) and margin `sigma=1, kappa<1`, C15's `1027/1028` boundary is exact and its all-weight-defeat strengthening fails on an explicit `K(w)=1/8` weight, and C16 model barriers/counterexamples are scoped correctly; all actual 4D SU(2) Wilson targets remain open.
- **Opening exploited -> result -> ledger status change:** exploited the C13 trajectory-sharp seed report, C14 weight-6 `B_4` selection/quotient question, C15 positive-tower/all-weight and phase-boundary seeds, C16 Gaussian/bounded-density/smooth counterexample seeds, and the live C13-C16 chief syntheses -> independent pure-stdlib certificate and line-locked source/label audit -> moves ledger audit item **C18-L5** (audit stale/erroneous claims) to a certified referee verdict and confirms status moves on **C13-L4** (`COUNTEREXAMPLE`/repaired criterion), **C14-L2/L3** (finite `PROVED` + erratum/repair, `sigma=1, kappa<1`), **C15-L4/L6** (seed strengthening `COUNTEREXAMPLE`; exact boundary `PROVED+CERTIFIED`), and **C16-L3/L5** (model `PROVED`/`COUNTEREXAMPLE`; Wilson `OPEN`). No actual-Wilson target is promoted.
- **Ledger item moved:** C18-L5 (chief-referee audit lane) with direct confirmations on C13-L4, C14-L2, C14-L3, C15-L4, C15-L6, C16-L3.

---

## 1. Referee verdict cards by campaign

### C13 - UV-OS transfer, constructive continuum, Balaban/Smith locks

| Ledger item | Referee verdict | Label | Scope |
|---|---|---|---|
| C13-L1 Actual-Wilson UV-OS transfer/continuum | No actual-Wilson theorem; conditional chain on named print/reading inputs; actual Wilson `OPEN` | `OPEN` / `PROVED-CONDITIONAL` | Conditional on open `R47`, `{B5,B6}`, §4.5, `E`, `I1`, `I2`; no Wilson construction |
| C13-L2 Step invariance | No `b_j=b` in Smith TeX/Lean; alternating-kernel model admits step-dependent `b_j`; closure conditional on unit-lattice homogeneity of `Delta^(k)` | `OPEN` / `PROVED-CONDITIONAL` | Source text + finite 4D model; actual Balaban step equality open |
| C13-L3 B4/`beta_B`/`E±`/`kappa_*`/band/print locks | Band/extensive locks and page-image text locks proved; Lean inventory erratum `14 beta_B` sites/12 files and `4 (7<=kappa_s)` sites/4 files (`Main10_1.lean:93`); `kappa_*=6` least integer for bounded form; `7` sufficient but not sharp | `PROVED` / `ERRATUM` / `OPEN` | Text/band/algebra level; LF2/RG1 page images and Lean build open |
| C13-L4 `nu>2`, sharp `n0`, trajectory thresholds | `nu=2` exact and `n0=ceil(8E/A_L)` sharp survive; unqualified all-pairs terminal-`h` theorem **refuted** by `(31,51/2,29)`; repaired `D'/(h-rho)<=R1` and classes `T0/T1/T2`; missing hypothesis `u_j>=h` isolated | `PROVED` / `COUNTEREXAMPLE` / `ERRATUM` | Trajectory algebra only; actual Wilson `OPEN` |
| C13-L5 Source/DAG/OCR | 19 TeX line anchors and Lean lock anchor independently checked; external no-transfer; residual human page-image/build `OPEN` | `PROVED` (text) / `OPEN` (residual) | Source-text level; no analytic input closed |
| C13-L6 Model separators/relaxations | One-sided/interval/extensive-only separators; RP refinement and two-sector `15 log 2` model | `PROVED` / `COUNTEREXAMPLE` | Relaxation/model classes; actual Wilson `OPEN` |
| C13-L7 `E+/E-` stability/continuum | Exact optimal dyadic constant `C_opt=68.182209...` and gap bound `93/20000` conditional on `E_SEED`; `E±` alone cannot give seed | `PROVED` algebra / `PROVED-CONDITIONAL` | Conditional; actual measure/Wilson `OPEN` |
| C13-L8 Bridge | Consumer DAGs/arithmetic certificates; mass-gap route/II frontier cut-sets; actual inputs `OPEN` | `PROVED` graph / `PROVED-CONDITIONAL` | Graph/constants; actual Wilson `OPEN` |

### C14 - Weighted (I1)/I2, exact OPE subtraction, Ward/F3, reconstruction

| Ledger item | Referee verdict | Label | Scope |
|---|---|---|---|
| C14-L1 Weighted density floor | Only `L1->Linf` yields pointwise atom floor; finite-`q` averaged norms fail; finite-volume Wilson density `exp(-768 beta n'^4)` gives `kappa=infinity` | `OPEN` Wilson / `PROVED` abstract obstruction | Abstract/finite-volume; Wilson floor `OPEN` |
| C14-L2 `d_C<=5` subtraction, weight-6 selection/1373 | Order-zero selection `0/53`; ambient first-order `(0,1373,0,6841,0,19142,0)` certified; physical quotient `dim V6=500` gives physical first-order `(0,889,0,4413,0,12326,0)` (484 ambient maps killed in 90-dim kernel); `C_6` invariant gives independent lower bound `>=3`; ambient-to-quotient seed inference `ERRATUM`, 1373 corrected to 889 | `PROVED` finite / `ERRATUM` / `OPEN` Wilson | Finite `B_4` representation theory; actual-Wilson OPE/subtraction remains `OPEN` |
| C14-L3 Channel/subtraction, first-order `d_C=6` | First-order channel nonvanishing (physical dim 889); `sigma=1, kappa<1`; `sigma=0, kappa<2` only order-zero; `{0,4,5}` unique minimal; allowed-dim lattice/7 prefixes/4 passing certified | `PROVED` algebra/kinematic / `OPEN` Wilson | Conditional on actual OPE/floor; Wilson `OPEN` |
| C14-L4 Ward/F3, clustering, reconstruction | Ward/F3 from `(I2)` only; scalar reconstruction from `(I2)+H`; frame E1 contact gap 7; source anchors checked; actual inputs `OPEN` | `PROVED-CONDITIONAL` / `OPEN` | Conditional; no Wilson theorem |
| C14-L5 Weighted Lp/norms, minimax floor | Exact norm dictionary, cap-1/no-go, tower-martingale loss; `U_2(1)=(101-14 sqrt 7)/108` | `PROVED` abstract / `NUMERICAL` minimax bracket | Abstract finite models; Wilson `OPEN` |
| C14-L6 Finite-volume density/OPE tests | Finite-volume/abstract tests and free-QFT counterexamples; no Wilson theorem | `PROVED` finite / `COUNTEREXAMPLE` | Model/testbed only |
| C14-L7 Separators | Non-atom weights, cap-1 channel separators | `PROVED` / `COUNTEREXAMPLE` | Abstract; Wilson `OPEN` |
| C14-L8 Bridge | Conditional bridge with exact constants; all Wilson inputs `OPEN` | `PROVED-CONDITIONAL` | Conditional only |

### C15 - Dilation defect, (UPT), (CB0)/(CB1), positive towers

| Ledger item | Referee verdict | Label | Scope |
|---|---|---|---|
| C15-L1 `(R_p)` p<4/log defect | Actual Wilson `OPEN`; pointwise-defect route refuted by positive tower with defect ratio `1/(K+2)->0` and residual ratio `1/16`; exact criterion `H(eps)<inf`; constants `1/(q^4-q^p)` and `zeta(b)/q^4` | `OPEN` Wilson / `COUNTEREXAMPLE` ABS / `PROVED` ABS | Abstract positive-partition/operator class |
| C15-L2 Repaired `(UPT)=>(R_0)=>E` | Literal `(R_0)=>E` false (`Z_r=exp(c)`, `c>2/2055`); repaired `(UPT)=>(R_0)` and `(UPT)=>E` conditional; two-box seed constant `17` | `COUNTEREXAMPLE` ABS / `PROVED-CONDITIONAL` | Conditional on open `(UPT)`; Wilson `OPEN` |
| C15-L3 Defect envelope/weighted rays | Four-way weighted-ray classification; `K(w)` criterion; `H(eps)/q^4`, `(J+1)/q^4`; tower dichotomy | `PROVED` ABS | Operator theory; Wilson instantiation `OPEN` |
| C15-L4 Positive towers/coexistence | Coexistence tower `R=1-log cosh1`; `C_D*=11.324910344...`; seed all-weight defeat **refuted** by `w(2^j3^k)=3^{4k}8^j`, `K(w)=1/8`, ratio `1`; tower collapse exact | `PROVED` / `COUNTEREXAMPLE` ABS | Abstract towers; no Wilson analog |
| C15-L5 `(CB0)/(CB1)/(UCA)` | Finite-box `(CB0)` does not imply `(R_0)`; sharp `psi`-form `(CB1)` threshold `eps_c=1.490298...e-8`; X-form budget insufficient; one-box response exceeds budget `>2319x` | `PROVED` separations / `PROVED-CONDITIONAL` | Abstract; Wilson `OPEN` |
| C15-L6 Phase boundary `1027/1028` | `q=1/(e^{2/2055}-1)` bracketed `1027<q<1028`; `D(1027)>2/137>D(1028)` certified; `C_1027` fails E, `C_1028` holds E | `PROVED` + `CERTIFIED` | Restricted-flat finite groups; not Wilson |
| C15-L7 Separators | Positive-partition platform complete; Gaussian C15 separator not produced (`OPEN`) | `COUNTEREXAMPLE`/`PROVED`; Gaussian `OPEN` | Abstract models |
| C15-L8 Bridge | `(R_p^D)` plus two-sided `|D_inf(l0)|<2/137` gives quantitative E; one-sided bound insufficient (`log Z_r=-1/15` counterexample); no mass-gap routeI edge | `PROVED-CONDITIONAL` / `COUNTEREXAMPLE` ABS | Conditional; Wilson E `OPEN` |

### C16 - UV-wing `(GC*)/(CD-poly-W)`

| Ledger item | Referee verdict | Label | Scope |
|---|---|---|---|
| C16-L1 Actual-Wilson fine/fibre witness `E_n/Var->0` | No Wilson witness; exact operator reduction `lambda_n=(L^4/n^4)(1-||Pbar_n||)`; Gaussian barrier `m/M`; Wilson finite-torus/density gates vacuous in UV | `OPEN` Wilson / `PROVED` model barrier | Actual Wilson `OPEN` |
| C16-L2 `(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` | No Wilson covariance bound; conditional no-go on quoted finite-range input; `(CD-poly-W)=>lambda=O(k 2^{-k/4})`, `gamma<=6` | `OPEN` Wilson / `PROVED-CONDITIONAL` | Conditional on quoted unrefereed input |
| C16-L3 Bounded-density/Poincare barriers | Gaussian `E_n>=(m/M)Var`, bounded-density `E_n>=(a/b)Var` `PROVED`; non-sharp `lambda_1=1-eps` vs `a/b`; parity/smooth counterexamples; density ratio `a=0,b=inf` calibration | `PROVED` model / `COUNTEREXAMPLE` model / `OPEN` Wilson | Model classes only |
| C16-L4 Averaged loops, pullback, SPIN, random-walk | Variance route impossible conditional on quoted Cor. 166; shifted coset/SPIN/random-walk obstructions; finite `Z_2` model `BP(n,1)` with `E'=0<Var`; E4 Wilson `OPEN` | `OPEN` Wilson / `PROVED` abstract / `COUNTEREXAMPLE` | Abstract/finite models |
| C16-L5 Wilson-mixture/parity/hidden modes | Parity `lambda_1=0`; smooth hidden-triple; U(1) Wilson-loop hidden mode `E_n=0, Var=1/2`; mixture `lambda<=64 n_0^4 Delta^{-2}2^{-2k}`; pure Wilson `OPEN` | `PROVED`/`COUNTEREXAMPLE` models / `OPEN` Wilson | Model/testbed only |
| C16-L6 Finite-volume tests | Exact `2`-bit/`4`-bit/`3`-bit PSD; `2x2 Z_2` gauge `a/b=1/81`; inherited 2D `Z_2`/Maxwell tests; Wilson relevance `OPEN` | `PROVED`/`NUMERICAL` testbeds | Finite testbeds |
| C16-L7 Separators/gauge compression | `Z_2` flip separator leaves nonconstant invariant algebra and `E_1=0`; transitive flip compresses to constants; Wilson separator `OPEN` | `PROVED` abstract / `OPEN` Wilson | Abstract model only |
| C16-L8 Bridge | Comparison budget `(m/M)(a/b)->0` necessary; mass-gap routeI endpoint; no C16 arrow into E/existence; Wilson edges `OPEN` | `PROVED-CONDITIONAL` | Conditional bridge |

### C16-L3/L5 accepted Chief errata (referee concurrence)

- Bounded-test repair: displayed witness `f=x_1` is unbounded while `lambda_n` is defined over bounded functions; `f_2=clip(x_1,-2,2)` is bounded, 1-Lipschitz, `Var(f_2)->1`, so the smooth counterexample survives for bounded tests.
- SPIN character labels: ratios are `j=1 (d=3)` and `j=2 (d=5)` tending to `3` and `5`, not `j=1/2,1`.
- Coarse-local Lipschitz wording is false without a vanishing oscillation budget (single plaquette at `beta=0` gives RHS `4`); restrict to subtorus/coset-averaged classes.
- Tilted-parity constant: companion formula `(3-sqrt(1+8 eps^2))/2` is wrong; exact witness plus PSD gives `lambda_1=1-eps` (at `eps=1/2`: `1/2` not `~0.634`).
- Uniform-`lambda` no-go holds only for the finite-range plaquette-product class, not general bounded-density/Gaussian measures.

---

## 2. Primary referee certificates

### 2.1 C13-L4: exact counterexample to the unqualified trajectory-sharp terminal-`h` theorem

Let `A=1`, `E=2`, so `D' = 3A/2 + 2E = 11/2` and `rho = max(0, 2E - A/2) = 7/2`. Let `beta=1/10`, hence `R1=beta(2+beta)=21/100` and `R2=1-(1+beta)^{-2}=21/121`. Let `gamma=1/5`, so `gamma^{-2}=25`, `h_1=gamma^{-2}+2E=29`, and take `h=29` and `u=(u_0,u_1,u_2)=(31,51/2,29)`.

- Admissibility: all `u_j >= 25`; for every `0 <= m < n <= 2`, `A/2(n-m)-2E <= u_m-u_n <= 3A/2(n-m)+2E` (values `5.5 = D'`, `-3.5 = -rho`, and `2` are all within their bands). The history is an admitted band history ending at `h=u_2=29`.
- The stated terminal-`h` thresholds both pass: `D'/h = (11/2)/29 = 11/58 <= 21/100 = R1`, and `rho/h = (7/2)/29 = 7/58 <= 21/121 = R2`.
- Yet for `(m,n)=(0,1)`, `g_1^2/g_0^2 = u_0/u_1 = 31/(51/2) = 62/51 > 121/100 = (1+beta)^2`, and also `62/51 > 1 + D'(1)/h = 69/58`. Thus both the claimed terminal-`h` comparison and the universal `(1+beta)` comparison fail.
- Diagnosis: the proof of the trajectory-sharp theorem uses `u_n >= h` for every prefix `n <= N` (i.e. `g_n^2 = 1/u_n <= 1/h`). The witness has `u_1=51/2 < 29`, so the missing hypothesis is real. Adding the terminal-floor hypothesis `u_j >= h` restores the proof and gives the valid `T1` criterion `D'/h <= R1`. Without it, the valid all-band criterion uses the sharp floor `u_n >= h-rho`, giving `D'/(h-rho) <= R1`; for the witness `h-rho=51/2`, `D'/(h-rho)=11/51 > 21/100`, so the repaired criterion correctly rejects it.
- The printed band criterion `T0: D' gamma^2 <= R1` also correctly rejects it: `(11/2)/25 = 11/50 = 0.22 > 0.21 = R1`.

### 2.2 C14-L2/L3: independent `B_4` enumeration and first-order channel repair

Enumerating all 384 signed permutation matrices of `B_4` and computing exact characters from power traces `p_k(g)=tr(g^k)` with `chi_{Sym^m}` via the Newton recurrence `m h_m = sum_{k=1}^m p_k h_{m-k}` yields:

- `dim V_4=21`, `dim V_5=120`, `dim V_{6,big}=780`;
- `Hom_{B4}(Sym^m R^4 x R^4 x V_4, V_{6,big}) = (0,1373,0,6841,0,19142,0)` for `m=0..6`;
- `Hom_{B4}(Sym^m R^4 x R^4 x V_4, 1) = (0,3,0,12,0,31,0)` for `m=0..6`;
- `Hom_{B4}(R^4 x V_4, V_5)=53`, and order-zero `d_C=6` multiplicity `0`.

The ambient number `1373` does not imply a nonzero Hom into the quotient `V_6`: exactness gives `1373 = dim Hom(S_1,V_6) + dim Hom(S_1,K)` for the kernel `K` of `V_{6,big}->V_6`. The nonzero scalar `C_6(F)=sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}>` gives a first independent proof of nonvanishing: at `F_{01}=(1,0,0)`, `F_{12}=(0,1,0)`, `F_{02}=(0,0,-1)`, one gets `C_6(F_0)=6`, and direct transformation over all 384 signed permutations preserves `C_6=6`. Hence `C_6` is a nonzero `B_4`-invariant vector in `V_6`; composing with the three independent invariant functionals `Hom(S_1,1)=3` gives `dim Hom_{B4}(S_1,V_6) >= 3*1 = 3 > 0`.

The landed physical-quotient computation gives the sharp dimension. The reduced evaluation space is `Lambda^3(L2) (+) [L2 (x) Sym^2 R4 (x) L2] (+) Sym^2(L3)` of dimension `20+360+210=590`; its 90-dimensional `B_4`-invariant kernel is isomorphic to `L2 (x) R15` (the differentiated-Bianchi relation module), so `dim V6=590-90=500` and `V6 = Lambda^3 L2 (+) L2 (x) J4 (+) Sym^2 L3` with `dim J4=45` and `chi_{J4}=chi_{R4} chi_{Sym^3 R4}-chi_{Sym^4 R4}`. Exact 384-element character averaging over this decomposition independently yields `Hom_{B4}(Sym^m R^4 x R^4 x V_4, V_6) = (0,889,0,4413,0,12326,0)` for `m=0..6`; the difference from the ambient table is the kernel contribution (`1373-889=484` at `m=1`, `6841-4413=2428`, `19142-12326=6816`). Thus the first-order `d_C=6` physical channel is genuine with multiplicity `889`, not `1373`; the full-source margin is `sigma=1` with threshold `kappa<1`, and the seed `sigma=0, kappa<2` conclusion is restricted to the order-zero residual only.

Channel/subtraction arithmetic checked exactly: `sigma(w,d;kappa,theta)=max(7-w-theta, 7-d+kappa-theta)`; at `(w,kappa,theta)=(7,0,0)`, `sigma(d)=max(0,7-d)`; removing `d<=5` leaves worst `sigma=1`; `kappa=1` makes worst `sigma=2` (strict threshold `kappa<1`); from the sparse physical dimensions `{0,4,5,6,7,8}` there are 7 downward-closed prefixes, exactly 4 pass `sigma_worst<2`, and `{0,4,5}` is the unique inclusion-minimal passing set.

### 2.3 C15: exact phase boundary and seed all-weight erratum

With `x_0=2/2055`, exact `Fraction` Taylor bounds give `x_0 > 1/1028` and `S_3 + (x_0^4/24)/(1-x_0/5) < 1/1027` for `S_3=x_0+x_0^2/2+x_0^3/6`; since `exp(x_0)-1=1/q`, this yields `1027 < q < 1028`. Alternating-series bounds give `15 * (u-u^2/2+u^3/3-u^4/4) > 2/137` at `u=1/1027`, and `15 * (u-u^2/2+u^3/3) < 2/137` at `u=1/1028`; hence `D(1027)>2/137>D(1028)`. (The same bound at `n=1026` holds with two terms.)

Coexistence-tower strengthening: on the tower with bases `S_k=3^k` and sides `S=2^j S_k`, define `w(2^j 3^k)=3^{4k} 8^j`. Writing `w_j=16^j a_j` gives `a_j=3^{4k}8^j`, so `K(w)=(1/16) sum_{m>=0}(8/16)^m=(1/16)*2=1/8<inf`. At `S_K=3^K`, `w(S_K)=3^{4K}` and `x_K=R S_K^{-4}=R 3^{-4K}`, so `w(S_K)x_K=R`; the tower residual is also `R`, so the ratio `A_K/(w(S_K)x_K)=1` for every `K`, not `infinity`. This refutes the seed claim that one coexistence tower defeats every admissible weight `K(w)<inf`.

### 2.4 C16 and source anchors

Exact finite C16 checks: even-parity `E={y in {+-1}^3: y_1 y_2 y_3=1}` has mean `0`, covariance `I_3`, `Var(Y_1)=1`, and `Y_1` determined by `(Y_2,Y_3)` (conditional variance `0`); the smooth mixture ratio `(3 eps^2+eps^4)/(1+eps^2)` equals `13/20`, `301/10100`, `30001/100010000` at `eps=1/2,1/10,1/100` and is `<1`; the Gaussian tensor inequality `q/k <= 1_{q>=1}` holds for all `k<=8`, `0<=q<=k`.

Line-locked anchors checked in Smith's TeX manuscript: `sec01.tex:85-93` (two inputs `(I1)`, `(I2)`), `sec05.tex:46-59,72-77` (`s05:def:dictionary`, `s05:lem:low`), `sec06.tex:2852-2876,4763-4789` (`s06:rem:UVL`, `s06:thm:ope`), `sec07.tex:1888-1910,2098-2109,2430-2469,2690-2737` (`s07:thm:producer`, `s07:prop:FT`, `s07:rem:IB`, `thm:ward`), `sec08.tex:958-966,981-1029` (`s08:F3`, `thm:euclidean`), `sec09.tex:834-840,905-946,4154-4156,4157-4170,4304-4330` (`hyp:terminal`, `thm:rate`, `1708/25`, `2/137`, `s09:lem:doubling`, `s09:prop:seed`), `sec10.tex:104-115,446-471` (`s10:os-axioms`, `s10:reconstruction-thm`). The Lean anchor `Main10_1.lean:93` literally contains `0 <= c.betaB` and `7 <= c.kappa_s`, corroborating the C13 lock inventory erratum `14 beta_B` sites/12 files and `4 (7<=kappa_s)` sites/4 files.

---

## 3. Label/scope audit and residual OPEN frontier

- The C13-C16 `CLAIM.md`/`REPORT.md` corpus was scanned for allowed labels and actual-Wilson mention without an `OPEN` marker. Every present `REPORT.md` carries at least one scope label; no `REPORT.md` mentions actual/4D Wilson without an `OPEN` token. Process note: six `CLAIM.md` files (five C14 lanes and one C16 support lane) record only status words (`COMPLETE`/`CLOSED`/`DONE`) without an explicit label token; all 80 `REPORT.md` files are labelled and no scope promotion results. C14 claims receive the ambient/actual `V_6` erratum and correction (`1373 -> 889`, `sigma=0/kappa<2 -> sigma=1/kappa<1` for the full source) without scope inflation.
- All actual 4D SU(2) Wilson targets remain **`OPEN`**: existence/UV-OS/continuum (`C13-L1`), step invariance (`C13-L2`), Wilson band/invariant inputs (`C13-L3/L4`), OPE/density/`(I1)`/`(I2)`/`E`/Ward/frame-Wightman (`C14-L1..L8`), Wilson defect/`(UPT)`/`(R_0)`/`E` (`C15-L1..L8`), and Wilson `(GC*_1)/(CD-poly-W)/(SVG-W)` (`C16-L1..L8`). No top-tier/a candidate result or Clay claim is made.

## 4. Reproducibility

From the referee package directory, run `python3 checks.py` (Python 3 stdlib only; deterministic; no upstream imports; exact `Fraction`/integer pass/fail predicates with a few clearly marked display-only floating-point values). Latest run: `TOTAL PASS=101 FAIL=0`, exit 0; output is written to `checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
