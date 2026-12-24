# earlier report - Bridge/Consumer 1 (B1): Two-Wall Consumer DAG for C15, a Two-Box Adjacent-Step Bridge to E, and a Source-Line Erratum

## Integrator card

- **Exact claims/labels.**
  1. **Two-wall consumer hypergraph for C15 (`PROVED` graph algebra; edges `PROVED-CONDITIONAL`, open roots named):** a 60-node typed implication system with two SCC equivalence pairs (`R0<->R0D`, `RP_SUB4<->RPD_SUB4`) whose condensation is acyclic; C15 outputs conditionally reach the scalar existence route `E_SEED -> E1_SCALAR -> WIGHTMAN` but reach **no** block-averaging input `H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP`, no `O4C/C2_INF/L10/SI_PLUS/I1/WARD/OS`, and never `YM_CLAY` without an independent continuum-gap input. `R0` alone does not reach `E_SEED`; `RP_SUB4` alone reaches neither `R0` nor `E_SEED`.
  2. **Two-box adjacent-step bridge (`PROVED-CONDITIONAL` on `(AR_0^{2box})` + one reference defect bound):** if adjacent-step response holds only on the two fixed boxes `{l0, 2 l0}` with budget `x_k <= A_0 L^{-gamma k}`, then `|D_N(l0)| <= |D_{K0}(l0)| + 17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma})` for all `N >= K0`; hence `|D_{K0}(l0)| <= 1/137` and `17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma}) <= 1/137` imply Smith's seed `E`. All constants exact: `17`, `1/(1-L^{-gamma})`, `2/137`; at `L=3, gamma=4`: `81/80`, `1377/80`, two-box budget `160/188649` (between `1/4097` and `2/2329`). This is strictly weaker than `(UPT)` and than all-side `(R_0)`.
  3. **Source-line erratum (`ERRATUM`, exact; conclusions survive):** earlier report Theorem 2 proof line 137 writes `17 C_0 A_0 L^{-gamma K0} <= 1/137` after defining `C_0 = C_{0,adj} A_0/(1-L^{-gamma})`; the extra `A_0` is a typo. The correct bound is `17 C_0 L^{-gamma K0} <= 1/137`, exactly matching its own line-136 `K_0` criterion. If `A_0=100` and `L=3,gamma=4`, the literal reading shifts the certified `K_0` from 3 to 4; `E` still follows.
  4. **Exact separations certified:** `R0 =/> E` (constant family, `D=log2>2/137`), `E =/> R0` (disjoint `3^K` profile), `RP_SUB4 =/> R0` (`p0=0` tower `S_s=3^{s^2}, x_s=3^{-s}`), finite-box `(CB0) =/> R0` (prime-coordinate model `q=5`), `(H1)+(H2)_diag+BP_loc =/> E` (repaired non-flat pure-link separator), absolute-log residual-only route needs `b>2`; exact phase boundary `1027<q<1028`, `D(1027)>2/137>D(1028)`.
- **Scope:** every statement is exact operator/sequence algebra, exact conditional bridge algebra, abstract positive-partition-family algebra, or a constrained pure-link/model verdict. **No actual 4D SU(2) Wilson estimate, `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, mass-gap routeI input, or mass gap is proved.** All actual-Wilson inputs remain `OPEN`.
- **Constants:** `1/(16-2^p) = 1/15,1/14,1/12,1/8`; `16+2^p = 17,18,20,24`; `17/15`; `q=3`: `1/80,1/78,1/72,1/54`, `82,84,90,108`; `zeta(2)/16 in (0.10280,0.10282)`, `zeta(3)/16 in (0.0751,0.0752)`, `zeta(4)/16 in (0.06764,0.06765)`; `Delta = 1-log(cosh 1) in (0.566219,0.566220)`; `2/137`; `2/2055`; `1/4097`; `1/8192`; `2/8192-1/4097 = 1/16781312`; `s_max(p)` tables; `2/2329`; `1377/80`; `160/188649`; `1027/1028`; `C_D^*` inherited bracket `(11.3249,11.3250)` (numerical, earlier report).
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log}`; `checks.py` pure Python 3 stdlib, deterministic, reads no files, **199 PASS / 0 FAIL**.
- **One-line public summary:** Exact consumer map from the C15 dilation-defect/positive-tower results to the mass-gap and existence routes, with a sharpened two-box adjacent-step bridge to the fixed-box seed, all edge constants and missing hypotheses named, and one source-line erratum.
- **Opening exploited:** report C20 seed corpus (`earlier report` §2,§5; `earlier report` Thm 2; `earlier report` §2; `earlier report` Thm 3-4; `earlier report` §5-§7; `earlier report` §1-§2) and report C15 ledger/lanes; earlier report overlap noted in `CLAIM.md` (distinct method).
- **Ledger item moved:** C15-L8 (Bridge to C01/C03/E and actual-Wilson instantiation) from `OPEN` seed-only to a `PROVED` typed two-wall map + `PROVED-CONDITIONAL` two-box bridge theorem + `ERRATUM`/certified separations; C15-L2/L5/L6 receive edge-hypothesis and threshold clarifications.

---

## 1. Opening -> result -> ledger change

earlier report compiled a first consumer chain B1-B16 and mass-gap routeI non-edge audit for C20. earlier report then added the repaired non-flat separator (`(H1)+(H2)_diag+BP_loc =/> E` in the constrained pure-link class) and the exact cyclic phase boundary `1027/1028`; earlier report added the two-box terminal response `(TRS_2)`; earlier report added the adjacent-step `(REF)+(AR_0)` route; earlier report added finite-box `(CB0)` separation and transfer thresholds. Those results were not in one typed map, and one source line in the earlier report proof has a factor slip. This report closes both gaps:

- **Opening:** seed C20 consumer chain + earlier report/earlier report/earlier report/earlier report.
- **Result:** certified two-wall hypergraph with exact reachability/non-reachability; new two-box adjacent-step bridge theorem; line-locked erratum; exact separator/threshold checks.
- **Ledger change:** C15-L8 status `OPEN` -> `PROVED` (graph/constant audit) + `PROVED-CONDITIONAL` (bridge edges); actual-Wilson `E` remains `OPEN`.

---

## 2. Typed two-wall consumer hypergraph (`PROVED` graph; edges conditional)

The graph is stored as hyperedges `(premises -> conclusion)` in `checks.py` §S3. Conjunction is enforced: an output fires only when all premises are present. It has 60 nodes; the only two strongly connected components of size >1 are the residual/defect conversion pairs `{R0,R0D}` (constants `17` forward, `1/15` inverse) and `{RP_SUB4,RPD_SUB4}` (constants `16+2^p` forward, `1/(16-2^p)` inverse); the SCC condensation is acyclic. All graph claims below are machine-checked.

### 2.1 mass-gap route (constructive existence / mass-gap route) edges

| Edge | Premises | Conclusion | Exact constant / quantifier | Missing actual-Wilson hypothesis |
|---|---|---|---|---|
| B2 | `(R_p^D)` on doubling-closed sides, `p<4` | `(R_p)` | `1/(16-2^p)`: `1/15,1/14,1/12,1/8` | defect bound open |
| B3 | `(R_p)`, `p<4` | `(R_p^D)` | `16+2^p`: `17,18,20,24` | residual bound open |
| B2/B3 p=0 | `(R_0^D)` / `(R_0)` | `(R_0)` / `(R_0^D)` | `1/15` / `17`; round trip `17/15` | both open |
| B4 | absolute-log defect `b>1` | residual absolute-log exponent `b-1` | `zeta(b)/16`; `b=2: pi^2/96`, `b=3: zeta(3)/16`, `b=4: pi^4/1440` | log defect bound `b>1` open |
| B5 | `(R_p)` or `(R_p^D)`, `p<4`, rate `x_N=L^{-gamma N}->0` | all-box `G_N->G_inf`, `D_N->D_inf` | `|G_N-G_inf| <= C_p S^p x_N`; `|D_N-D_inf| <= C_p^D S^p x_N` (or `(16+2^p)C_p`) | `(R_p)` open |
| B6 | B5 + scalar single-box trace limit at one side | pressure `F_N` convergence + all-box `log Z_N` convergence | `|F_N-F_inf| <= S_0^{-4}[|log Z_N(S_0)-log Z_inf(S_0)| + C_p S_0^p x_N]` | scalar limit / `F_N` convergence open; sector-resolved `(P)/(FV-LIM)` open |
| B7 | `(R_p^D)` `p<4` + `D_inf(l0)<2/137` | quantitative seed `E` | `eps=2/137-D_inf(l0)`, `K_0=ceil((1/gamma)log_L(C_p^D l0^p/eps))` | `D_inf<2/137` or `(FV-LIM)` margin open |
| B8 | `(UPT)` uniform all-torus KP class | `(R_0)` and `E` directly | `C_0=C_poly A_0`; p=0 conversion `1/15`, direct transfer `17`, round trip `17/15`; E constant `C M_0^3 exp(-caM_0)` | `(UPT)` open |
| B8a | `(UPT)` | `(REF)`, `(AR_0)`, hence `(TRS_2)` | `C = C_adj/(1-L^{-gamma})` | `(UPT)` open |
| B9 | `(CB0)` two-box terminal landing | `E` | `X<=1/8192`; exact block-spin propagation | `(CB0)` open; as written does not imply `(R_0)` |
| B9a | `(CB1)` + summed error budget + log summability | `E` | summed comparison error `<1/4097`; exact reference action with non-Wilson terms | `(CB1)` budget/reference-action membership open |
| B10 | `(R_p)`/`(R_p^D)` all sides | growing-box transfer at `S_K=L^{(s-1)K}` | `Gamma_p=a-upsilon-p(s-1)`; `s_max(p)=1+(a-upsilon)/p`, `s_max(0)=inf` | `(R_p)` open; independent seed needed unless UPT/CB0/CB1 supplies E |
| B11 | `(L_b^D)` absolute log `b>1` | residual `(L_{b-1})`; critical-box sum | `zeta(b)/16`; direct critical sum `C_D(4/(gamma log_2 L))^b zeta(b)` | log defect bound open |
| B12 | `(R_p^D)` `p<4` at critical box `S_K=L^{gamma K/4}` | summable critical increments | geometric sums at `L=3,gamma=4`: `1/80,1/26,1/8,1/2` for `p=0..3` | `(R_p)` open |
| B13 | absolute-log `b>1` vs residual-only | critical summability / residual penalty | `b>1` direct; `b>2` if only residual data | open; `b=1` harmonic tower is abstract counterexample |
| B14 | `E + I2 + Ward/F3 + OS` | `E1_scalar -> WIGHTMAN` | conditional OS/Wightman route | `E,I2,Ward,OS` all open; no sharp-time fields |

### 2.2 New earlier report edge: two-box adjacent-step bridge

| Edge | Premises | Conclusion | Exact constant | Missing actual-Wilson hypothesis |
|---|---|---|---|---|
| B17 | `(REF)` + `(AR_0^{2box})` | `E` at `l0` | `17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma})`; split `1/137+1/137=2/137` | two fixed boxes only; adjacent response and reference decay open |
| B17a | `(AR_0^{2box})` | `(TRS_2)` | `C=C_adj/(1-L^{-gamma})` | adjacent two-box response open |
| B17b | `(TRS_2)` + seed bound | `E` | `17`; `|D_{K0}|+17Cx_{K0}<=2/137` (earlier report) | terminal two-box response open |

### 2.3 Reachability and non-reachability facts (machine-checked)

- `UPT` reaches `E_SEED`, `R0`, `B_TUN`, `ALLBOX_PROP`; `CB0` reaches `E_SEED`; `CB1+CB1_BUDGET+LOGSUM` reaches `E_SEED`; `RPD_SUB4+D_INF_LT` reaches `E_SEED`, `B_TUN`, and with `SCALAR_TRACE_LIMIT` reaches `CTL_SCALAR`, `FV_LIM`.
- `R0` alone does **not** reach `E_SEED`; `RP_SUB4` alone reaches neither `R0` nor `E_SEED`; `RPD_SUB4` alone reaches neither `R0` nor `E_SEED` (`RP_SUB4 =/> R0` by the `p0=0` tower); `AR0_2BOX` alone reaches `TRS2` but not `E_SEED` or `R0`; `REF` alone, `TRS2` alone, `CB1` alone, `LOGDEF_B1` alone do not reach `E_SEED`.
- `AR0_2BOX+REF` reaches `E_SEED` but not `R0`; `TRS2+SEED_REF` reaches `E_SEED`; `AR0+REF` reaches `E_SEED`.
- **mass-gap routeI non-edge:** the closure of all C15 output nodes contains none of `H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP`. The closure of all mass-gap routeI inputs contains none of `E_SEED, R0, RP_SUB4`. mass-gap routeI + `WIGHTMAN` reaches `YM_CLAY`; `WIGHTMAN` alone does not. C15 outputs + `I2/WARD/OS` do not reach `YM_CLAY` (needs the independent `CONTINUUM_GAP` conjunct).
- C15 outputs reach none of `O4C, C2_INF, L10, SI_PLUS, I1, WARD, OS`; C15 outputs do not reach `WIGHTMAN` without `I2, WARD, OS`.
- **Missing bridge lemmas (all `OPEN`, not edges):** WII-1 uniform KP class -> coarse block `SDPI/H2` constants; WII-2 scalar dilation defect -> trace/FVC budget; WII-3 defect/tower bounds -> `BP_loc` or coherence/fibre margin. Known positivity/RP examples and the repaired non-flat separator obstruct generic routes.

### 2.4 mass-gap routeI / existence separation ledger (recorded, not producer edges)

| Hypotheses | Refuted conclusion | Witness / label | Scope |
|---|---|---|---|
| `RP_SUB4` | `R0` | `S_s=3^{s^2}, x_s=3^{-s}`; `(R_p)` all `p>0`, fails `p=0` at `N=s+1,K=s`: residual `1/16`, defect `1` | abstract positive class |
| `R0` | `E_SEED` | `Z_r(S)=exp(log2/15)`: residual `0`, every `(R_p)` with `C_p=0`, `D=log2>2/137` | abstract positive class |
| `E_SEED` | `R0` | disjoint sides `S_K=3^K`, `log I_N=1/16` for `N>=K+1`; `D_r(1)=0`, residual `1/16`, fails `(R_0)` once `3^K>17C_0` (minimal `K=3,5,7,16` for `C_0=1,10,100,10^6`) | abstract positive class |
| `RP_SUB4` + finite-box CB0 layer | `R0` | prime-coordinate model `q=5`, boxes `B={1,2,3,4,6,12,1012,2024}`: `D=0` on `B u 2B`, unit defect at `q^K`; `q^K>17C_0` minimal `K=2,4,5,11` | abstract positive class |
| `(H1)+(H2)_diag+BP_loc` | `E_SEED` | repaired earlier report non-flat pure-link separator `G` nonabelian, `d(G)<=3L0^4`, `|H|>z e^{2/2055}`, `D=15log(|H|/z)>2/137`; witnesses `S3,m=2`, `Q8/D8,m=3` | constrained pure-link class |
| `E+FVC+(H1)+RP+rank-one+BP_loc` | `H2_DIAG` | earlier report forward separator; exact `3/16` gap toy | constrained pure-link class |
| residual-only absolute log `b<=2` | critical summability | exponent `b-1<=1`; at `b=1` harmonic divergence | abstract positive class |
| restricted-flat cyclic phase | sharp boundary | `q=1/(e^{2/2055}-1) in (1027,1028)`; `D(1027)>2/137>D(1028)`; `C_1027` (M=1028) fails, `C_1028` (M=1029) holds | restricted-flat model |

For actual 4D SU(2) Wilson these are **not** counterexamples; they are sharp obstructions to proving the conclusions from the listed abstract hypotheses alone.

---

## 3. Two-box adjacent-step bridge theorem (`PROVED-CONDITIONAL`)

**Setting.** Fix `L>=2`, `gamma>0`, `x_k>0` with `x_k<=A_0 L^{-gamma k}` and `x_k->0`; fix physical box `l0>0`; let `G_r(S)=log Z_r(S)-F_r S^4` be canonical (`o(S^4)`). Let `W_{k+1,k}=B A_{k+1}^W-A_k^W` be the one-step coarsening discrepancy and assume the exact telescoping identity (earlier report §4; earlier report §3)
`rho_{N,K}(S)=G_N(S)-G_K(S)=sum_{k=K}^{N-1} [G_{k,W_{k+1,k}}(S)-G_k(S)]`.
Let `D_N(S)=16 log Z_N(S)-log Z_N(2S)=T G_N(S)`, so `D_N-D_K=T rho_{N,K}` and at `S=l0`
`D_N(l0)-D_K(l0)=16 rho_{N,K}(l0)-rho_{N,K}(2l0)`.

**Hypotheses.**
- `(AR_0^{2box})`: there is `C_adj<inf` such that for every `k>=1` and `S in {l0,2l0}`, `|G_{k,W_{k+1,k}}(S)-G_k(S)| <= C_adj x_k`.
- `(SEED-BOUND)`: there exists `K0` such that `|D_{K0}(l0)| + 17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma}) <= 2/137`. (In the intended use `(REF)` supplies the reference defect `D_{K0}(l0)` at one admissible box; if `(REF)` is read as `|D_k^{ref}(l0)|->0`, choose `K0` with `|D_{K0}^{ref}(l0)|<=1/137` and `17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma})<=1/137`.)

**Theorem (earlier report).**
1. For all `N>=K>=1` and `S in {l0,2l0}`, `|rho_{N,K}(S)| <= C_adj A_0 L^{-gamma K}/(1-L^{-gamma})`. If `x_K=A_0L^{-gamma K}`, this is `C_adj x_K/(1-L^{-gamma})`; in particular `(AR_0^{2box})` implies `(TRS_2)` on `{l0,2l0}` with `C=C_adj/(1-L^{-gamma})`.
2. For all `N>=K0`,
   `|D_N(l0)| <= |D_{K0}(l0)| + 17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma})`.
3. Under `(AR_0^{2box})` and `(SEED-BOUND)`, Smith's seed `E` holds at `l0`: `|D_N(l0)|<=2/137` for all `N>=K0`.

**Proof.**
(1) Summing the adjacent bounds over `k=K,...,N-1` and using `sum_{k=K}^{N-1} L^{-gamma k} <= L^{-gamma K}/(1-L^{-gamma})` gives `|rho|<=C_adj A_0 L^{-gamma K}/(1-L^{-gamma})` on both boxes.
(2) By the two-box identity and the triangle inequality,
`|D_N(l0)-D_{K0}(l0)| <= 16|rho_{N,K0}(l0)| + |rho_{N,K0}(2l0)| <= 17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma})`.
Add `|D_{K0}(l0)|` and apply (1)-(2). (3) is immediate from (2) and `2/137=1/137+1/137`. QED.

**Sharpness and exact constants.**
- `17` is the exact operator constant on the two-box sup norm: `|16a-b|<=17 max(|a|,|b|)` since `16+1=17`, attained at `(a,b)=(eps,-eps)`, where `|16eps+eps|=17eps`; minimality follows from `a=1,b=-1`.
- The geometric factor `1/(1-L^{-gamma})` is sharp for same-sign adjacent increments (one-sided geometric sum). At `L=3,gamma=4`: `1/(1-3^{-4})=81/80`, `17*81/80=1377/80`, and the two-box budget `x_{K0}` at `C_adj=A_0=1`, zero prefix is `(2/137)*(80/81)/17 = 160/188649`, with exact ordering `1/4097 < 160/188649 < 2/2329` (checks §S1).
- Explicit cutoff from `|D_{K0}|<=1/137` and tail `<=1/137`: `K0 >= ceil((1/gamma) log_L(17*137*C_adj A_0/(1-L^{-gamma})))`. At `L=3,gamma=4,C_adj=A_0=1`: `K0=2` (checked exact: tail at `K0=1` is `>1/137`, at `K0=2` is `<=1/137`).
- **Necessity of both hypotheses:** `(AR_0^{2box})` alone does not imply `E`: take `C_adj=0` (actual equals reference) and reference constant `G_r≡c` with `c=log2/15`; then `D_r≡15c=log2>2/137`, so `E` fails. Conversely `(REF)` on the reference sequence alone does not bound the actual coarsening sequence without response: add the canonical shift `c=log2/15` to actual `G_N` while reference has `D_k^{ref}=0`; then reference defect converges to `0` but actual `D_N≡log2>2/137`.
- **Strict weakness vs `(UPT)`/all-side `(R_0)`:** `(AR_0^{2box})` constrains only two fixed boxes at adjacent depths; `(UPT)` is a uniform all-torus KP representation for all `S,K,N`. `(AR_0^{2box})` does not imply all-side `(R_0)` and hence does not reach `R0` in the graph; it reaches `TRS2` and, with the seed bound, `E_SEED`.

---

## 4. Source-line erratum to earlier report Theorem 2 (`ERRATUM`)

**Locations.** earlier report `REPORT.md`, Theorem 2 proof lines 136-137: line 136 chooses `K_0` with `|D_{K_0}(l_0)|<=1/137` and `17 C_{0,adj} A_0 L^{-gamma K_0}/(1-L^{-gamma}) <= 1/137`; line 137 then claims `|D_N(l_0)-D_{K_0}(l_0)| = |T rho_{N,K_0}(l_0)| <= 17 C_0 A_0 L^{-gamma K_0} <= 1/137`.

**Defect.** By the theorem's own definition (earlier report line 135), `C_0 = C_{0,adj} A_0/(1-L^{-gamma})`, and `(R_0)` with this constant reads `|rho_{N,K_0}(S)| <= C_0 L^{-gamma K_0}` for all `S`. Therefore `|T rho(l_0)| <= 17 C_0 L^{-gamma K_0}` - no second factor `A_0`. The displayed `17 C_0 A_0 L^{-gamma K_0}` is `A_0` times the correct bound and is not implied by `(AR_0)` unless `x_k` is rescaled differently.

**Fix.** Replace line 137 by `<= 17 C_0 L^{-gamma K_0} <= 1/137` (which follows directly from line 136). The theorem and all downstream conclusions stand.

**Exact effect check (`checks.py` §S1).** For `L=3,gamma=4,A_0=100,C_{0,adj}=1`, line 136 gives `K_0=3` (tail `1721.25/531441 <= 1/137`). The literal line-137 extra `A_0` gives `172125/531441 > 1/137` and fails at `K_0=3`, requiring `K_0=4`; the corrected line 137 holds at `K_0=3`. Thus the typo affects the explicit cutoff by `ceil((1/gamma)log_L A_0)` in the worst case, never the existence statement.

---

## 5. Reproducibility and check summary

`the working archive report/checks.py` is pure Python 3 stdlib (`fractions`, `decimal`), deterministic, reads no files; `checks.log` records **199 PASS / 0 FAIL** (exit 0):

- **S1 constants:** q=2/q=3 power inverse/forward tables and round trips; `zeta(2..4)` and `zeta/16` brackets; `log2` bracket; `Delta=1-log cosh1` exact rational bracket; CB1 budget fractions `1/16781312`, `4093/274945015808`; transfer windows and `59/40<3/2`; critical geometric sums; `log_2 3` rational interval; phase boundary `1027/1028` with excess/deficit bounds; two-box constant `17`/`2/2329`; new bridge constants `81/80`, `1377/80`, `160/188649`; earlier report line-137 erratum arithmetic.
- **S2 towers/separators/models:** positive non-uniformity tower identities `K=1..6` and `rho_0/S_K^4=1/16`; violation ratios; `p0=0` bump tower exact; harmonic `H_{2^n}>=1+n/2`; coexistence `C_p^min` table; prime-coordinate `(CB0)` model and minimal `K`; disjoint `3^K` `E-/>R0` profile; non-flat separator witnesses `S3,m=2`, `Q8/D8,m=3`; residual-only log threshold `b>2`; absolute-log critical factor interval.
- **S3 DAG:** 60-node hypergraph SCC decomposition (exactly two conversion pairs), acyclic condensation, positive and negative reachability queries, mass-gap routeI non-edge closures, edge-label presence, recorded refutations not present as producer edges.
- **S4 metadata:** exact arithmetic of `2/137`, `17/15`, `2/2055`, `log2/15>2/2055`.

---

## 6. Final label ledger and remaining OPEN items

| Item | Label | Evidence |
|---|---|---|
| Two-wall consumer hypergraph, SCCs, reachability/non-reachability, mass-gap routeI non-edge | `PROVED` (graph algebra; edges conditional) | §2; checks S3 |
| Bridge edge table B1-B14 + new B17/B17a/B17b with exact constants and missing hypotheses | `PROVED` algebra / `PROVED-CONDITIONAL` edges | §2; checks S1-S3 |
| Two-box adjacent-step bridge `(REF)+(AR_0^{2box}) => E` | `PROVED-CONDITIONAL` | §3; checks S1 |
| Source-line erratum earlier report Thm 2 line 137 | `ERRATUM` (conclusions survive) | §4; checks S1 |
| Separations `RP_SUB4=/>R0`, `R0=/>E`, `E=/>R0`, finite-box `(CB0)=/>R0`, residual-only `b<=2`, non-flat separator, phase boundary | `COUNTEREXAMPLE` abstract/model / `PROVED` model | §2.4; checks S1-S2 |
| Actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `(R_0)`, `E`, `D_inf<2/137`, mass-gap routeI inputs, mass gap | **`OPEN`** | throughout |

**Remaining OPEN roots named:** `(AR_0^{2box})` or `(UPT)` for actual Wilson; reference defect bound / `(REF)`; actual `(R_p^D)` `p<4` or absolute-log `(L_b^D)` `b>1`; `D_inf(l0)<2/137`; `(CB0)` terminal landing; `(CB1)` budget/reference action; `I2`, `Ward/F3`, `OS`; all three mass-gap routeI bridge lemmas WII-1..3; and the independent `CONTINUUM_GAP` conjunct for `YM_CLAY`.

*End of earlier report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
