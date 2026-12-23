# report (C08 B2) - Consumer bridge for constructive RG: exact norm separation, spectral threshold calibration, and certified consumer DAG

**Slot:** report (Campaign C08, Bridge/Consumer 2) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Finite-group/model-class/spectral/graph facts below are labelled as such; **no actual 4D SU(2) Wilson theorem is claimed**, and `E`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, O4c, `(I1)`, `(I2)`, and the mass gap remain `OPEN` for actual Wilson.

---

## 0. B2 result card

1. **New exact counterexample: `(UCA*)` does NOT imply the unweighted character-basis `(CF)_SN` (`COUNTEREXAMPLE`, finite-group single-site model class; §1).** On `G=Z_7`, the two normalized positive densities `f_±=1±(1/20)h` (`h` the Legendre symbol) satisfy the polymer/KP clauses of `(UCA*)` uniformly (`a=1`, `theta*=7/50<=a/4`, `||w_N||_{KP,1}=e/20<7/50`). Yet for **every** fixed reference density `g`, every `a>0` and every KP budget `theta_0+theta_W<=theta*<=a/4`, the absolute character-cumulant norm of `W_N=-log(f_N/g)` on the two alternating parities cannot both satisfy `(CF)_SN`: their difference has character `ell^1` norm `L*6/sqrt(7)` with `L=log(21/19)>1/10`, while two `(CF)_SN` bounds force `<=1/(2e)`, and `3/(5sqrt(7))>1/(2e)` is certified with `e>27/10`. Hence the report `(CF)_SN <=> (UCA*)` equivalence is false for the report/106 character-cumulant norm; keep only `(CF)_SN + (REF)_KP => (UCA*) => E` (or define `(CF)_SN` as the same total activity norm). `(UCA*)` itself remains `OPEN` for actual Wilson.
2. **Exact spectral extremum for `X` vs `psi` (`PROVED` spectral algebra + `NUMERICAL` root; §2).** For a positive trace-class transfer spectrum normalized to `lambda_1=1`, `Y=sum_{i>=2} y_i`, `Q=sum_{i>=2} y_i^2`, `X=log(1+Y)`, `psi=2log(1+Y)-log(1+Q)`, one has `0<=Q<=Y^2` and
   `g(X) := 2X - log(1+(e^X-1)^2) <= psi < 2X` for `Y>0`, with rank-2 attained at the lower endpoint and arbitrary-rank limit `2X` at the upper endpoint. Sharp threshold consequences at `y0=1/4097`: `X<=1/8194 => psi<1/4097` (sharp guarantee), `psi<=1/4097 => X<=x_spec`, where `g(x_spec)=1/4097`, `x_spec=0.0001220479662138270110...` (`1/8194<x_spec<1/8192`, exact rational cert `50311169/1125899856515072>0` at `x=1/8192`). `X=1/8192` does **not** imply `psi<=1/4097` (rank-2 gives `psi=2.4412572202e-4>1/4097=2.4408103490e-4`). Keep `x_spec` distinct from the consumer root `x_B=0.002711571818314...` of `Phi_*(x_B)=2/137`.
3. **Certified consumer DAG (`PROVED` finite graph certificate; §3).** `checks.py` encodes 49 nodes / 32 edges spanning C08 (`(CF)_SN`, `(UCA*)`, `(CB0)`, `(CB1)`, `(UPT)`, `(R0)`), C16/O4, C17/L10-CFN, C18/existence, C19/OPE-Ward, C23/Lean and the actual-Wilson targets. It certifies: acyclic (topological order 49/49); **no PROVED-only path** to any target; **no toy/counterexample/obstruction path** to any target; O4/L10 has **no path to Smith existence targets**; any O4->E path uses the AND-gate `PINNING` and is blocked without `O4c`, uniform `c2<=B_L`, or v4 `(P)`; no path `(UCA*)->(CF)_SN`; no path 2D landing -> `(CB0)/(CB1)/E`; no path spin-network global positivity -> `(CF)_SN`; no path Lean finite certificate -> any target; every actual-Wilson/terminal target has an `OPEN` ancestor.
4. **Consumer-ready theorem statements and constants (§4).** Exact chains, hypotheses, constants, and scope guards for `(CF)_SN/(UCA*)`, `(CB0)/(CB1)`, spin-network positivity, O4/pinning, and campaign links C07/C16/C17/C18/C19/C23. Constants rechecked exactly: `2/137`, `1/8192`, `1/4097`, `1/8194`, `2/8192-1/4097=1/16781312`, `1/8192-1/8194=1/33562624`, `C_*=1708/25`, `q=3416/3425`, `delta_10^max=9.892662648326594e-4`, `x_B=0.002711571818314...`, wrapping `32` (or `17` under `e^{-can_0}<=1/16`), `S_8` amplitudes `1/128,1/648,1/2187`, cube `1/16`, one-step mismatch `19/884736` (`8/27`), bent residual `3 beta^10/524288`.

**One-line B2 verdict:** the C08 consumer bridge is certified acyclic and free of toy-to-Wilson arrows; its one attempted equivalence (`(CF)_SN <=> (UCA*)`) is refuted in a finite-group model class, its `X/psi` consumer constants are exactly recalibrated, and every actual 4D SU(2) Wilson target remains `OPEN`.

---

## 1. Theorem 1 (`COUNTEREXAMPLE`): `(UCA*)` does not imply character-basis `(CF)_SN`

### 1.1 Scope and definitions

Work in the **single-site finite-group product model** `G=Z_7` (0-dimensional analogue of a one-plaquette terminal density). Let `mu_Haar` be uniform on `Z_7`; a positive normalized density `f:G->R_{>0}` satisfies `(1/7)sum_x f(x)=1`. A one-site polymer gas relative to reference `g` has activity `w=f/g-1` and KP norm `||w||_{KP,a}=e^a sup_x |w(x)|`. The **unweighted character-basis connected-cumulant norm** (the abelian one-site specialization of report §1.4 / report §1.3) is `||W||_{CF,a}=e^a sum_{k=0}^{6} |hat W(k)|`, where `hat W(k)=(1/7)sum_x W(x) zeta^{-kx}`. This is a model-class counterexample to the norm implication; it does not assert anything about actual 4D SU(2) Wilson, where both `(UCA*)` and `(CF)_SN` are `OPEN`.

### 1.2 The two alternating densities

Let `h=Legendre symbol mod 7`: `h(0)=0`, `h=+1` on `QR={1,2,4}`, `h=-1` on `{3,5,6}`. Then `sum_x h(x)=0`. Put `eps=1/20` and
`f_+(x)=1+eps h(x)`, `f_-(x)=1-eps h(x)`.
Both are positive (`min=19/20`), normalized (`(1/7)sum f_pm=1`), and `sup|f_pm-1|=eps`. Let `N` index parity by `f_N=f_+` (`N` even) or `f_-` (`N` odd). Take the fixed reference `g_0=1` (Haar) and one-site activities `w_N=f_N-1=±eps h`. Then with `a=1`:
```
||w_N||_{KP,1} = e sup|w_N| = e/20 < 68/500 = 17/125 < 7/50 =: theta* <= 1/4 = a/4
```
(`e<68/25`), uniformly in `N`. Thus the polymer clauses of `(UCA*)` hold (single common translation-invariant family on the two alternating terminal densities; the 4D `n_0`/wrapping quantifiers are not modelled in this finite 0D test and are not what is being tested).

### 1.3 Why character-basis `(CF)_SN` fails for every reference

Assume, for contradiction, that some fixed positive normalized reference `g` and some `a>0`, `theta_0,theta_W>=0` satisfy `(REF)_KP` and `(CF)_SN` for both parities with the composite budget `theta_0+theta_W <= theta* <= a/4` (report form). Set `W_N=-log(f_N/g)` (constant modes irrelevant). On a one-site model the connected character cumulants of `W_N` are exactly its nontrivial Fourier coefficients, so
`e^a sum_{k=1}^6 |hat W_N(k)| <= ||W_N||_{CF,a} <= theta_W <= a/4`.
Subtracting the two parities kills `g`:
`W_+ - W_- = -log(f_+/f_-) = -L h`, where `L=log((1+eps)/(1-eps))=log(21/19)`.
The Legendre Fourier transform has exact flat magnitude: for every `k=1,...,6`, `|sum_x h(x) zeta^{-kx}|^2=7` (exact cyclotomic reduction in `checks.py` A4), hence `|hat h(k)|=1/sqrt(7)` and `sum_{k=1}^6 |hat h(k)|=6/sqrt(7)`. Therefore
```
sum_{k=1}^6 |hat W_+(k)-hat W_-(k)| = L*6/sqrt(7) > (1/10)*6/sqrt(7) = 3/(5 sqrt(7)).
```
Here `L=2 sum_{j>=0} eps^{2j+1}/(2j+1) > 2 eps=1/10` (positive series). On the other hand the triangle inequality gives
```
sum_k |hat W_+ - hat W_-| <= (theta_W+theta_W)e^{-a} <= (a/2)e^{-a} <= 1/(2e).
```
The two bounds contradict because `3/(5sqrt(7)) > 1/(2e)`: both sides positive, square gives `9/175 > 1/(4e^2)`, i.e. `36 e^2 > 175`, and `e>27/10` gives `36*(27/10)^2=6561/25=262.44>175` (exact rational checks A6-A8). The contradiction uses neither the reference nor `theta_0`; it persists for every fixed `g` and every `a>0` satisfying the KP budgets. `∎` (`COUNTEREXAMPLE` in the finite-group single-site model class; not actual Wilson.)

### 1.4 Consumer consequences

- **Downgrade report D7's `(CF)_SN <=> (UCA*)`.** The only safe arrow is `(CF)_SN + (REF)_KP => (UCA*)` (total activity triangle inequality; report Lemma 1.5), then `(UCA*) => E` (`PROVED-CONDITIONAL` on standard KP). `(UCA*)` never implies the strict character-basis cumulant bound.
- **Non-circular consumer statement.** Either define `(CF)_SN` as the same total-activity KP norm that appears in `(UCA*)` (then the arrow is definitional and the open content is proving the bound for actual Wilson), or keep the character-basis absolute cumulant target explicitly as a strictly stronger, `OPEN` analyticity input. Do not present it as equivalent to `(UCA*)`.
- **No public overclaim.** A finite-group Z7 model is not 4D SU(2) Wilson; actual Wilson `(CF)_SN` is untouched and `OPEN`.

---

## 2. Theorem 2 (`PROVED` spectral algebra; `NUMERICAL` root): exact `X` vs `psi` extremum

### 2.1 Extremal range

Let `T` be a positive trace-class transfer operator with simple top eigenvalue normalized to `1`, subleading eigenvalues `0<=lambda_i<1` (`i>=2`), and `y_i=lambda_i^T in [0,1]`. Put `Y=sum_{i>=2} y_i`, `Q=sum_{i>=2} y_i^2`, so `0<=Q<=Y^2`. With `X=log(1+Y)` and `psi=2log(1+Y)-log(1+Q)` (`=2X_T-X_{2T}`; report §3.2 identity):
```
g(X) := 2X - log(1+(e^X-1)^2) <= psi < 2X     (Y>0),
```
and `X=psi=0` if `Y=0`.
*Proof.* `0<=Q<=Y^2` gives `log(1+Q)<=log(1+(e^X-1)^2)` and `log(1+Q)>0`. ∎
*Sharpness.* For fixed `Y`, `psi` is minimized when `Q=Y^2` (rank-2 spectrum: one subleading eigenvalue `y_1=Y`), attaining `g(X)`; it is maximized as `Q->0` with the same `Y` (rank `N` with `y_i=Y/N`, `N->infinity`, `Q=Y^2/N->0`), with supremum `2X` not attained by a finite trace if `Y>0`.

### 2.2 Threshold calibration at `y0=1/4097`

Let `y0=1/4097=0.000244081034903...`; `1/8192=0.0001220703125`.

1. **Guaranteed implication (sharp):** `X <= y0/2 = 1/8194` implies `psi < 2X <= 1/4097`. Sharp because if `X>1/8194`, a large-rank spectrum with `Q->0` has `psi->2X>1/4097`.
2. **Rank-2 counterexample:** the positive 2-state spectrum with `X=1/8192` has `psi=g(1/8192)=2.4412572202e-4 > 1/4097` (`margin 4.4687e-8`). Exact rational certificate using `e^x-1 <= x/(1-x)`:
   `g(1/8192) >= 2/8192 - (1/8192)^2/(1-1/8192)^2`, and
   `2/8192 - (1/8192)^2/(1-1/8192)^2 - 1/4097 = 50311169/1125899856515072 > 0`
   (verified exactly in checks B1-B2).
3. **Converse with exact root:** `psi <= 1/4097` forces `g(X) <= 1/4097`, hence `X <= x_spec`, where `x_spec` is the unique root of `g(x)=1/4097` in `(1/8194,1/8192)` (`g` is strictly increasing there; `g'(x)>0`). Bisection to width `<1e-50` gives
   `x_spec = 0.0001220479662138270110496698867675341730034432077594684059...`.
   For `X=x_spec`, rank-2 attains `psi=1/4097`, so `x_spec` is the exact maximal `X` compatible with some spectrum satisfying `psi<=1/4097`.
4. **Do not confuse roots:** `x_spec≈1.22048e-4` (spectral `X/psi`) is distinct from `x_B≈2.71157e-3` (the `E<=>(B_*)` consumer root solving `Phi_*(x_B)=2/137`; checks C10-C11). `1/4097<1/4096` and `1/8192<1/4097`; `X<=1/8192` implies only `psi<1/4096` (not `psi<=1/4097`).

---

## 3. Certified consumer DAG (49 nodes, 32 edges)

`checks.py` §D builds the campaign consumer graph and certifies (all PASS):

| Check | Result |
|---|---|
| D1 acyclicity (Kahn topological order) | `PROVED`, 49/49 nodes ordered |
| D2 no PROVED-only path to any target (OPEN nodes removed) | no hit |
| D3 no toy/CEX/obstruction node reaches any target | no hit for `TWO_D_LANDING`, `C07_FRONTIER`, `SN_ABSTRACT_NEG`, `SN_6J_NEG`, `UCA_LITERAL_BAD`, `E_NOT_UCA`, `UCA_NOT_CF`, `CB0_X_PSI`, `PRESSURE_CEILING` |
| D4 O4/L10 branch to Smith existence targets `{EXIST_BASE,T48_14,T48_5,EXIST_OPE,EXIST_WARD}` | no path |
| D5-D7b every `O4->E` path uses `PINNING`; blocked without `UNIF_C2`, `V4_P`, or `O4c` | verified |
| D8 no path `UCA* -> CF_SN` | verified (also Theorem 1) |
| D9 no path 2D landing -> `CB0/CB1/E` | verified |
| D10 no path spin-network global positivity -> `CF_SN` | verified |
| D11 no path Lean finite certificate -> any target | verified |
| D12 no path pressure ceiling -> `UCA*/CF_SN` | verified |
| D13 every actual-Wilson/terminal target has an OPEN ancestor | verified (Smith existence conditional nodes `EXIST_BASE,T48_14,T48_5` are source-reading conditional, not OPEN roots) |

Key reachability output: `UPT` reaches `{R0,E,UCA*,E1_SCALAR,MASS_GAP,WIGHTMAN_SCALAR}`; conditional `PINNING` reaches `{E,E1_SCALAR,MASS_GAP,WIGHTMAN_SCALAR}` only with all of `O4a,O4bplus,O4c,UNIF_C2,V4_P`; it never reaches Smith existence targets.

---

## 4. Consumer-ready theorem cards and constants

### T1 (`PROVED-CONDITIONAL` on standard KP/Ursell; actual Wilson `OPEN`)
**Chain:** `(REF)_KP(a,theta_0;V_0) + (CF)_SN(a,theta_W;V_0) => (UCA*) => E`.
Use `theta_0+theta_W <= theta* <= a/4`, one fixed reference independent of `N`, one compatible translation-invariant activity family on both tori, `n_0>=n_0^crit` inside the existential order. Wrapping: uniform bound `32 C_0 n_0^4 e^{-c a n_0}` (valid unconditionally with this `C_0`); the sharper `17 C_0 n_0^4 e^{-c a n_0}` is valid only when `e^{-c a n_0}<=1/16` is added to `n_0^crit` (or absorb factor 2 into `C_0`). Bulk cancels by `16n_0^4-(2n_0)^4=0`; exact defect invariance `D_N(h;ell_0)=D(rho_*^{(N)};n_0)`; choose `n_0^crit` so bound `<=2/137`. Literal `(UCA)` without common family fails: `D=16n_0^4 log(1.01)>2.5472>2/137` (`n_0=2,u=0.01`). `E !==> (UCA*)` abstract pressure tower `Z_{N,n}=(1+N)^{n^4}` (`D=0`, but pressure ceiling `log(1+N)<=f_ref+1/(4e)` eventually fails). All actual-Wilson instances `OPEN`.

### T2 (`COUNTEREXAMPLE`, finite-group model class)
`(UCA*) !==> (CF)_SN` for unweighted character-basis absolute cumulants (Theorem 1, `Z_7`, `f_±=1±(1/20)h`). Consumer rule: never use `(CF)_SN <=> (UCA*)`; keep `(CF)_SN` as a strictly stronger analyticity/cumulant input or coalesce it with total activity.

### T3 (`PROVED` spectral algebra; `NUMERICAL` root)
**Threshold card for `(CB0)/(CB1)`:** `X<=1/8194 => psi<1/4097` (sharp guarantee); `psi<=1/4097 => X<=x_spec=0.0001220479662138270110...`; `X=1/8192` rank-2 realizes `psi=2.4412572202e-4>1/4097`; exact rational margin `50311169/1125899856515072`; `X<=1/8192 => psi<1/4096` only. Separate `x_spec` from `x_B=0.002711571818314...` (`Phi_*(x_B)=2/137`). Constants: `2/137=0.014598540146`, `1/8192=1.220703125e-4`, `1/4097=2.440810349e-4`, `1/8194=1.220405174e-4`, `2/8192-1/4097=1/16781312`, `1/8192-1/8194=1/33562624`.

### T4 (`PROVED` exact RG algebra/series; actual 4D landing `OPEN`)
**Terminal landing card:** exact block pushforward gives `X_{(2T_0)^3}(T_0;A_coarse)=X_{(2ST_0)^3}(ST_0;A_fine)`, `psi_{T_0}(A_coarse)=psi_{ST_0}(A_fine)`, `gamma_fine=gamma_coarse/S`; hence `(CB0)_X` is the fine scaled one-box bound and its extra content is strong-coupling class membership of the **exact non-Wilson** coarse action. `(CB1)` needs reference actions with summed free-energy comparison errors `<1/4097` (or `X`-route budget `<1/8192`) and exact non-Wilson terms. One-step 4D mass: `a_1=beta^4/128-beta^6/768+beta^8/1536+O(beta^10)`, `a_2=beta^8/110592+O(beta^10)`, Wilson match `beta_eff=beta^4/64-beta^6/384+beta^8/768+...`, `a_2^exact/a_2^Wilson=8/27`, mismatch `19 beta^8/884736`; connected bent two-plaquette residual `6r_1^10=3 beta^10/524288+O(beta^12)` (verify arithmetic; enumeration author-reported). 2D exact benchmark `r_n->r_n^4`, `X_{2T_0}(T_0)->0`, thresholds `T_0=2,2,3` at `beta_eff=0.3626,1,2.2` is a **toy/benchmark only** and has no arrow to 4D `(CB0)/(CB1)/E`. Strong-coupling frontier `beta<=0.3626` / conditional `109/300=0.36333` / `beta_*=(3-sqrt5)/18=0.0424407` is separated from crossover `~1-2.2` by factors `6.07`, `51.8`, `2.76`, `23.6`, and no proved KP class covers the non-Wilson terminal action at crossover.

### T5 (`PROVED` finite/class results; global lattice sign `OPEN`)
**Spin-network sign card:** `S_8` two-vertex all-spin amplitude `(min(m_1,m_2)+1)/((m_1+1)^4(m_2+1)^4)>0` (`1/128,1/648,1/2187`); embedded orientable degree-2 fundamental surfaces satisfy `Amp=2^{V-E}>0` (cube `1/16`, flat block `1/8`, 16 bumped surfaces `1/128`, wrapped plane `1/16`); `6j` symbols are sign-indefinite (`{1/2 1/2 1;1/2 3/2 1}=-1/3`; `180/363` negative nonzero for twice-spins `1..4`); the 4-fundamental link tensor is positive in the spin-channel basis `P_0⊗P_0+(1/3)P_1⊗P_1` but has `(+1/3,+1/3,-1/6,-1/6)` in the `delta/epsilon` pairing basis; abstract non-embeddable 4-plaquette support has `Amp=-1/8`, so abstract positivity is false; no lattice-embeddable negative support found through checked weights, but global `I(A)>=0` on all lattice-embeddable connected supports is `OPEN`. **Ordering guard:** sign positivity (even if proved) does not imply absolute-value `(CF)_SN` (D10).

### T6 (`PROVED-CONDITIONAL` / `OPEN`; O4 branch)
**Existence-side O4 card:** `O4a` and `O4bplus` are `PROVED-CONDITIONAL` on printed Balaban inputs (plus complex-B reading); `O4c/LOC2` is print-only `OPEN` and conditional on unprinted `(RW2)+(LOC5)` or `(W,H,A,TL)+(B5')`; literal `L10` additionally needs tail `(NF1)-(NF4)` and coefficient `(E4)` (`B_eff<=B_L`, `OPEN`). O4/L10 has **no path** to Smith existence targets (`EXIST_BASE`, `T48_14`, `T48_5`, `EXIST_OPE`, `EXIST_WARD`); O4 can reach `E` only through the conditional AND-gate requiring `O4c`, uniform `c2<=B_L`, and v4 `(P)` (`PINNING`; pinning bound `310547/33032192<2/137` is arithmetic only). Constants: 23 Wick pairings `1+3+1+3+15`, exact `463=1*4+3*9+1*9+3*16+15*25` product-rule monomials (437 displayed in report is an erratum), `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121`, `c_G^2 gamma_2=c_*`, `M=4a+8=32` at `a=6`, `K_2=576eK_1/r_0^2`, `B_L(13)=0.149213106`. `c2` equality/history independence is `OPEN` (Gaussian counterexample shifts `c2` with residual fixed). No mass-gap claim.

### T7 (campaign bridges: C07, C16, C17, C18, C19, C23)
- **C07:** strong-coupling polymer/purity frontier (including formal `beta_W>=0.554/0.600`) is for **Wilson/bare** actions; it does not supply the terminal non-Wilson class at `beta_eff~1-2.2`; no arrow to C08 targets (`D3` guard `C07_FRONTIER`).
- **C16 (O4):** feeds only the conditional `PINNING` gate and literal-L10 bookkeeping; not Smith existence.
- **C17 (L10/CFN/(SI+)):** shares O4/tail/coefficient inputs; CFN normal form is `OPEN`; no direct arrow to `E` without independent one-box/pinning inputs.
- **C18 (UV-OS/Smith existence):** `EXIST_BASE` uses printed Balaban inputs only; `EXIST_OPE` needs `EXIST_BASE+I1`; `EXIST_WARD` needs `EXIST_BASE+I2`; `MASS_GAP` needs `EXIST_BASE+E` (and the Wilson gap chain); `E`, `(I1)`, `(I2)` all `OPEN`.
- **C19 (OPE/Ward/reconstruction):** `E1_SCALAR` needs `E+I2`; scalar `WIGHTMAN_SCALAR` needs `E1_SCALAR` plus `I1` (on `H_0`); subtraction/F3/Ward are separate `OPEN` inputs.
- **C23 (Lean):** finite rational/arithmetic cores (this report's checks, spectral certificate, Z7 certificate, DAG certificate, constants) are Lean-formalizable `PROVED` finite facts; `LEAN_FINITE` has no path to any actual-Wilson target (`D11`). No `sorry`/placeholder is used as a hypothesis.

### T8 (`PROVED` finite graph certificate)
The DAG of §3 is acyclic, has no PROVED-only path to any target, no toy/CEX/obstruction path to any target, and every actual-Wilson/terminal target has an `OPEN` ancestor; the only allowed `O4->E` route is fully conditioned on `O4c`, `UNIF_C2`, `V4_P` (and `O4a/O4bplus`). This is a bookkeeping theorem, not a 4D Wilson theorem.

---

## 5. Exact constants ledger (checked in `checks.log`)

| Constant / identity | Value / status | Source |
|---|---|---|
| gap seed threshold | `2/137=0.014598540146`; `1/4097<2/137<1/48`, `1/69<2/137` | report synthesis/checks C1-C3 |
| one-box trace vs psi | `1/8192<1/4097<1/4096`; `2/8192-1/4097=1/16781312` | checks C2-C4 |
| sharp `X->psi` guarantee | `X<=1/8194 => psi<1/4097`; `1/8192-1/8194=1/33562624` | Theorem 2; B3-B12 |
| spectral root | `x_spec=0.0001220479662138270110...`, `g(x_spec)=1/4097` | B4-B7 |
| rank-2 certificate | `50311169/1125899856515072>0` (`4.46853e-8`) | checks B1-B2 |
| consumer root | `x_B=0.002711571818314234894...`, `Phi_*(x_B)=2/137`; `delta10max=9.892662648326594e-4` | checks C9-C11 |
| `C_*`, `q` | `1708/25=68.32`, `q=3416/3425=0.9973722628` | checks C8 |
| wrapping | `32 C_0 n_0^4 e^{-c a n_0}`; `17 C_0` only if `e^{-c a n_0}<=1/16` | checks C5 |
| max KP budget | `max_{a>0}(a/4)e^{-a}=1/(4e)<5/54<1/10` | checks C7, A11 |
| strong-coupling ratios | `2.2/0.3626=6.067`, `2.2/0.36333=6.055`, `2.2/beta_*=51.8`, `1/0.3626=2.76` | checks C14 |
| spin-network values | `S_8: 1/128,1/648,1/2187`; cube `1/16` vs product `N_e=1` | checks C12-C13 |
| one-step 4D | `a_1=beta^4/128-beta^6/768+beta^8/1536+...`, `a_2=beta^8/110592+...`, ratio `8/27`, mismatch `19/884736` | report/105/106/108/110; rechecked in corpus |
| bent two-plaquette | `E_f-P_bent=6r_1^10+...=3 beta^10/524288+O(beta^12)` | report; arithmetic verified report/109 |
| O4 counts | `23` pairings, `463` monomials, `M=32` (`a=6`), `310547/33032192<2/137` | report/109/110 |

---

## 6. Errata / adjudications for integrator and consumers

1. **report `(CF)_SN <=> (UCA*)` is false** for the unweighted character-basis cumulant norm (Theorem 1, `Z_7` finite-group model class). Replace by one-way `(CF)_SN+(REF)_KP => (UCA*)`, or define `(CF)_SN` as the total activity norm. Do not propagate equivalence.
2. **report/110 "`(UCA*)` does not imply `(CF)_SN`: OPEN/heuristic"** is now `COUNTEREXAMPLE` in the finite-group single-site model class (unweighted character norm; weights bounded below in weighted variants). Actual Wilson remains `OPEN`.
3. **`X`/`psi` calibration:** keep `X<=1/8194 => psi<1/4097` as the sharp guarantee, not `X<=1/8192 => psi<=1/4097`; keep `x_spec=1.22048e-4` separate from consumer `x_B=2.71157e-3`. Exact rational certificate `50311169/1125899856515072`.
4. **Wrapping constant:** `17` requires `e^{-c a n_0}<=1/16`; otherwise `32` (already in report/109). Consumers must state `C_0,c` or their `(a,theta_*)` dependence to make `n_0^crit` effective.
5. **O4 scope (report correction):** O4/L10 has no path to Smith existence targets, but conditionally feeds `E` via `PINNING` requiring `O4c`, uniform `c2<=B_L`, v4 `(P)`; do not write unqualified "O4 does not feed E" or "O4 closes E".
6. **Positive spin-network results do not imply `(CF)_SN`:** global sign positivity is not the absolute character-cumulant bound; no consumer arrow (D10).

---

## 7. Reproduction, scope, and credits

From `the working archive`:
```sh
python3 checks.py > checks.log    # SUMMARY: PASS=53 FAIL=0; exit 0; pure stdlib; deterministic
```
`checks.py` sections: A (Z7 Legendre/Fourier/cyclotomic exact counterexample), B (spectral extremum, rational cert, 80-digit root/bisection), C (constants, finite spin-network values, consumer roots), D (49-node/32-edge DAG certificate). No shared files or `the public repository` edits; public submission via `submit_public.py --wave report --slot report`.

**Internal sources (read-only, credited):** report/104/105/106/107/108/109/110/111 Opening 12 reports; report synthesis/report opening ledger; report hostile audit; report `TERMINAL_LANDING`; report/060/062/064/184/186/187/188/189/249/320; report; report. **External context (from report verified survey; no external estimate closes any C08 target; credits preserved):** Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no uniqueness/gap); Alpöge-Sussman (cite only, no licence); KITP statements 3-4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs) and `scottnarmstrong/balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law); Cohen/humanise/Armstrong statement-fidelity comparators; conditional/unrefereed items (Smith Zenodo 24094979 CC-BY-4.0, One Cube Hexagon `2610.00341v7` CC-BY-4.0, da Silva Jr Zenodo 25508176 MIT, rStation and arhancanli cite-only where unlicensed) are context/calibration only. No unlicensed material copied. **Limits:** this slot proves the finite-group norm separation, the trace-class spectral extremum, and the finite DAG certificate only; every actual 4D SU(2) Wilson target remains `OPEN`, Clay remains `OPEN`. No a Clay-level result/a breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
