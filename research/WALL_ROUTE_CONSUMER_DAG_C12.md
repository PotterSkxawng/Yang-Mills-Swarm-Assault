# Wall-route consumer DAG for the L10/(E1)/CFN campaign: typed interface, exact cut-sets, and corrected existence-window constant

## Integrator card

- **Exact claims and labels.**
  1. **Typed mass-gap route / mass-gap routeI / constructive-existence interface theorem (`PROVED`, finite graph certificate):** the consumer DAG has 54 nodes, 47 unique edges, and is acyclic; the 27 open roots split into 10 campaign-side leaves, 3 independent existence-side leaves, 6 mass-gap route roots, and 8 mass-gap routeI roots. Plain reachability from the accepted campaign sources contains **no** open root and **no** mass-gap route or mass-gap routeI node, while it does contain the conditional exact-shooting, existence, and conditional mass-gap nodes. The AND-closure from accepted campaign sources alone is just the accepted sources. Even granting **all 10 campaign-side open leaves** derives the conditional CFN/T1/T2/T3/AVG cards and the shooting node, but derives **zero** mass-gap route or mass-gap routeI nodes and does not derive existence or a mass gap. Every mass-gap route/II bundle and deletion cut-set uses only wall-side roots.
  2. **Exact minimal sufficient bundles and deletion cut-sets (`PROVED`, exact finite hitting-set computation):** every consumer node has an explicit nonempty inclusion-minimal bundle of open roots, verified sufficient and minimal; minimal deletion cut-sets are verified to block and be minimal. T1 needs 6 campaign-side leaves, T2 6, T3 8, AVG 5, shooting 7, conditional existence/mass gap 10 (plus the independent mass-gap route root `W1_E`, UV/OS, and `(I1)/(I2)`), and the mass-gap target 11 (adding unique infinite-volume DLR/gap transfer). mass-gap route has 5 singleton bundles; mass-gap routeI has 3 bundles (sizes 1, 2, 3), with 6 minimal cut-sets.
  3. **Propagated accumulated-residual correction (`PROVED` abstract normal-form theorem; the concrete orbit is a `NUMERICAL` independent replication of a certified-interval counterexample):** the existence T1/T2 consumer card must use the corrected residual constant `Eps_Abel = 8*pi^2*C_0/(27*A^2) + 2*B*M_e/(A^2*U_*)` and window `W_Abel = (4/3)*(M_e + A*Eps_Abel)` for the scalar normal form `v_{k+1}=v_k-A-B/v_k+e_k`, under `U_* >= max(6A, 4B/A, 4)`, `h >= U_*`, `|e_k| <= A/4`, `M_e = sup_n |sum_{k<n} e_k| < infinity`, and a tuned orbit staying in the tube. The Abel constant improves on the printed one exactly when `B/(A*U_*) <= 1/8`; for larger `B/(A*U_*)` the Abel `M_e`-term is up to twice the printed term.
  4. **New erratum in the companion accumulated-residual report (`ERRATUM`, exact arithmetic):** its certified counterexample has `M_e = 125` and its printed window values `W_old = 52.2324`, `W_Abel = 38.3435` use `5` instead of `M_e = 125` in the outer `(4/3)*M_e` term. The correct values are `W_old = 212.2324` and `W_Abel = 198.3435` (exact difference `160`); the inequalities `W_Abel < W_old` and `|R_corr| <= Eps_Abel` still hold.
  5. **Averaged-bound erratum re-verified (`PROVED` algebra):** `C_avg = 3*C_a + 2*C_theta/A_L` is valid only at `M=0`; in general use `C_avg^corr = 3*C_a + C_theta*(2/A_L + 1/U_*)*P_M(1+log U_*)`, `P_M(t)=sum_{k=0}^M (M!/k!)*t^k`. Exact identity `P_M'(t)-P_M(t) = -t^M` checked for `M=0..10`; at `M=32`, `log10 P_32(1+log U_*) = 59.222`.
- **Scope:** no actual 4D SU(2) Wilson theorem, existence theorem, or mass-gap theorem is claimed. All actual-Wilson inputs remain `OPEN`. `PROVED` statements here are exact algebra, abstract difference-equation theorems, model-class witnesses, or a finite graph certificate over the transcribed consumer DAG; the graph certificate is an interface/scope verdict, not a stand-alone mathematical non-implication theorem beyond the listed interface types.
- **Exact constants:** `c_G = 11/(3 pi^2) = 0.3715110066885718...`; `c_* = 17/(3 pi^4) = 0.0581738994432112...`; `gamma_2 = c_*/c_G^2 = 51/121`; `B_L/A_L = c_*/c_G = 17/(11 pi^2)` (the value `17/(22 pi^2)` is exactly a factor 2 low); `A_L(3)=0.4081465573235253`, `B_L(3)=0.0639105608080548`, `A_L(13)=0.9529069178957410`, `B_L(13)=0.1492131059978967`; `C_0 = B^2/A^2 + 3B/2`; at `A=1, B=1/2, U_*=6, h=10, N=1000, e_k=1/8`: `M_e=125`, `Eps_old=34.1743272299524`, `Eps_Abel=23.7576605632857`, `W_old=212.232436306603`, `W_Abel=198.343547417714`; `C_v` improved test `478/675 < 317/100`; saturated partial sum `4(1-2^{-N}) < 4`, sharp averaged `4/h`, minimax `1`; Abel `2M`.
- **Files:** `CLAIM.md`, `consumer_dag.json`, `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic; `SUMMARY PASS=83 FAIL=0 TOTAL=83`).
- **One-line public summary:** A typed consumer map showing that the L10/(E1)/moving-coboundary results feed only the constructive-existence shooting interface, with exact missing-hypothesis cut-sets, zero edges into the two independent wall routes, and a corrected existence-window constant.
- **Opening exploited:** the seed corpus and its two prior bridge/consumer maps had separate, partly inconsistent graphs (isolated mass-gap node vs conditional existence/gap path; different leaf sets), no typed no-edge certificate, no exact minimal bundle/cut-set computation in one artifact, and no propagation of the new accumulated-residual correction into the existence consumer card.
- **Ledger item moved:** the consumer-side bridge/DAG item moves from an informal union of two maps to a single machine-checked typed interface graph with exact cut-sets, zero campaign edges into either wall route, and the corrected accumulated-residual window constant propagated to T1/T2; actual-Wilson targets remain `OPEN`.

## 0. Results in one screen

1. The accepted campaign corpus is an **existence-side input only**. In the typed graph it reaches the conditional normal-form card, T1/T2/T3/averaged outputs, the exact-shooting node, existence, and the conditional mass-gap path; it reaches no open root and no mass-gap route or mass-gap routeI node.
2. Even if every campaign-side open leaf were granted, no mass-gap route or mass-gap routeI target becomes derivable; the wall targets require their own independent roots. Granting all campaign-side leaves does derive the conditional shooting node, but not existence (which additionally needs UV/OS and `(I1)/(I2)`) and not a mass gap (which additionally needs the independent mass-gap route root `W1_E`, UV/OS, `(I1)/(I2)`, and unique infinite-volume DLR/gap transfer).
3. Every consumer has an exact minimal sufficient open-leaf bundle and an exact minimal deletion cut-set, listed in section 2 and machine-checked in `checks.py`.
4. The corrected accumulated-residual constant `Eps_Abel`/`W_Abel` replaces `Eps`/`W` in the existence T1/T2 card, with the sharp regime boundary `B/(A*U_*) <= 1/8` for sharpening. A constant-table erratum in the companion report is corrected (`W_old=212.2324`, `W_Abel=198.3435` at the certified tuple).
5. The averaged-bound polylog correction is re-verified exactly.

## 1. Typed mass-gap route / mass-gap routeI / existence dependency graph

**Objects.** Accepted campaign sources: constants (`C12_CONST`), abstract moving-CFN normal form (`C12_MOVING_CFN`), scalar reduction (`C12_SCALAR_RED`), two-scale lock-free theorem (`C12_TWOSCALE`), weighted-forcing comparison (`C12_FORCING`), transient criterion and model witnesses (`C12_TRANSIENT`, `C12_SAT`, `C12_ALT`), corrected averaged constant (`C12_CORR_CAVG`), sharp Abel lemma (`C12_ABEL`), and the corrected accumulated-residual theorem (`C12_W40_ABEL`). Independent proven wall bases (no open leaf): universal `MAC(2)` transfer, exact Smith-Wilson identity, FVC equivalence, and diagonal `(H1)`.

**Interface theorem (`PROVED`, graph certificate).** The graph has 54 nodes and 47 unique edges and is acyclic (topological order length 54). Let `S` be the accepted campaign sources and `L_C12` the 10 campaign-side open leaves. Then:

- Plain reachability from `S` contains none of the 27 open roots and no mass-gap route or mass-gap routeI node; it contains `EX_SHOOTING`, `EX_EXISTENCE`, and `EX_MASSGAP_COND`.
- The AND-closure from `S` alone equals `S`; every consumer rule needs at least one open leaf.
- `Derive(L_C12)` contains the conditional CFN/T1/T2/T3/averaged cards and shooting, but contains no mass-gap route or mass-gap routeI node and no existence/mass-gap target.
- Every mass-gap route bundle and cut-set is a subset of the 6 mass-gap route roots; every mass-gap routeI bundle and cut-set is a subset of the 8 mass-gap routeI roots.
- Typed check: the union of campaign supply types (algebraic identity, constants, scalar normal form, scalar reduction, drift control, forcing comparison, model witness, transient criterion, averaged constant, Abel estimate) is disjoint from every mass-gap route/II requirement type (finite-box purity, FVC trace, spectral gap, pinned one-box trace, principal-box spectral convergence, one-box theta bound, trajectory pinning, three-point conditioning, coarse-law contraction, coherence estimate, diagonal-limit existence, block-averaging inequality, `X_avg`, gauge compression, wall bridges).

**Why there is no wall edge (scope, not an artefact of naming).** mass-gap route is a finite-box partition-function purity/gap complex quantified over all large `N` along the tuned coupling (`D_N(h;l0) <= 2/137`, equivalent FVC/two-time-trace/principal-box forms). mass-gap routeI quantifies over all dyadic coarse-graining steps and all intermediate non-Wilson laws (uniform `C_A`, summable `C_B`, SDPI, coherence, block averaging). The accepted campaign results are one-step local expansions of `beta^B_{k+1}` in the coupling coordinate `u_k` and its contracting tail `delta_k`, plus abstract scalar difference-equation theorems and model-class witnesses. They produce no finite-box spectral gap, flux weight, thermal trace, all-sector purity bound, three-point conditioning, or coarse-law contraction. The two wall routes remain logically independent of the campaign.

## 2. Exact minimal sufficient bundles and deletion cut-sets

Leaf names (exact content in section 4): campaign-side `P=UP_PRINT`, `R=UP_READINGS`, `O=UP_O4C`, `L1=UP_L1`, `L2=UP_L2`, `H=UP_HET`, `BLE=UP_BEFF_LE`, `BEQ=UP_BEFF_EQ`, `LOCK=UP_RAW_LOCK`, `TR=UP_TRANSIENT`; existence-side `UV=EX_UVOS`, `I12=EX_I1I2`, `UNQ=EX_UNIQUE`.

| Consumer node | Minimal sufficient open-leaf bundles | Minimal deletion cut-sets | Label |
|---|---|---|---|
| `EX_CFN` | `{R,O,L1,L2,H}` | 5 singletons | `PROVED-CONDITIONAL` |
| `EX_T1` | `{R,O,L1,L2,H,BLE}` | 6 singletons | `PROVED-CONDITIONAL` |
| `EX_T2` | `{R,O,L1,L2,H,BEQ}` | 6 singletons | `PROVED-CONDITIONAL` |
| `EX_T3` | `{R,O,L1,L2,H,BEQ,LOCK,TR}` | 8 singletons | `PROVED-CONDITIONAL` |
| `EX_AVG` | `{R,O,L1,L2,H}` | 5 singletons | `PROVED-CONDITIONAL` |
| `EX_SHOOTING` | `{P,R,O,L1,L2,H,BLE}` or `{P,R,O,L1,L2,H,BEQ}` | 7 minimal cut-sets (sizes 1-2; `{P}` alone is a cut-set) | `PROVED-CONDITIONAL` |
| `EX_EXISTENCE` | shooting bundle plus `{UV,I12}` | shooting cut-sets plus `{UV}`, `{I12}` | `PROVED-CONDITIONAL` |
| `EX_MASSGAP_COND` | existence bundle plus `{W1_E}` (2 bundles, size 10) | 10 minimal cut-sets (sizes 1-2) | `PROVED-CONDITIONAL` |
| `EX_MASSGAP_TARGET` | conditional bundle plus `{UNQ}` (2 bundles, size 11) | 11 minimal cut-sets (sizes 1-2) | `OPEN` |
| `W1_RESULT` | `{W1_E}`, `{W1_FVC}`, `{W1_BTUN}`, `{W1_PRINCIPAL}`, `{W1_S1_5}` (internal proven ingredients `W1_MAC`, `W1_SMITH_ID`, `W1_FVC_EQUIV`) | 1 cut-set: all five mass-gap route roots | `OPEN` |
| `W2_RESULT` | `{W2_GC}`, `{W2_BL,W2_XAVG}`, `{W2_SDPI,W2_COH,W2_REG}` (internal proven `W2_H1DIAG`) | 6 minimal cut-sets (size 3 each) | `OPEN` |

Each bundle is verified sufficient (target derivable when exactly those leaves are granted) and inclusion-minimal (removing any leaf makes the target underived). Each cut-set is verified blocking (target underived when exactly those leaves are removed) and inclusion-minimal.

## 3. Accumulated-residual correction propagated to the existence card

For the scalar normal form `v_{k+1}=v_k-A-B/v_k+e_k`, define `Psi_B(v)=v/A-(B/A^2) log v` and `C_0=B^2/A^2+3B/2`. Under `A>0`, `B>=0`, `U_* >= max(6A,4B/A,4)`, `h>=U_*`, `|e_k|<=A/4`, `M_e=sup_{0<=n<=N}|E_n|<infinity` with `E_n=sum_{k<n}e_k`, and the tuned orbit `Psi_B(v_0)=Psi_B(h)+N` staying in `v_k>=U_*`:

```
Psi_B(v_N)-Psi_B(h) = +E_N/A + R_N^corr,    R_N^corr = -sum_{k<N} delta_k,
|R_N^corr| <= Eps_Abel(A,B,U_*,M_e) := C_0*8*pi^2/(27A^2) + 2 B M_e/(A^2 U_*),
|v_N-h| <= W_Abel := (4/3)(M_e + A*Eps_Abel).
```

The printed sign `-E_N/A` is wrong and the printed replacement of `sum |e_k|` by `M_e` is justified only under absolute summability; the Abel-summation proof fixes both. The sharp comparison with the printed `Eps_old = C_0*8*pi^2/(27A^2) + M_e/(4A)` is

```
Eps_Abel <= Eps_old  <=>  B/(A U_*) <= 1/8   (strict if B M_e > 0),
```

verified exactly over `Q`. For `B/(A U_*) > 1/8` the Abel `M_e`-term is up to twice the printed one.

**Certified-tuple verification (independent 80-digit Decimal replication of the companion interval certificate).** At `A=1, B=1/2, U_*=6, h=10, N=1000, e_k=1/8`:

- `v_0 = 1012.308701875859`, `v_N = 136.166004848106`, `min_k v_k = 136.166005 > U_*`;
- `Psi_B(v_N)-Psi_B(h) = 124.8603600119717`;
- `R_print := left + E_N/A = 249.860360 > Eps_old = 34.174327`, so the printed sign identity fails;
- `R_corr = left - E_N/A = -0.139640`, `|R_corr| <= Eps_Abel = 23.757661`;
- `|v_N-h| = 126.1660 <= W_Abel = 198.3435 < W_old = 212.2324`.

**Erratum to the companion report's constant table.** The companion report's certified counterexample has `M_e=125`, but its displayed window values `W_old=52.2324`, `W_Abel=38.3435` equal `(4/3)(5 + Eps)` with `5` in place of `M_e=125` in the outer `(4/3)M_e` term. Corrected values at the tuple are `W_old=212.2324`, `W_Abel=198.3435` (exact difference `(4/3)(125-5)=160`). The theorem, the residual bound, and both inequalities remain valid.

**Consumer rule.** T1/T2/T3 cards must carry the corrected sign and `Eps_Abel`/`W_Abel`; a consumer may use the printed `M_e/(4A)` term only if it adds an absolute-summability hypothesis `sum |e_k| <= M_e`, in which case `min(M_e/(4A), 2B M_e/(A^2 U_*))` is valid.

## 4. Missing hypotheses (every open root named)

### Campaign-side leaves (10)

| Root | Exact missing hypothesis |
|---|---|
| `UP_PRINT` | Line-level print verification of Balaban/Smith inputs: `(B1)-(B3)(d)`, `(B5')`, `(F1-lin)`, `(CH2)`, `(OC)`, Prop 4.15, Thm 4.24, Lemmas 3.3-3.5. |
| `UP_READINGS` | Named Smith/Balaban readings and uniform-in-`R` embedding on `R_*^G + B_r`; finite-torus to infinite-volume increments. |
| `UP_O4C` | Uniform-in-`R` actual-Wilson `(O4c)/(LOC2*)` row-sum package (`a=3`, canonical `M=20`) plus `(O4a),(O4b+)`. |
| `UP_L1` | Actual-Wilson one-step expansion `beta^B_{k+1}=b_k+c_k(delta_k)/u_k+r_k`, `|r_k|<=C_r u_k^{-2}(1+log u_k)^M`, `c_k=c_k(0)+ell_k+Q_k` uniform quadratic/Lipschitz; state the exponent (`M=20` canonical row-sum branch, `M=32` fallback) and match all constants to it. |
| `UP_L2` | Actual-Wilson tail `delta_{k+1}=F_k(delta_k)+Psi_k(delta_k)`, `F_k(0)=0`, `Lip(F_k)<=rho<1` in a fixed Banach norm, `sup||Psi_k||<=C_psi/u_k`, tube closure `rho r+C_psi/U_*<=r`, `delta_0=R_0-R_*^G in B_r`. |
| `UP_HET` | Actual-Wilson heterogeneity: exact `(SI+)`, tube-uniform `(SI+)_as^M`, or bounded un-normalized moving coboundary `(MC)` with bounded `a_k(0)`; or coarse weighted summability `(H3)` for T1/T2 only. |
| `UP_BEFF_LE` | Actual-Wilson `B_1 <= B_L` (T1 forward containment). Here `B_1` is the unique bounded-partial-sum mean of `b_k=c_k(0)`; `B_eff=c_2(R_*^G)=B_1` only in the stationary `(H0)/(H1)` case. |
| `UP_BEFF_EQ` | Actual-Wilson `B_1 == B_L` (T2 two-sided normal-form window). |
| `UP_RAW_LOCK` | Actual-Wilson raw leading lock `b_k == A_L` (`eta_k==0`) for literal physical-coordinate `(E1)`. |
| `UP_TRANSIENT` | Actual-Wilson transient clause `c_k(F_k^k delta_0)=B_1` for every `k>=0`, or centered `delta_0=0`. |

### Independent existence-side leaves (3)

`EX_UVOS`: UV/OS transfer, `(E_pm)`, continuum construction, Balaban L9/L10 locks. `EX_I1I2`: weighted `(I1)/(I2)`, exact OPE `d_C<=5`, Ward/F3, scalar Wightman reconstruction. `EX_UNIQUE`: unique infinite-volume DLR limit and gap transfer (not implied by existence alone; no unique infinite-volume DLR/gap from an existence claim).

### mass-gap route roots (6)

`W1_E`: two-sided `|D_N(h;ell0)| <= 2/137` for all `N>=K` at fixed box `ell0` (one-sided `D_inf<2/137` is insufficient). `W1_FVC`: FVC on dyadic boxes `2^j ell0`, `j>=12` (equivalent to `E` up to dyadic shift). `W1_BTUN`: pinned `(B_tun)/(B_*)` / principal-box one-box trace. `W1_PRINCIPAL`: principal-box `(P)/(CTL)_s/(FV-LIM)` spectral convergence, `X_cont(s)<=1/8192` conditional. `W1_S1_5`: sufficient one-box bound `theta_i^(N)(ell0/32) <= s5 = 0.787912` (strictly stronger than `E`). `W1_TRAJ`: trajectory pinning/admissibility match between tuned coupling and Smith boxes. Internal proven ingredients (not open leaves): universal `MAC(2)` transfer `X_(2S)^3(S)<=x => D(2S)<=512x` (or `Phi(x)`), `b_i(2S)<=128x`; exact Smith-Wilson identity; FVC equivalence. Exact constants in the wall-route complex: `C_opt=2054.50004`, generic flux-gap bound `ell0*Delta_flux >= log(m_f/q*) = 6.998509` for `m_f=1`; the old factor-7 `8.9435` is withdrawn.

### mass-gap routeI roots (8)

`W2_SDPI`: SDPI `(M1)-(M4)` and coarse-law contraction/three-point conditioning on the diagonal tower, uniform `C_A`, summable `C_B`. `W2_COH`: coherence `R_coh <= C n'^2` (dead for raw Wilson at `n'^3`), hidden-holonomy pinning, `(GC*)/(CD-W)`. `W2_REG`: diagonal limit existence, nontriviality `H != C Omega`, bounded `Z`, AC regularity. `W2_BL`: `(BL)` at every `beta_W>0`, `(X_avg)`, `(BP_f)`, `(SC)`. `W2_XAVG`: direct `X_avg` via `(LD)+(SC)`. `W2_GC`: level-uniform Gram/SDPI, total-trace/FVC budgets, gap/multiplicity, physical `BP_loc`. `W2_BRIDGE_SCW`: wall bridge `E => H2` (not proved). `W2_BRIDGE_FTW`: wall bridge `H2 => E` (not proved). Internal proven ingredient: diagonal `(H1)` (`BP(n_0,1/2)` on the diagonal tower). Saturated/alternating/block-drift/slow-forcing witnesses are model-class counterexamples only; none is a 4D Wilson counterexample.

**Structural conditions that are not independent roots but must be carried:** fixed odd block factor `L>=13` (no all-`L` uniformity as `A_L,B_L -> 0`; `L=3` illustrative); the exponent `M` must match the chosen row-sum/fallback branch (`M=20` canonical, `M=32` fallback); `U_*` above the route threshold (imported `NUMERICAL` envelope values `log10 U_* = 16.123752836` for `M=20,L=13`, `29.793446953` for `M=32,L=13`, `70.895590869` for T5 at `M=32`); domain `delta_0 in B_r` not `R_0 in B_r`; increments are infinite-volume Smith numbers.

## 5. Consumer contract

| Consumer | May consume | Exact content | Must not assume |
|---|---|---|---|
| Constructive exact shooting (`EX_SHOOTING`) | Conditional CFN/T1/T2/T3/AVG cards plus corrected `Eps_Abel`/`W_Abel` | Normal form with `A_L=c_G log L`, `B_L=c_* log L`; T1 forward containment if `B_1<=B_L`; T2 two-sided window if `B_1=B_L`; T3 raw `(E1)` iff raw lock plus transient; averaged bound with `C_avg^corr` | Not exact `(SI+)`; not actual-Wilson `B_1<=B_L` or `=B_L`; not the printed `Eps`/`W` outside the stated regime; not named readings; not UV/OS |
| Continuum existence (`EX_EXISTENCE`) | `EX_SHOOTING` plus independent `EX_UVOS`, `EX_I1I2` | Conditional continuum construction | Not implied by C12 leaves alone |
| Conditional mass gap (`EX_MASSGAP_COND`) | Only through `EX_EXISTENCE` | Combines conditional existence-side input with independent mass-gap route root `W1_E` | Not a C12 proof of `E`; C12 is not a cut vertex for `E` |
| Mass-gap target (`EX_MASSGAP_TARGET`) | `EX_MASSGAP_COND` plus `EX_UNIQUE` | Conditional on all listed leaves | `OPEN`; existence alone does not give uniqueness/gap transfer |
| mass-gap route (`W1_RESULT`) | **Nothing** | Zero campaign edges in either direction | Do not cite moving CFN or T1/T2 as finite-box purity/gap/trace progress |
| mass-gap routeI (`W2_RESULT`) | **Nothing** | Zero campaign edges in either direction | Do not cite moving CFN as SDPI/coarse-law coherence or block averaging |

## 6. Reproducible checks

Run `python3 checks.py > checks.log` in the report directory (pure Python 3 stdlib, deterministic, reads only local `consumer_dag.json`): **SUMMARY PASS=83 FAIL=0 TOTAL=83**.

- **S0 (16 checks):** exact rational constants, 80-digit Machin `pi`, `c_G,c_*,A_L,B_L` at `L=3,13`, ratio `17/(11 pi^2)`, stale factor-2 `17/(22 pi^2)`, `C_v` test `478/675 < 317/100`, saturated sum `4(1-2^{-N})`, saturated minimax `1`.
- **S1 (15 checks):** leaf partition (10+3+6+8=27), graph acyclicity (54 nodes, 47 edges), all prereqs known, zero C12 reachability to wall nodes/roots/bases, conditional existence/gap path present, AND-closure from C12 sources alone, empty-leaf derivation, all-leaves derivation, and the strong check that granting all 10 campaign-side leaves yields CFN/T1/T2/T3/AVG/shooting but no mass-gap route/II or existence/mass-gap node.
- **S2 (22 checks + info):** exact minimal bundles for T1/T2/T3/AVG/shooting/conditional existence/mass gap/mass-gap route/mass-gap routeI, minimality by single-leaf removal, zero C12 leaves in wall bundles, mandatory independent leaves for mass gap, and exact minimal deletion cut-sets verified blocking and minimal.
- **S3 (18 checks):** `C_0`, `M_e=125`, `Eps_old`, `Eps_Abel`, corrected `W_old=212.2324`, `W_Abel=198.3435`, companion-report `52.2324/38.3435` erratum (off by 160), exact rational threshold `Eps_Abel<=Eps_old iff B/(A U_*)<=1/8`, independent 80-digit 1000-step orbit replication (`v_0`, `v_N`, tube, `left`, printed identity failure, corrected residual, corrected window).
- **S4 (5 checks):** exact polynomial identity `P_M'(t)-P_M(t)=-t^M` for `M=0..10`, `P_0=1`, `log10 P_32(1+log U_*)=59.222` at `log10 U_*=29.793447`, `M=0` endpoint behavior, `P_2` sample.
- **S5 (7 checks + info):** typed supply/requirement disjointness for all 16 wall nodes, label gates (campaign sources algebra/model only; outputs conditional; targets and gap `OPEN`; no open leaf `PROVED`), every derived consumer has a nonempty open-leaf bundle, and printed bundle summaries.

## 7. Limits, scope prohibitions, credits

1. No actual 4D SU(2) Wilson statement is proved or refuted: `(SI+)`, bounded moving coboundary, actual scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, `B_1<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, UV/OS, `(I1)/(I2)`, `E`, `(H2)_diag`, existence, and mass gap remain `OPEN`.
2. The graph certificate is exact for the transcribed consumer DAG and interface types; it is an interface/scope verdict, not a proof that no future mathematical theorem could connect one-step L10 analysis to a wall route.
3. Model-class witnesses (saturated transient, alternating, block-drift, slow-forcing, Gaussian, scalar normal form) are not 4D Wilson counterexamples; imported `NUMERICAL` threshold values are proof-envelope roots, not Wilson bounds.
4. External credits are inherited unchanged: Smith Zenodo `24094979` (CC-BY-4.0, unrefereed, conditional; Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context only); Alpoge-Sussman (no licence; cite only); da Silva Jr Zenodo `25508176` (MIT). None supplies an actual-Wilson input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
