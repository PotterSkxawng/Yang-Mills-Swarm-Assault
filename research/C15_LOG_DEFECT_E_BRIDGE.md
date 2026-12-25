# Log-Defect-to-E Bridge, Sharp CB1 Margin Allocation, and Two-Wall Consumer Graph v2

## Integrator card

- **Exact claims and labels:**
  1. **Log-defect quantitative E bridge (Theorem L-E, `PROVED-CONDITIONAL`, exact bridge algebra).** Under the absolute-log defect bound `(L_b^D)` for some `b>0` (the minimal actual-Wilson target is `b>1`), with `w_b(S)=S^4/[log_2(2S)]^b`, constant `C_D`, rate `x_k=L^{-gamma k}`, every fixed-box limit `D_inf(S)=lim_{N->inf}D_N(S)` exists and `|D_N(S)-D_inf(S)|<=C_D w_b(S) x_N` for all `N>=1`, `S>=1`. With the two-sided seed margin `|D_inf(l0)|<2/137` and `eps=2/137-|D_inf(l0)|>0`, every integer `K0 >= (1/gamma) log_L(C_D w_b(l0)/eps)` gives `|D_N(l0)|<=2/137` for all `N>=K0`, i.e. Smith's seed `E`. Fixed-reference form: `|D_N(l0)|<=|D_K0(l0)|+C_D w_b(l0)x_K0`, so `|D_K0(l0)|+C_D w_b(l0)x_K0<=2/137` implies `E`. The bound is sharp (`D_r(l0)=D_inf+C_D w_b(l0)x_r`), and `(R_p^D)`/`(R_p)` imply `(L_b^D)` with exact constant `c_p^*(b)C_p^D` or `(16+2^p)c_p^*(b)C_p`, so L-E subsumes the power-weight E handoff with equal or smaller cutoff.
  2. **CB1 margin-allocation refinement and stale-edge erratum (`PROVED` corollary of the sharp X-form feasibility region; `COUNTEREXAMPLE` to the old bare-budget edge).** For terminal margin `X_c<=x-delta`, budget `C>=0`, and `x=1/8192`, the one-box guarantee holds iff `delta>x` (vacuous) or `0<=delta<=x` and `2delta-C>=eps_c`, `eps_c=log(1+(e^x-1)^2)`. Equivalently `delta >= (C+eps_c)/2`; the minimum total reserve `delta+C` is `eps_c/2`, attained uniquely at `(delta,C)=(eps_c/2,0)`, four times smaller than the symmetric reserve `2eps_c`. The previously used premise `C<1/4097` alone is insufficient: the certified rational witness `eps_*=C=1/10^9<eps_c`, `X_c<=x-eps_*` satisfies the old budget and `C<1/4097`, yet `theta+C=2x-1/10^9>g(x)=2x-eps_c`, so a compatible final spectrum has `X_f>x`. The consumer graph therefore removes the old bare-budget edge and replaces it by `psi`-form or X-form sharp margin -> one-box trace `X_f<=1/8192` -> terminal-landing `E`.
  3. **Two-wall consumer hypergraph v2 (`PROVED` graph algebra; edges conditional, 68 nodes, 45 edges).** SCC condensation is acyclic with exactly the two residual/defect conversion pairs `{R0,R0D}` and `{RP_SUB4,RPD_SUB4}`. The minimal target `(L_b^D)` now reaches `E` directly with `|D_inf|<2/137`, and reaches neither `E` nor `(R_0)` alone. C15 outputs still reach no block-averaging Wall-II input (`H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP`), no orthogonal branch (`O4C, C2_INF, L10, SI_PLUS, I1, WARD, OS`), and never the Clay target without an independent continuum-gap input. Three missing bridge lemmas WII-1..WII-3 remain `OPEN`.
  4. **New route separations (`PROVED` exact countermodels).** `TRS2 =/> AR0_2BOX` (alternating adjacent increments `(-1)^k` on boxes `1,2`: cumulative two-box response bounded by `2`, adjacent bound requires `C_adj>=2^k -> infinity`); `AR0_2BOX =/> REF` (constant shift `c=1/10`, zero increments, `D=3/2` not `0`); `(L_b^D) =/> E` (same shift with `C_D=0`); `GAP_ONLY =/> ONEBOX_X` (gap-1 family `M_T=floor((e^x-1)e^T)+1`; certified at `T=10`); Smith's displayed volume-exponential bound does not reach either `(R_p)`(`p<4`) or `(L_b^D)` on growing boxes.
  5. **Inherited-constant errata (`ERRATUM`, exact).** The displayed closed form `max(1, 2^q e^{-b}[b/(q ln2)]^b)` for `c_p^*(b)` in the minimal-target reduction is false when `b<q ln2` (it returns `2.12295` for `p=0,b=1` while the true value used in the same report's sample is `1.0`). Correct form: `c_p^*(b)=1` for `b<=q ln2=(4-p)ln2`, and `2^q e^{-b}[b/(q ln2)]^b` for `b>q ln2`; the proof and sample values use the correct branch. Two printed 15-digit sample brackets (`c_3^*(1)`, `c_0^*(3)`) also miss the exact values at the 15th decimal (precision-only).
- **Scope:** every positive theorem is exact operator/sequence algebra, conditional consumer algebra, or an explicit statement in the abstract positive-partition/positive-transfer class. **No actual 4D SU(2) Wilson `(R_p)`, `(L_b^D)`, `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, `E`, H2 input, mass gap, or Clay statement is proved or refuted.** All actual-Wilson inputs remain `OPEN`.
- **Constants certified:** `16+2^p = 17,18,20,24,32`; `1/(16-2^p) = 1/15,1/14,1/12,1/8`; `17/15`; `2/137`; `2/2055`; `2/2329`; `1/4097`; `1/8192`; `1/16781312`; `x=1/8192`; `eps_c in (1/67108865, ub)` with exact `ub=((1/8192)+(2/3)(1/8192)^2)^2 ~=1.4902e-8`, and high-precision `eps_c=1.4902980201734588...e-8`; `g(x)=2x-eps_c=2.4412572201979827...e-4`; slack `g(x)-1/4097=4.46871162...e-8`; `eps_c/2=7.451490100867...e-9`; `K0=4` with `2^57<137^10<=2^76`; `w_2(1)=1`; `3/2>2/137`; `3/137>2/137`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, reads no files; **143 PASS / 0 FAIL**).
- **One-line public summary:** The weakest subquartic/log-defect target now feeds Smith's seed directly with an exact cutoff, the CB1 one-box threshold is sharpened to an exact margin-budget tradeoff with a certified failure of the old bare-budget edge, and all accepted C15 results are mapped into a machine-checked two-wall consumer graph with new route separations and inherited-constant errata.
- **Opening exploited:** accepted report C15 results absent from the earlier seed-level consumer map: the target reduction `T_L1 <=> (L_b^D) b>1` and sharp power-to-log constant; the all-subexponential Smith obstruction and weight ceiling; the sharp quotient inverse/multi-ray classification; the coexistence weight `w(2^j3^k)=3^{4k}8^j` (`K(w)=1/8`) and weight-adapted tower criterion; the sharp CB1 `psi`-form threshold `theta+C<=g(x)=2x-eps_c` and X-form feasibility region `2delta-C>=eps_c`; the two-box adjacent-step bridge and corrected two-sided E cutoff; the errata and overclaim ledger.
- **Ledger item moved:** **C15-L8** (bridge to C01/C03/E and actual-Wilson instantiation): new minimal-target direct E bridge with exact cutoff and sharpness, corrected CB1 consumer edge with certified rational counterexample and margin allocation, full consumer graph v2, and route separations. Supporting locks/errata for C15-L1 (minimal-target constant and Smith no-edge), C15-L2 (CB1/E cutoff), C15-L4 (weight/coexistence constants), C15-L5 (CB1 sharp boundary), C15-L7 (separations). Actual-Wilson status unchanged: `OPEN`.

---

## 1. Opening -> result -> ledger change

The previous consumer map was built from the report seed corpus: operator constants, power/log envelopes, towers, the two-box identity, and first bridge edges. report then changed the consumer interface in five ways that were not in one typed map:

1. The actual-Wilson subquartic-or-log target was reduced to the weaker **minimal** target `(L_b^D)` for some `b>1`, with exact conversion `(R_p^D)=>(L_b^D)`; no consumer had written the quantitative E handoff directly from `(L_b^D)`.
2. The CB1 one-box threshold was sharpened to `theta+C<=g(x)=2x-eps_c` (`psi`-form) and `2delta-C>=eps_c` (X-form); the old bare-budget condition `<1/4097` was shown insufficient, so the old consumer edge `CB1+budget<1/4097+logsum -> E` is stale as a theorem.
3. The Smith estimate was proved to beat every subexponential weight on growing boxes, and the sharp weight ceiling was established; these are obstruction/non-edge facts for the graph, not producer edges.
4. Coexistence towers gained an admissible uniformizing weight (`K=1/8`) and an exact weight criterion; the two-state pressure and tower-realization errata were certified.
5. The two-box adjacent bridge and the two-sided E cutoff were established.

**Opening:** report accepted results listed above. **Result:** Theorem L-E (new minimal-target E bridge), the CB1 margin-allocation theorem and certified stale-edge witness, DAG v2, route-separation countermodels, and inherited-constant errata. **Ledger change:** C15-L8 moves from the seed-level graph to an accepted report-complete consumer graph plus new direct log-defect E bridge; actual-Wilson leaves remain `OPEN`.

---

## 2. Theorem L-E - minimal-target log-defect-to-E bridge (`PROVED-CONDITIONAL`)

### 2.1 Setting

Fix `L>=2`, `gamma>0`, `x_k:=L^{-gamma k}->0`, a doubling-closed side class `S` containing a fixed physical box `l0>=1`, and `w_b(S):=S^4/[log_2(2S)]^b` for `S>=1`. For each depth `r` and side `S`, `Z_r(S)>0`, `F_r=lim_{S->inf}S^{-4}log Z_r(S)`, `G_r(S)=log Z_r(S)-F_r S^4=o(S^4)`, `D_r(S)=16 log Z_r(S)-log Z_r(2S)`.

- `(L_b^D)`: there is `C_D<inf` such that `|D_N(S)-D_K(S)|<=C_D w_b(S)x_K` for all `N>=K>=1`, `S in S`.

### 2.2 Theorem

> **Theorem L-E.** Assume `(L_b^D)` for some `b>0`.
> 1. For every fixed `S in S`, `D_N(S)` converges to a finite `D_inf(S)` as `N->inf`, and
>    `|D_N(S)-D_inf(S)| <= C_D w_b(S) x_N` for all `N>=1`.
> 2. If `|D_inf(l0)|<2/137`, put `eps:=2/137-|D_inf(l0)|>0`. Then every integer `K0` satisfying `C_D w_b(l0) x_{K0}<=eps`, e.g. `K0=ceil((1/gamma)log_L(C_D w_b(l0)/eps))`, gives `|D_N(l0)|<=2/137` for all `N>=K0`; hence seed `E`.
> 3. For any fixed `K0`, `|D_N(l0)|<=|D_{K0}(l0)|+C_D w_b(l0)x_{K0}` for all `N>=K0`. In particular `|D_{K0}(l0)|+C_D w_b(l0)x_{K0}<=2/137` implies `E`.

**Proof.** (1) For `N'>=N`, apply `(L_b^D)` with `K=N`: `|D_{N'}(S)-D_N(S)|<=C_D w_b(S)x_N`. Since `x_N->0`, `D_N(S)` is Cauchy. Let `N'->inf` (the bound is independent of `N'`) to obtain the limit bound. (2) For `N>=K0`, `x_N<=x_{K0}`, so `|D_N(l0)|<=|D_inf(l0)|+C_D w_b(l0)x_N<=|D_inf(l0)|+C_D w_b(l0)x_{K0}<=|D_inf(l0)|+eps=2/137`. (3) Apply `(L_b^D)` with `K=K0` and triangle inequality. `QED`

### 2.3 Sharpness and necessity

- **Sharp coefficient/cutoff.** Take a positive canonical family supported on `{l0}` with `D_r(l0)=D_inf+C_D w_b(l0)x_r`, `D_r(S)=0` elsewhere (e.g. `log Z_r(l0)=D_r(l0)/16`, `log Z_r=0` on every other side; finite support in `S` at each `r`, `F_r=0`). Then `|D_N-D_K|=C_D w_b(l0)(x_N-x_K)<=C_D w_b(l0)x_K` for `N>=K`, so `(L_b^D)` holds, and equality in (1) is attained. If `D_inf=2/137-eps` with sign aligned, `|D_K|>2/137` exactly while `C_D w_b(l0)x_K>eps`, so the cutoff is sharp.
- **Two-sided margin is necessary.** The constant family `log Z_r(S)=-3/2055` has `F_r=0`, `G_r=-3/2055` canonical, `C_D=0` so `(L_b^D)` holds for every `b>0`, `D_inf=-3/137<2/137`, yet `|D_N|=3/137>2/137`; one-sided `D_inf<2/137` is insufficient (same witness as the negative mirror `-1/15` gives `D=-1`).
- **`(L_b^D)` alone is insufficient.** The constant family `log Z_r(S)=1/10` has `C_D=0`, `D=15/10=3/2>2/137`, so `E` fails while `(L_b^D)` holds for all `b>0`. In particular `(L_b^D)` does not imply `(R_0)`, `E`, or any seed bound.
- **Exact subsumption of the power route.** With `q=4-p`, `(R_p^D)` implies `(L_b^D)` with constant `C_D<=C_p^D c_p^*(b)`, and `(R_p)` implies it with `(16+2^p)c_p^*(b)C_p`, where the correct sharp conversion constant is the piecewise function
  `c_p^*(b)=1` if `b<=(4-p)ln2`, and `c_p^*(b)=2^{4-p}e^{-b}[b/((4-p)ln2)]^b` if `b>(4-p)ln2`.
  Hence `C_D w_b(l0)<=C_p^D l0^p` (resp. `(16+2^p)C_p l0^p`), so Theorem L-E uses a cutoff `K0` no larger than the power-weight Card E-1 cutoff. For `(R_p)` with `p<4`, `(L_b^D)` holds for every `b>1` with this constant; the log route is therefore the minimal-target version of the same handoff.

### 2.4 Certified instance

`l0=1`, `b=2`, `C_D=1`, `L=2`, `gamma=19/10`, `|D_inf(1)|<=1/137`: `w_2(1)=1/[log_2 2]^2=1`, `eps>=1/137`, and `x_K=2^{-19K/10}<=1/137` first holds at `K0=4`, certified exactly by `2^57<137^10<=2^76` (and `137^5<=2^38`). This matches the earlier power-weight cutoff certificate and shows the log route is operational.

---

## 3. Sharp CB1 margin allocation and stale-edge erratum

### 3.1 Sharp consumer form (`PROVED`, direct from the sharp CB1 boundary report Theorems 1-2)

Let `x=1/8192`, `eps_c=log(1+(e^x-1)^2)`, `g(x)=2x-eps_c`. `eps_c` satisfies the exact rational bracket `1/67108865 < eps_c < ((1/8192)+(2/3)(1/8192)^2)^2 < 1.491e-8` (from `log(1+t)>=t/(1+t)` and `e^x-1<x+(2/3)x^2`), and high-precision `eps_c=1.4902980201734588...e-8`. The terminal one-box guarantee `X_f<=x` holds under:
- `psi`-form: `psi_c+C<=g(x)=2x-eps_c` (sharp iff);
- X-form: for `X_c<=x-delta`, `C>=0`: either `delta>x` (vacuous) or `0<=delta<=x` and `2delta-C>=eps_c` (sharp iff).

**Margin-allocation corollary (new consumer form).** For fixed budget `C>=0`,
`delta_min(C)=(C+eps_c)/2`, and the minimum total reserve is
`min_{delta,C>=0}{delta+C : 2delta-C>=eps_c} = eps_c/2`, attained only at `(delta,C)=(eps_c/2,0)`.
Proof: `2(delta+C)=(2delta-C)+3C>=eps_c`, with equality at `C=0`. Compared with the symmetric reserve `delta=C=eps_c` (total `2eps_c`), the optimal split saves a factor exactly `4`; at `delta=x` the admissible budget is `C_max=g(x)=1/4096-eps_c`.

### 3.2 Certified failure of the old bare-budget edge (`COUNTEREXAMPLE`)

Take `eps_*=C=1/10^9`. Then `C=1/10^9<1/4097` and `eps_*<1/67108865<eps_c`. Set `X_c<=x-eps_*`; then `psi_c<=2X_c<=2x-2eps_*`, so `theta=2x-2eps_*`, and `theta+C=2x-eps_*>2x-eps_c=g(x)` because the exact rational inequality `eps_c>1/67108865>1/10^9` holds. By the sharp `psi`-form necessity (rank-one/many-tiny realization of any admissible `psi` value), there is a compatible positive final spectrum with `X_f>x` while the old budget `C<1/4097` holds. Thus the old edge `CB1 + summed budget<1/4097 -> one-box trace` is false as a theorem; it must be replaced by the sharp `psi`-form or X-form condition (with the explicit margin reserve), and then followed by the terminal-landing hypothesis before concluding `E`.

A concrete boundary witness with rational spectrum is `y=1/8190` (`X=log(1+y)in(1.22092668e-4,1.22092669e-4)>x`, `psi=g(X)<1/4000`); combined with `theta=1/20000`, `C=1/5000<1/4097`, one has `theta+C=1/4000>g(x)`. The certified witness used in `checks.py` is the exact symmetric `eps_*=10^{-9}` instance above.

---

## 4. Two-wall consumer hypergraph v2

The graph is stored as hyperedges `(premises -> conclusion)` in `checks.py` §S3. It has 68 nodes, 45 hyperedges, and conjunction semantics (all premises required). SCC decomposition gives exactly two nontrivial SCCs, `{R0,R0D}` and `{RP_SUB4,RPD_SUB4}`, both residual/defect conversion pairs; the condensation is acyclic (66 components checked).

### 4.1 Wall-I / existence edges (new since the seed map in bold)

| Edge | Premises | Conclusion | Exact constant / quantifier | Missing actual-Wilson input |
|---|---|---|---|---|
| B2/B3 | `(R_p^D)`/`(R_p)`, `p<4` | `(R_p)`/`(R_p^D)` | `1/(16-2^p)` / `16+2^p`; p=0 `1/15`, `17`, round trip `17/15` | defect/residual bound open |
| **the target-reduction report** | `(R_p)` or `(R_p^D)`, `p<4` | `(L_b^D)`, `b>1` | `(16+2^p)c_p^*(b)` / `c_p^*(b)` (piecewise) | subquartic bound open |
| B7 | `(R_p^D)` + `|D_inf(l0)|<2/137` | `E` | `K0=ceil((1/gamma)log_L(C_p^D l0^p/eps))` | `(R_p^D)` and limit margin open |
| **L-E** | `(L_b^D)` + `|D_inf(l0)|<2/137` | `E` | `K0=ceil((1/gamma)log_L(C_D w_b(l0)/eps))`; fixed-K form `|D_K0|+C_D w_b(l0)x_K0<=2/137` | `(L_b^D)` and limit margin open |
| B4/B13 | `(L_b^D)`, `b>1` | residual `(L_{b-1})`; critical-box `LOGSUM` | `zeta(b)/16`; `C_D(4/(gamma log2 L))^b zeta(b)` | does not reach `E` alone |
| B5/B6 | `(R_p)`/`(R_p^D)` all sides | all-box propagation; pressure/all-box limit | `C_p S^p x_N`; `(16+2^p)C_p`; explicit pressure error | `(R_p)` open; scalar trace limit open |
| B8 | `(UPT)` | `(R_0)`, `E`, `(REF)`, `(AR_0)`, `(AR_0^{2box})`, `(TRS_2)` | `C_0=C_poly A_0`; direct `E`: `C M_0^3 exp(-c a M_0)`; `C_adj=C_poly A_0`; `C_adj/(1-L^{-gamma})` | `(UPT)` open |
| B10 | `(R_p)`/`(R_p^D)` all sides | `B_TUN` | `s_max(p)=1+gamma/p`, `s_max(0)=inf` | open; needs independent seed |
| Adjacent | `(REF)+(AR_0)` or `(REF)+(AR_0^{2box})` | `E` | `17C_0 L^{-gamma K0}` (corrected) or `17 C_adj A_0 L^{-gamma K0}/(1-L^{-gamma})`; at L=3,gamma=4: `1377/80`, budget `160/188649` | `REF` and adjacent response open |
| TRS2 | `(TRS_2)+(SEED_REF)` | `E` | `17`; `|D_{K0}|+17Cx_{K0}<=2/137` | two-box response and seed value open |
| **CB1-sharp** | `CB1+(psi_STAR or XFORM_MARGIN)` | `ONEBOX_X` (`X_f<=1/8192`) | `theta+C<=g(x)` or `2delta-C>=eps_c`; margin split `delta>=(C+eps_c)/2`, min total `eps_c/2` | sharp CB1 data and reference action open |
| **CB0-landing** | `ONEBOX_X + CB0_LANDING` | `E` | `X<=1/8192` + controlled two-box block-spin propagation | terminal landing open |
| B14 | `E+I2+WARD+OS` | `E1_SCALAR -> WIGHTMAN` | conditional OS route | all inputs open |

The old producer edge `CB1 + CB1_BUDGET(<1/4097) + LOGSUM -> E` is removed from the graph and recorded in the refutation table with the certified `eps_*=1e-9` witness. `LOGSUM` remains a critical-box summability output and does not reach `E` without a seed-limit or terminal-landing input.

### 4.2 Machine-checked reachability / non-reachability

- `UPT` reaches `E_SEED, R0, B_TUN, ALLBOX_PROP, AR0_2BOX, TRS2, REF`.
- `(L_b^D)+D_INF_LT` reaches `QUANT_E_LOG` and `E_SEED`; `(R_p^D)+D_INF_LT` reaches `QUANT_E` and `E_SEED`; `(R_p)+D_INF_LT` and `(R_0)+D_INF_LT` also reach `E_SEED` through `(L_b^D)`.
- `(L_b^D)` alone reaches `LOGRES_B1` and `LOGSUM` but **not** `E_SEED`, `(R_0)`, or `(R_p)`.
- `CB0` reaches `E_SEED` and `ONEBOX_X`. `CB1+psi_STAR` reaches `ONEBOX_X` but not `E_SEED`; adding `CB0_LANDING` reaches `E_SEED`. `CB1+old budget+LOGSUM`, `CB1` alone, and `GAP_ONLY` reach neither `ONEBOX_X` nor `E_SEED`.
- `AR0_2BOX` alone does not reach `E_SEED`/`R0`; `+REF` reaches `E_SEED` but not `R0`. `TRS2` alone does not reach `E_SEED`, and `TRS2` does not reach `AR0` or `AR0_2BOX`; `TRS2+SEED_REF` reaches `E_SEED`.
- `(R_0)` alone, `(R_p)` alone, `(R_p^D)` alone do not reach `E_SEED`; `(R_p)` alone does not reach `(R_0)`.
- `SMITH_OBSTR` reaches none of `(R_p)`, `(L_b^D)`, `E_SEED`; `EXACT_1028` reaches none of `E_SEED`, `(R_0)`, `(R_p)`.
- **Wall-II non-edge:** the closure of all C15 outputs contains none of `H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP`. Wall-II inputs reach none of `E_SEED, R0, RP_SUB4`. Wall-II + `WIGHTMAN` reaches `YM_CLAY`; `WIGHTMAN` alone does not. C15 outputs reach none of `O4C, C2_INF, L10, SI_PLUS, I1, WARD, OS`, and never `WIGHTMAN` without `I2, WARD, OS` or `YM_CLAY` without `CONTINUUM_GAP`.
- **Missing bridge lemmas (all `OPEN`):** WII-1 terminal KP class -> uniform coarse-block SDPI/H2 constants; WII-2 scalar dilation defect -> trace/FVC budget; WII-3 defect/tower bounds -> `BP_LOC` or coherence/fibre margin.

### 4.3 Obstruction / separation ledger (not producer edges)

| Hypotheses | Refuted conclusion | Witness / label | Scope |
|---|---|---|---|
| `(L_b^D)` (`b>1`) | `E` | constant shift `log Z_r≡1/10`: `C_D=0`, `D=3/2>2/137` | abstract positive class |
| `(L_b^D)` + one-sided `D_inf<2/137` | `E` | `log Z_r≡-3/2055`: `D=-3/137`, `|D|=3/137` | abstract positive class |
| `(L_b^D)` (`b>1`) | `(R_0)` / `(R_p)` | same constant shift has `C_D=0`, no bounded response | abstract positive class |
| `TRS2` | `AR0_2BOX` | alternating increments `(-1)^k` on boxes `1,2`: response `<=2`, adjacent `C_adj>=2^k` | abstract positive class / adjacent-increment model |
| `AR0_2BOX` | `REF` | constant shift `c=1/10`, zero increments, `D=3/2` | abstract positive class |
| `CB1 + budget<1/4097` | one-box `X_f<=1/8192` | `eps_*=C=10^{-9}<eps_c`; `theta+C=2x-10^{-9}>g(x)` | abstract positive-transfer class |
| gap `>=1` alone | one-box `X_T<=x` | `M_T=floor((e^x-1)e^T)+1`; certified at `T=10` | abstract positive-transfer class |
| Smith displayed `C_B` | `(R_p)` `p<4` or `(L_b^D)` `b>1` on growing boxes | `32 E_* S^4` dominates all subexponential weights; at `S_K=3^K`, `32*81^K-K>0` | estimate-level obstruction, not a Wilson refutation |
| `(R_p)` all `p<4` | `(R_0)` | `p=0` endpoint tower `S_s=3^{s^2}`, `x_s=3^{-s}` | abstract positive class |
| finite-box `(CB0)` data | `(R_0)` | prime-coordinate model; `D=0` on listed boxes, defect `1` at `q^K` | abstract positive class |
| `(H1)+(H2)_diag+BP_loc` | `E` | repaired non-flat pure-link separator | constrained pure-link class |
| `(UCA)` literal separate bounds | `E` | `256 log(1.01)>2/137` | abstract/model |

For actual 4D SU(2) Wilson these are obstructions to proving conclusions from the listed abstract hypotheses, not Wilson counterexamples.

---

## 5. Route-separation countermodels and constants

1. **`TRS2 =/> AR0_2BOX`.** Take `l0=1`, side `S={1,2}` (closed under doubling in the model), `x_k=2^{-k}`, `G_r(1)=G_r(2)=sum_{k=1}^{r-1}(-1)^k in {0,-1}`, and `G_r(S)=0` elsewhere; `F_r=0`, `Z_r=e^{G_r}>0`, finite support in `S` so `G_r=o(S^4)`. For `K0=1`, `|G_N(S)-G_{K0}(S)|<=1<=2x_1=1` for all `N>=1`, so the two-box terminal response `(TRS_2)` holds with `C=2`. The adjacent increments are `delta_k=G_{k+1}-G_k=(-1)^k` with `|delta_k|=1`, while `C_adj x_k=C_adj 2^{-k}->0`; no finite `C_adj` bounds all `k`, so `(AR_0^{2box})` fails.
2. **`AR0_2BOX =/> REF`.** Same two boxes with `G_r≡1/10` on `{1,2}` and `0` elsewhere: adjacent discrepancies vanish (`C_adj=0`), but `D_r(1)=15/10=3/2`, so `|D_r(l0)|` does not tend to `0`. The same model shows `(L_b^D)` with `C_D=0` and `|D_inf(1)|=3/2`.
3. **Gap-only counterexample.** For `b=1,T=10`, `M_T=floor((e^x-1)e^{10})+1>=3` (since `e^{10}>(27/10)^{10}>2/x`). With `e<(49/18)` certified by an exact Taylor bound, `3e^{-10}=3(18/49)^{10}>x+x^2>e^x-1`, so `X(10)=log(1+M_Te^{-10})>x`. Gap alone is not a bridge; a spectral-tail/multiplicity bound is required.
4. **Exact constants locked:** `2/137`; `2/2055`; `2/2329`; `1/4097`; `160/188649`; `1377/80`; `1/16781312`; `4093/274945015808`; `eps_c` bracket and values; `g(x)`, slack, `eps_c/2`; `K0=4`; `3/2>2/137`; `3/137>2/137`.

---

## 6. Inherited-constant errata

| ID | Statement | Correction | Label | Evidence |
|---|---|---|---|---|
| E1 | Closed form `c_p^*(b)=max(1, 2^q e^{-b}[b/(q ln2)]^b)` with `q=4-p` in the subquartic-to-log reduction | For `b<=q ln2` the maximum of `S^{p-4}[log_2(2S)]^b` on `S>=1` is `1`; the second branch applies only for `b>q ln2`. The displayed `max` returns `2.12295` at `(p,b)=(0,1)` while the same report's sample correctly states `c_0^*(1)=1`. Correct piecewise formula used in Theorem L-E; proof and `(R_p)=>(L_b^D)` route remain valid (the max form is a valid but non-sharp upper bound when `b<q ln2`). | `ERRATUM` (formula); route survives | exact Decimal check; `c_0(1)=1`, candidates `2.12295,1.41530,1.12673` for `(0,1),(1,1),(0,2)` |
| E2 | Printed brackets `c_3^*(1) in [1.061475690846086,1.061475690846087]` and `c_0^*(3) in [1.009122626436235,1.009122626436236]` | Exact values are `1.06147569084608598...` and `1.00912262643623490...`, below the stated lower endpoints at the 15th decimal. Correct brackets: `(1.061475690846085,1.061475690846086)` and `(1.009122626436234,1.009122626436235)`. | `ERRATUM` (precision only) | Decimal 70-digit evaluation in `checks.py` §S0 |
| E3 | Old consumer edge `CB1 + budget<1/4097 -> one-box trace -> E` | Bare budget `<1/4097` is insufficient for symmetric terminal margin `eps_*<eps_c`; use sharp `psi`-form `theta+C<=g(x)` or X-form `2delta-C>=eps_c`, then terminal landing. | `COUNTEREXAMPLE` (abstract positive-transfer) + graph edge correction | exact rational `eps_*=10^{-9}` witness; `eps_c>1/67108865>10^{-9}` |

---

## 7. Reproducibility and check summary

`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`, `collections`), deterministic, reads no files. Run from this report's directory:

```sh
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY: PASS=143 FAIL=0
```

Sections: **S0** inherited constants, exact rational CB1 brackets, high-precision brackets, true `c_p^*(b)` formula and erratum witnesses; **S1** Theorem L-E cutoff certificate `2^57<137^10<=2^76`, exact abstract extremal model verifying `(L_b^D)` and sharp cutoff, constant-shift and one-sided witnesses, subsumption checks; **S2** CB1 margin allocation identities and exact rational old-budget counterexample; **S3** 68-node hypergraph v2 SCC/condensation/reachability/non-reachability and refutation table; **S4** `TRS2=/>AR0_2BOX` alternating model, `AR0_2BOX=/>REF`, certified gap-only counterexample via rational `e` bounds, Smith/weight-ceiling/coexistence/phase-boundary arithmetic; **S5** final metadata constants. Finite rational checks certify stated algebra and finite inequalities, not analytic actual-Wilson estimates.

---

## 8. Final label ledger and remaining OPEN items

| Item | Label | Evidence |
|---|---|---|
| Theorem L-E `(L_b^D)+|D_inf|<2/137 => E`, cutoff `K0`, fixed-K form, sharpness | `PROVED-CONDITIONAL` | §2; checks S1 |
| Subsumption of power Card E-1 by L-E | `PROVED` | §2.3; checks S0-S1 |
| CB1 margin allocation `delta>=(C+eps_c)/2`, min total `eps_c/2` | `PROVED` (from the sharp CB1 boundary report Thm 2) | §3.1; checks S2 |
| Old bare-budget CB1 edge failure | `COUNTEREXAMPLE` abstract positive-transfer | §3.2; checks S2 |
| Consumer hypergraph v2, SCCs, reachability, Wall-II/orthogonal non-edges | `PROVED` graph algebra; edges conditional | §4; checks S3 |
| Route separations `TRS2=/>AR0_2BOX`, `AR0_2BOX=/>REF`, `(L_b^D)=/>E`, gap-only, Smith no-edge | `COUNTEREXAMPLE` abstract / `PROVED` obstruction | §4.3, §5; checks S3-S4 |
| Inherited `c_p^*(b)` formula erratum and precision slips | `ERRATUM` | §6; checks S0 |
| Actual 4D SU(2) Wilson `(R_p)` (`p<4`), `(L_b^D)` (`b>1`), `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, `(R_0)`, `D_inf<2/137`, `E`, Wall-II inputs, mass gap, Clay | **`OPEN`** | throughout |

**Remaining OPEN roots named:** actual-Wilson `(L_b^D)` for some `b>1` (the minimal target) or `(R_p)` for some `p<4`; actual two-sided `|D_inf(l0)|<2/137`; actual `(UPT)` or terminal `(CB0)` landing; sharp CB1 data with exact non-Wilson reference and summed budget satisfying `theta+C<=g(x)`; `(TRS_2)` and seed value; `I2`, `Ward/F3`, `OS`; WII-1..WII-3; and the independent continuum-gap input for the Clay conjunction.

*End of report.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
