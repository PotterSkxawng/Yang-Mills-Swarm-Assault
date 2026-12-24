# Consumer Contract Card for E, Mass Gap, and (H2): Exact Constants, Scope Enforcement, and Overclaim Register

**Integrator card**

- **Ledger item moved:** C18-L1 (harvest hot openings into actual-Wilson decisions), cross-linked to C18-L2, C18-L3, C18-L4, C18-L5 and C18-L6. Ledger status change: the harvested openings now carry scope-enforced, machine-readable consumer theorem statements/constants plus a line-locked overclaim register; no actual-Wilson leaf is closed (all remain `OPEN`).
- **Opening exploited:** the hot opening set: sharp product-Gaussian coherence `C=1`, exact restricted-flat phase boundary 1027/1028, nonabelian/layered separators, K=210/K=238 toron Ritz clusters, moving-CFN scalar reduction, O4c/L10 scalar chain, certified-engine constants and two-`Phi` adjudication, vector-boson self-energy boundary layer, and the canonical E/FVC/(H2) definitions.
- **Exact claims and labels:**
  1. `PROVED` (from quoted finite-volume inputs): Smith `E` is equivalent to the single-cubic-torus bound `(B_*)` at threshold `x_*^E = 0.002711571818314...` (`s_* = e^{x_*^E}-1 = 0.002715251454291...`), and to `(B_*(x))` for every `x` in `[9.89266264832659e-4, x_*^E]`, covering the standard seed `1/8192`; constants `2/137`, `C_*=1708/25`, `q_max=3416/3425`, rational alternative `x_0=13/5000`.
  2. `PROVED` (statement fidelity): `Phi_*` and `Phi_MAC` are distinct certified functions (`2.794252352322e-5` vs `2.301490971685e-4` at `1/8192`, roots `0.002711571818314...` vs `9.544279026589...e-4`, ratio > 8); never identify them.
  3. `PROVED-CONDITIONAL`: `E` implies the dyadic gap result `m_{ell0}=ell0^{-1}log(1/q)` with `q <= 3416/3425`, hence `ker H = C Omega` and `spec H subset {0} union [m_{ell0}, infinity)`, conditional on the Smith existence package; the converse mass gap implies `E` or `(B_*)` is NOT proved.
  4. `PROVED-CONDITIONAL`: `(H2)_diag + (H1)` gives `BP(n_k,varpi)` with `varpi=min(varpi_0,1/C_A)/Gamma`; Theorem A'/B2 gives continuum gap `m_*^imp = varpi/(16 e^2 ell) = min(1/2,1/C_A)/(16 e^2 Gamma ell)`, conditional on the separate Def.-44 diagonal limit (existence, nontriviality) and uniform Z/AC regularity.
  5. `COUNTEREXAMPLE` in constrained pure-link models only: the two cross-route separations (layered `E+FVC+(H1)+RP+BP_loc(15/16) not=> (H2)_diag`; repaired non-flat `(H1)+(H2)_diag+BP_loc not=> E` with `d(G)<=3 L0^4`), the exact 1027/1028 cyclic restricted-flat boundary, `BP_loc` rate `1-m^4 = 15/16`, `K=210` `Omega_allow(1)>6.5225`, `K=238` `Omega_allow(1)>6.528`, and product-Gaussian `C=1` coherence.
  6. `PROVED-CONDITIONAL` only: moving-CFN and O4c/L10 scalar reductions; all actual-Wilson dynamical constants (`B_eff<=B_L` or `=B_L`, `(SI+)`, `(O4c)`, `(I1)`, `(I2)`, `(CTL)_s/P`, `(CF)_SN/(UCA*)`) remain `OPEN`.
  7. **Overclaims flagged and corrected:** 18 entries in `overclaim_register.json` across coherence, phase boundary, separators, K=210/238, moving CFN, O4c/L10, two `Phi` functions, mass-gap equivalence, and engine/table errata.
- **Scope:** actual 4D SU(2) Wilson `E`, `(B_*)`, mass gap, `(H2)_diag`, `BP_loc`, all-order Wilson coherence, uniform fibre margin `alpha_D`, weighted `(W)`/M2, `B_eff=B_L`, `(O4c)`, `(SI+)`, `(I1)`, `(I2)`, `(CTL)_s/P`, `(CF)_SN/(UCA*)`, Def.-44 limit, regularity and Clay are all `OPEN`. No toy/finite/conditional/adjacent-dimension result is presented as an actual-Wilson proof.
- **Constants (certified):** `c=1/8192`; `delta=1.220777633837710765e-4`; `a_*=9.010852311502157306...`; `M_inf=2.441108251027834869e-4` in `(1/4097,1/4096)`; `r_min=0.9997558742755549`; `sqrt(3)pi=5.441398092702653...`; `Omega_nz=3.374903941762`; `x_*^E=0.002711571818314...`; `s_*=0.002715251454291...`; `delta10_max=9.89266264832659e-4`; `Phi_*(1/8192)=2.794252352322e-5`; `Phi_MAC(1/8192)=2.301490971685e-4`; `x_crit_MAC=9.544279026589e-4`; `eta_*=4.867364226e-4`; FVC `t_i` as listed below; `x_*^trace=0.000486854994...`; `1/(16e^2)=0.008457...`; `c_G=11/(3pi^2)=0.3715110067`; `c_*=17/(3pi^4)=0.0581738994`; `gamma2=51/121`; `q_phase in (1027,1028)`; `varpi_BPloc=15/16`; `K=210 Omega>6.5225`, `K=238 Omega>6.528`; `q_new=426149/428125=0.9953845255...`.
- **Files:** `REPORT.md` (this card); `consumer_card.json` (machine-readable consumer contract: constants, 11 statements, 17 open leaves, 6 notation collisions); `overclaim_register.json` (18 corrected overclaims); `checks.py` and `checks.log` (pure Python stdlib exact rational/interval checker, 89 PASS / 0 FAIL, includes corruption tests and JSON schema/scope validation).
- **One-line public summary:** Scope-enforced consumer contract for `E`, the mass gap and `(H2)` with certified exact constants, a clean separation of proved/conditional/model-scoped statements, and a line-locked register correcting 18 overclaims in the hot opening set, while every actual 4D SU(2) Wilson target remains `OPEN`.

---

## 1. Consumer contract for Smith `E` (mass-gap route)

### 1.1 The target and its exact single-torus equivalence

Fix `G=SU(2)`, odd block factor `L>=13`, odd localization modulus `M_B`, terminal `h>=h_F`, spacing `a_N=L^{-N}`, and exact-shooting bare inverse coupling `beta_N(h)`. For periodic 4-torus raw Wilson partition functions `Z_N(S)`, define

`D_N(h;S) := 16 log Z_N(S) - log Z_N(2S)`.

The consumer target `E` is:

`exists ell_0 in 2 M_B N, exists K:` `D_N(h;ell_0) <= 2/137` for all `N >= K`.

With `C_* = 1708/25 = 68.32` and `q_max = C_* * 2/137 = 3416/3425 < 1`, `E` contracts the dyadic defect to `delta_j(N) <= C_*^{-1} q_N^{2^j}`. Let `S_N = s L^N`, `theta_N^cub(s) = Tr(T_{(2 S_N)^3}^{S_N}) - 1` for the normalized positive Wilson transfer operator at `beta_N(h)`, and let `x_*^E = 0.002711571818314234894...` be the unique positive root of

`Phi_*(x) = 2 sum_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} - 1)^2) = 2/137`.

Then `E` is equivalent to `(B_*)`: `exists s in 2 M_B N, exists K` such that `theta_N^cub(s) <= s_* := e^{x_*^E}-1 = 0.002715251454291249...` for all `N>=K`. More generally, for every `x` in `[delta10_max, x_*^E]` with `delta10_max = (25/1708)(3416/3425)^1024 = 9.89266264832659e-4`, `E` is equivalent to `theta_N^cub(s) <= e^x - 1` eventually. The standard cubic seed `x=1/8192` lies inside the window because `delta11_max < 1/8192 < delta10_max`; `x_*^E` allows `22.21` times larger excited trace than `1/8192` at the same time. The rational alternative `x_0 = 13/5000` is certified by the exact rational bound `Phi_*(13/5000) <= 4510755686051960411795948830/315434892055266535668205698961 < 2/137`.

**Label and scope:** the equivalence `E <=> (B_*)` is `PROVED` from quoted Smith/v4 finite-volume inputs; it is an equivalent reformulation, not a strictly easier target. The truth of `E`/`(B_*)` for actual 4D weak-coupling SU(2) Wilson is `OPEN`; no analytic estimate is supplied.

### 1.2 FVC package and sharp thresholds

On the four transverse tori with weights `w=(8,4,2,1)`, put `b_i = 2 log(1+theta_i(ell_0)) - log(1+theta_i(2ell_0)) >= 0`. Then `D_N = sum_i w_i b_i`, and `E` is equivalent to the exact two-time purity inequality `sum_i w_i b_i <= 2/137`. The sufficient single-time FVC package uses the thresholds `t_i = f^{-1}(2/(137 w_i))` for `f(t)=2log(1+t)-log(1+t^2)`:

- `t_0 = 0.000913242517...` (`w_0=8`)
- `t_1 = 0.001828157642...` (`w_1=4`)
- `t_2 = 0.003663036489...` (`w_2=2`)
- `t_3 = 0.007353207196...` (`w_3=1`)

and the uniform flux/thermal threshold `eta_* = e^{1/2055}-1 = 4.867364226...e-4`. `E` implies FVC on a dyadic box `2^j ell_0` with `j>=12`; no proper subset of gap, thermal and flux/twist data suffices.

### 1.3 Mass-gap consumer consequence (and non-converse)

`E` at admissible `ell_0` and `K` implies, on the dyadic family `ell_N = 2^{j_N} ell_0` with `N 2^{-j_N} -> 0`, a uniform transfer gap `>= m_{ell0} := ell_0^{-1} log(1/q)` where `q = C_* sup_{N>=K} D_N(h;ell_0) <= 3416/3425`, plus the thermal condition of Prop. 10.71(a). Via Prop. 10.76 and Theorem 10.18, this yields `ker H = C Omega` and `spec H subset {0} union [m_{ell0}, infinity)`. This is `PROVED-CONDITIONAL` on the Smith existence half (Balaban (B1)-(B3); `(I1)`/`(I2)` for the full clauses). The converse (spectral gap implies `E` or `(B_*)`) is NOT proved; `(B_*)` is a sufficient finite-volume condition, not an equivalent form of the continuum mass gap. Do not state "Clay mass gap iff `(B_*)`". The Clay mass gap is `OPEN`.

### 1.4 Open leaves on the `E`/mass-gap side

`E`, `(B_*)`, `(P)`, `(CTL)_s`, `B_eff<=B_L` or `=B_L`, `(O4c)`, `(SI+)`, `(I1)`, `(I2)`, `(CF)_SN/(UCA*)`, the Smith existence package and the mass gap are all `OPEN` for actual 4D SU(2) Wilson and are listed individually in `consumer_card.json`.

---

## 2. Consumer contract for `(H2)` (block-averaging route)

### 2.1 Definitions and the proved consumer theorem

On fine torus `Lambda_{L_k}` with coarse torus `Lambda_{L_{0,k}}`, `L_k=2^k L_{0,k}`, straight-path dyadic tower `(mu^{(j)}, c_j)_{j=0}^k`, `n_j=2^j n_0`, the diagonal split inequality `S(n_j,n_{j-1}; C_{A,j}, C_{B,j})` is

`mu^{(j)}(Var(f | c_j)) / C_{A,j} + E^{c_j}_{n_{j-1}}(F_f) / C_{B,j} <= E^{(j)}_{n_j}(f)` for all real `f in A^{(j)}`.

`(H2)_diag` demands constants `C_A < infinity, Gamma >= 1` with `C_{A,j} <= C_A` and `prod_{i=j}^k C_{B,i} <= Gamma` for all `k, L_{0,k}, j`. `(H1)` is the coarse bound `BP(n_0, varpi_0)` (Cor. 166 supplies `varpi_0=1/2` on diagonal tori). Cor. 102 gives `BP(n_k, varpi)` with `varpi = min(varpi_0, 1/C_A)/Gamma`. Repaired Theorem A'/B2 then gives the continuum spectral gap

`m_*^imp = varpi / (16 e^2 ell) = min(1/2, 1/C_A) / (16 e^2 Gamma ell)`

for canonical smeared/AC-regular observables, conditional on the Def.-44 diagonal limit (existence and nontriviality `H != C Omega`) and uniform `Z`/AC regularity. Here `1/(16e^2) = 0.008457...`, certified by `118 < 16 e^2 < 119`. `(H2)_diag`, `BP_loc`, the Def.-44 limit, observable regularity and Cor. 166 tuning match all remain `OPEN` for actual Wilson.

### 2.2 Exact scope of the separations

Both cross-route separations are `COUNTEREXAMPLE` in constrained pure-link classes only:

1. Layered model with no temporal plaquettes (groups with a nontrivial Z2 quotient: `S3`, `D8`, `S4`, `Z2^d`): `E+FVC+(H1)+rank-one/RP transfer+BP_loc(n', 15/16)` does NOT imply `(H2)_diag`; every composite split forces `C_A >= (9/16) m^2 L0/n0`, equal to `9 L0/(64 n0)` at `m=1/2`, which diverges along `L0=2^j`.
2. Repaired non-flat single-defect-link separator: for finite nonabelian `G` with `d(G) <= 3 L0^4` and `H subset G` of size `m > |Z(G)| e^{2/2055}`, `D = 15 log(m/|Z(G)|) > 2/137` while `(H1)`, exact `(H2)(1,1,1)` and `BP_loc` hold, so `(H1)+(H2)_diag+BP_loc` does NOT imply `E`. The repair handles the rank>2 generating-pair gap and the cycle-rank ceiling `3 L0^4`. The earlier claim of independent flat layers is invalid: block pushforward preserves flat layers and forces one common layer `S` at every level.

Neither separation proves or refutes any actual-Wilson cross-route implication; actual-Wilson `E not=> (H2)_diag` and `(H2)_diag (+BP_loc) not=> E` remain `OPEN`. Any actual-Wilson bridge must use Wilson-specific finite-temperature/local dynamics.

### 2.3 Model-scoped constants (never actual Wilson)

- **Restricted-flat cyclic phase boundary:** `q = 1/(e^{2/2055}-1)` satisfies `1027 < q < 1028` (exact Taylor certificate); `D(n+1)=15 log(1+1/n)` gives `D(1027) > 2/137 > D(1028)` with excess `1.152297e-9` and deficit `1.419286e-5`. `C_1027` with `M=1028` fails `E` and `C_1028` with `M=1029` holds `E` in this restricted-flat pure-link model. This is not an actual-Wilson threshold.
- **Layered `BP_loc`:** in the layered finite-group pure-link model with sign character, `BP_loc(n', varpi)` holds with `varpi = 1-m^4` (`15/16` at `m=1/2`); actual-Wilson `BP_loc` is `OPEN`; for general real class functions `g` not of the form `chi in {+1,-1}` the analogous constant remains `OPEN` even in that model.
- **Reduced toron Ritz:** in the reduced constant-mode/SO(3)-invariant toron model, `K=210` certifies `Omega_allow(1) > 6.5225`, `B(1)/delta > 680.3155`, and local-chart `(B°)` failure for every `beta >= 883/10000 = 0.0883`; `K=238` certifies `Omega_allow(1) > 6.528` and `B_238/delta >= 684.827802`. The earlier printed K=238 float reference `677.3`/`6.518` was missing an odd O28 ground-state contribution; the corrected reference is `684.83`/`6.52917`. Actual-Wilson `(B°)`/`(B_tun)`/`E` is untouched and `OPEN`.

---

## 3. Hot-opening harvest: opening -> result -> status

| Opening exploited | Consumer-ready result | Label | True scope | Ledger status change |
|---|---|---|---|---|
| Product-Gaussian coherence `C=1` | `R_coh(He_alpha) <= n'^3`, sharp `C_*=1`; aligned table `1/11, 4/21, 9/34`; dense RP `720/47`; transport `kappa <= alpha_D/n' = alpha_D/(2 n_{j-1})` | `PROVED` (testbed); transport `PROVED-CONDITIONAL` | 4D straight-path product-Gaussian all-chaos only; actual Wilson coherence/seams/common-mode `OPEN`; weighted `(W)`/M2 not implied | Added to consumer card as model theorem with explicit conditional transport and corrected overclaims OC-01/02/18 |
| Exact phase boundary 1027/1028 | `1027 < q < 1028`; `D(1027)>2/137>D(1028)`; cyclic `C_1027` fails, `C_1028` holds `E` | `PROVED`/certified | Restricted-flat cyclic pure-link model only; actual Wilson `E` `OPEN` | Added as model-scoped exact boundary; overclaim OC-03 corrected |
| Nonabelian/layered separators | Layered `BP_loc(15/16)` and `C_A >= 9L0/(64n0)`; repaired non-flat `D=15 log(m/z)>2/137` under `d(G)<=3L0^4`; single common flat layer forced | `PROVED` + `COUNTEREXAMPLE` | Constrained pure-link classes only; actual-Wilson cross-route arrows `OPEN` | Repairs and scope limits entered in card; overclaims OC-04/05/06/16 corrected |
| K=210/K=238 toron Ritz | `Omega_allow(1)>6.5225` (K=210), `>6.528` (K=238); `beta>=883/10000` local-chart failure; corrected K=238 float reference `684.83`/`6.52917` | `PROVED` certified computation | Reduced constant-mode toron model only; actual Wilson `(B°)`/`(B_tun)`/`E` `OPEN` | Constants certified in card; overclaims OC-07/08 corrected |
| Moving-CFN scalar reduction | Normalization `a_k(0)=0` dropped; exact scalar classification `M2`; sharp Abel `2M/h`; saturated transient minimax 1, sum `4(1-2^{-N})<4` | `PROVED` algebra; chain `PROVED-CONDITIONAL` | Actual Wilson `(SI+)`, coboundary, `B_eff<=B_L`/`=B_L` `OPEN` | Card states conditional chain and exact constants; overclaim OC-09 corrected |
| O4c/L10 scalar chain | Row-sum `|z_2| <= 15 A0^5 D` (D=d_G N_b, log exponent 20); scheme covariance `B'=B, C'=C+B c0-A c1`; `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma2=51/121` | `PROVED` algebra under named readings; chain `PROVED-CONDITIONAL` | `(O4c)`, `(SI+)`, `c2^inf=B_L`, `B_eff=B_L` `OPEN` for actual Wilson | Card states exact conditional form; overclaim OC-10 corrected |
| Certified engines / two `Phi` adjudication | `Phi_*` and `Phi_MAC` are distinct (`2.79425e-5` vs `2.30149e-4`; roots `0.00271157` vs `9.544279e-4`); FVC `t_i`; `q_new=426149/428125`; exact beta16/Borel/area16 identities | `PROVED` audit / certified constants | Statement fidelity and finite algebra | Card gives separated constants and notation collisions; overclaims OC-11/14/15 corrected |
| Vector-boson self-energy boundary layer | `x_*^trace=0.000486854994...` root of `f(x)=2/2055`; relative width `<2.44e-4`; `alpha=0.9999` derivative certificate | `PROVED` | Trace-branch boundary layer | Entered as certified constant and separated from `x_*^E` and `x_M` |
| Mass-gap equivalence claim | Only `E <=> (B_*)` and `E <=> FVC` are proved; `E =>` dyadic gap is conditional on Smith existence; converse not proved | `PROVED` equivalence; consequence `PROVED-CONDITIONAL`; mass gap `OPEN` | Actual 4D SU(2) Wilson mass gap `OPEN` | Corrected mass-gap equivalence framing; overclaims OC-12/13 corrected |

Exact seed identifiers and line-level attributions are carried in `consumer_card.json` `source` fields and `overclaim_register.json` `source` fields; all sources are read-only seed reports and canonical research definitions.

---

## 4. Overclaim register (summary)

The full 18-entry register is `overclaim_register.json` (fields: `id`, `topic`, `overclaim`, `correction`, `why_wrong`, `source`, `scope`). Key corrections:

1. **OC-01/02/16/18 (coherence):** `C=1` is product-Gaussian testbed only; actual Wilson coherence `OPEN`; weighted target not implied (`K_W=1/4` refuted, `K_W>=1`); `BP_loc(15/16)` is layered pure-link only; the old seam-orthogonality step is false, cite the pair-certificate/SIG-PACK proof.
2. **OC-03/17 (phase boundary):** 1027/1028 is restricted-flat cyclic only; 2D SU(2) and 4D free-gas values are comparators, not 4D Wilson evidence.
3. **OC-04/05/06 (separators):** all separations are constrained pure-link classes; the generating-pair and cycle-rank gaps are repaired by `d(G)<=3L0^4`; independent flat layers are invalid and force a single common layer.
4. **OC-07/08 (K=210/238):** reduced constant-mode toron model only; corrected K=238 float reference `684.83`/`6.52917` (old `677.3`/`6.518` omitted an odd O28 ground state).
5. **OC-09 (moving CFN):** drop `a_k(0)=0`; stationary vs moving coordinates differ; actual-Wilson `(SI+)` and `B_eff` remain `OPEN`; transient `k_*` prose corrected `55 -> 0` at `M=32, u0=200`.
6. **OC-10 (O4c/L10):** named readings and `(LOC2*)`/`(SI+)` are conditional; strict print-only `(O4c)` is `OPEN`; `c2^inf=B_L` and `B_eff=B_L` are `OPEN` and not fixed by the abstract axioms.
7. **OC-11 (two `Phi`):** `Phi_*` and `Phi_MAC` are distinct certified functions; never identify.
8. **OC-12/13 (mass gap):** do not state "Clay mass gap iff `(B_*)`"; `(B_*)` is not strictly easier; no breakthrough-level or Clay-level result.
9. **OC-14/15 (engine errata):** the certified-engine replication reports' scalar extremizer `S=1` should read `D_A=1` (`S=81/1000`); rounded table entries are not strict upper bounds; `beta^18` display is partial only; `q_new=0.9953845...`, not `0.995397`.

---

## 5. Notation collisions to eliminate in consumer text

- **`x_*` is overloaded three ways:** `x_*^E = 0.002711571818314...` (root of `Phi_*=2/137`); `x_*^trace = 0.000486854994...` (root of `f(x)=2/2055`); `x_M = 1.2204796621e-4 = g^{-1}(1/4097)` (terminal-landing/CB1 threshold, sometimes called `x_*`). Use explicit superscripts/subscripts.
- **`x_0` is overloaded:** `x_0^E=13/5000`; `x_0^phase=2/2055`; `x_0^{2D}=0.486569500586...` (2D SU(2) root `F(x_0)=1`).
- **`Phi`:** `Phi_*` vs `Phi_MAC` are distinct; both certified, different values and roots.
- **`C_*`/`c_*`:** `C_*^{Smith}=1708/25`; `C_*^{coh}=1`; `c_*^{2loop}=17/(3pi^4)`. Always qualify.
- **`beta`:** lattice inverse coupling `beta_N(h)` versus `beta_W=4 beta` convention; the on-box identity is `D_N(h;S)=D_W(beta_N(h)/4; S L^N)`.
- **`C_A/C_B`:** split constants in `(H2)_diag` versus the layered pure-link lower bound `C_A>=9L0/(64n0)`; do not transfer the model bound to actual Wilson.

---

## 6. Exact checks and reproduction

`checks.py` is a pure Python 3 standard-library exact rational/interval checker (no floating point enters any decision; `Fraction` endpoints rounded outward to denominator `10^20`; Taylor bounds for `exp`, `atanh` series for `log`, Machin alternating series for `pi`, integer square root for `sqrt`). It runs in a few seconds and prints PASS/FAIL per item. Sections:

- **S0 universal constants:** `delta`, `a_*`, `M_inf` in `(1/4097,1/4096)`, exact `2c-1/4097=1/16781312`, `c-1/8194=1/33562624`, `r_min`, `sqrt(3)pi`, `Omega_nz`.
- **S1 `E` constants and two `Phi` functions:** `Phi_*(1/8192)` and `Phi_MAC(1/8192)` brackets, strict separation ratio > 8, root brackets `[271157/1e8,271158/1e8]` and `[9544279/1e10,9544280/1e10]`, exact rational bound at `x_0=13/5000`, `C_*=1708/25`, `q_max=3416/3425`, `delta10_max` bracket, exact ordering `delta11_max < 1/8192 < delta10_max < x_0 < x_*^E < delta9_max`, `s_*` bracket.
- **S2 FVC/trace constants:** weights sum 15, `eta_*` bracket, four `t_i` root brackets for `f(t)=2/(137 w_i)`, degenerate flux `15 log 8 > 2/137`, trace-branch `x_*^trace` bracket, relative width `<2.44e-4`, `alpha=0.9999` derivative certificate, `118<16e^2<119`.
- **S3 `(H2)` model algebra:** `1-m^4=15/16` and `(9/16)m^2=9/64` at `m=1/2`; `e^{2/2055}<2`; `15 log 2 > 2/137` and `15 log(3/2)>2/137`; exact Taylor bound for `1027<q<1028`; rational `D(1026)`, `D(1027) > 2/137 > D(1028)`.
- **S4 coherence constants:** aligned pair formulas `1/11, 4/21, 9/34`; dense RP `720/47`; transport algebra; `C=1` not `2` or `10/9`.
- **S5 toron constants:** `883/10000>11/125`, certified ratio comparisons at three beta values, `6.5225<6.528`, `sqrt(3)pi<6.5225`, corrected K=238 reference above old value.
- **S6 moving-CFN algebra:** sharp Abel extremal identity `-M/v_0+2M/v_{N-1}=2M/v_{N-1}-M/v_0` with partial sums bounded by `M`; saturated transient sum `4(1-2^{-N})<4`; minimax radius 1.
- **S7 O4c/engine constants:** channel sum 15; counts 23, 463, weighted 271; `c_G`, `c_*` brackets; `51/121`; scheme covariance test tuple `(7,11,19,13,17;2,-3,5,-7) -> C'=62`; attachment sum `81` at `q=1/2` and bracket at `q=e^{-1}`; torus-split maxima at `l=24` and `l=48`; the certified-engine extraction-fidelity erratum; beta16 split, area16 sum, Borel cumulative `-8372560`, `q_new` bracket and `1976/428125>23/5000`.
- **S8 corruption tests:** 11 perturbed claims (wrong boundary, wrong root side, wrong coherence value, wrong ordering, wrong sign, wrong rational) are each rejected.
- **S9 contract file validation:** `consumer_card.json` schema, 11 statements, all labels valid, every referenced constant exists, every `actual_wilson` statement has status `OPEN`, 17 named open leaves, 6 notation collisions; `overclaim_register.json` schema, 18 entries, all required hot-opening topics covered.

Final result: **89 PASS / 0 FAIL**; full output in `checks.log`.

---

## 7. Consumer verdict and remaining `OPEN` items

- **Actual 4D SU(2) Wilson:** `E`, `(B_*)`, FVC package, mass gap, `(H2)_diag`, `BP_loc`, Wilson all-order coherence/seams/common-mode, uniform fibre margin `alpha_D`, weighted `(W)`/M2, `B_eff<=B_L`/`=B_L`, `(O4c)`, `(SI+)`, `(I1)`, `(I2)`, `(CTL)_s/P`, `(CF)_SN/(UCA*)`, Def.-44 diagonal limit and uniform `Z`/AC regularity are all `OPEN`. The Clay problem is unsolved.
- **What is closed:** exact consumer-ready constants and equivalences (`E <=> (B_*) <=> (B_*(x))` for `x` in the certified window; `E <=> FVC` up to dyadic dilation; `E =>` dyadic gap conditional on Smith existence; `(H1)+(H2)_diag => BP(n_k,varpi) =>` conditional continuum gap `m_*^imp`), exact finite/model-class constants, and the scope-corrected opening harvest.
- **What must not be claimed:** that `C=1` coherence is an actual-Wilson theorem; that 1027/1028 or `BP_loc(15/16)` or the separations or K=210/238 Ritz are actual-Wilson statements; that `(O4c)`/`(SI+)`/`B_eff=B_L`/`c2^inf=B_L` are proved; that mass gap is equivalent to `(B_*)`; or that any result here is a Clay-level or breakthrough-level outcome.

**Ledger change summary:** C18-L1 harvest advanced from a list of hot openings to a certified, scope-enforced consumer contract (11 statements, 17 open leaves, 6 notation collisions) with an 18-entry overclaim register and exact check suite; no actual-Wilson node was closed or overclaimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
