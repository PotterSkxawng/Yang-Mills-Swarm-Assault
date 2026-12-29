# Bridge/Consumer 1: Sharp Weighted E-Handoff, Mixed Power-Log Norms, and Two-Wall Consumer DAG v3 for C15

## Integrator card

- **Exact claims and labels.**
  1. **Sharp weighted E-handoff theorem (earlier report Theorem 1, `PROVED`; consumer edges `PROVED-CONDITIONAL`).** For any doubling-closed side class `S`, any positive weight `w`, any rate `x_K = L^{-gamma K}` (`L >= 2`, `gamma > 0`), and any family satisfying the weighted defect bound `(W^D): |D_N(S)-D_K(S)| <= C_D w(S) x_K` for all `N >= K >= 1`, `S in S`, one has `D_inf(S) = lim_N D_N(S)` with `|D_N(S)-D_inf(S)| <= C_D w(S) x_N`. At a fixed `l0 in S` with `|D_inf(l0)| < 2/137`, put `eps := 2/137 - |D_inf(l0)| > 0`. Then Smith's fixed-box seed `E` (`|D_N(l0)| <= 2/137` for all `N >= K0`) holds for every integer `K0 >= 1` satisfying `C_D w(l0) x_{K0} <= eps`, equivalently `K0 >= (1/gamma) log_L(C_D w(l0)/eps)`. **Sharpness (`PROVED`):** for any positive weight, any `theta in (0,2/137)`, any `C_D > 0`, and the dyadic side class `S = {2^j l0 : j >= 0}`, there is a positive canonical family (`F_N = 0`, `Z_N = exp(G_N) > 0`, `G_N = o(S^4)`) satisfying `(W^D)` exactly with constant `C_D`, `D_inf(l0) = theta`, and `D_N(l0) = theta + C_D w(l0) x_N`. Hence if `C_D w(l0) x_{K0} > eps`, this family violates `E` at `N = K0`; the stated threshold is necessary and sufficient for the guarantee, not merely sufficient. **Residual corollary (`PROVED`):** if only `|rho_{N,K}(S)| <= C w(S) x_K` holds, then `(W^D)` holds with weight `w_T(S) := 16w(S)+w(2S)` and `C_D = C`; the sharp cutoff is `C w_T(l0) L^{-gamma K0} <= eps`.
  2. **New consumer card E-4 (absolute-log defect route, `PROVED-CONDITIONAL` on `(L_b^D)` and a two-sided reference bound).** Under `(L_b^D)` with `b > 1` and constant `C_D` (`|D_N(S)-D_K(S)| <= C_D w_b(S)x_K`, `w_b(S)=S^4/[log_2(2S)]^b`) and `|D_inf(l0)| < 2/137`, seed `E` holds for every `K0` with `C_D w_b(l0) L^{-gamma K0} <= eps`, i.e. `K0 >= (1/gamma) log_L(C_D l0^4 / (eps [log_2(2l0)]^b))`. Under only residual `(L_b)` with constant `C`, use `C(16 w_b(l0)+w_b(2l0)) L^{-gamma K0} <= eps` with exact local factor `16 l0^4(1/[log_2(2l0)]^b + 1/[log_2(4l0)]^b)` (equivalently the global factor `<= 32C` from the sharp supremum of `16[w_b(S)+w_b(2S)]/w_b(S)`). This supplies the previously missing consumer edge from the **minimal sufficient actual-Wilson target** `(L_b^D), b>1` to `E_SEED`: in the inherited report two-wall DAG, `LOGDEF_B1` reached only `LOGRES_B1` and `LOGSUM`, never `E_SEED` (earlier report checks S3 explicitly verified that non-reachability). Labels: theorem `PROVED`; E-4 edge `PROVED-CONDITIONAL`; actual-Wilson `(L_b^D)` and `|D_inf(l0)|<2/137` remain `OPEN`.
  3. **Mixed power-log cross-weight theorem (earlier report Theorem 2, `PROVED` self-contained algebra in the consumer-relevant regime `p<4, b>=0`; matches the concurrently filed earlier report mixed-classification report, Chief acceptance pending).** For `p < 4`, `b >= 0`, `c` real, and `w_{p,b}(S)=S^p/[log_2(2S)]^b`, put `x=2^{p-4} in (0,1)`. The right-inverse cross-weight norm is exactly
     `K(w_{p,c}, w_{p,b}) = (1/16) sup_{n >= 1} n^c sum_{m >= 0} x^m (n+m)^{-b}`.
     Consequences: `K < infinity` iff `c <= b`; (i) `c > b` gives `K = infinity`; (ii) `c = b` gives exactly `K = 1/(16-2^p)` (`p=0,1,2,3`: `1/15,1/14,1/12,1/8`, supremum as `n -> infinity`, not attained at finite `n` for `b>0`); (iii) `c <= 0` gives exactly `K = Li_b(2^{p-4})/(16 * 2^{p-4})` (sup at `n=1`), with sample `b=2` values `0.063505, 0.064570, 0.066913, 0.072780` for `p=0..3`; (iv) `0 < c < b` has finite row supremum attained in `n >= 1` with `Li_b(x)/(16x) <= K <= 1/(16-2^p)`; (v) the resonant case `p=4` is finite iff `b > 1` and `c <= b-1`, with exact norm `zeta(b)/16` (and infinite for `c=b`, every `b`), so `zeta(2)/16 in (0.102796,0.102821)`, `zeta(3)/16 in (0.075127,0.075130)`, `zeta(4)/16 in (0.0676451,0.0676453)`; (vi) `p > 4` is infinite for every real `b,c` because `x=2^{p-4} > 1` makes the term series diverge. For `p<4, b<0` the finiteness criterion remains `c<=b`; read the full real-`(b,c)` classification (including the `b<0,c=b` row value at `n=1`) from the filed earlier report report, which agrees with the formula above. Consumer edge B21: a mixed defect bound in `w_{p,b}` implies a mixed residual bound in `w_{p,c}` with exact constant `C_D K(w_{p,c},w_{p,b})` whenever finite; combined with Theorem 1 it feeds `E_SEED` with cutoff `C_D w_{p,b}(l0)x_{K0} <= eps`.
  4. **Two-wall / constructive-existence consumer DAG v3 (`PROVED` graph algebra; edges `PROVED-CONDITIONAL`).** Machine-readable `dag_w51.json` has 68 nodes, 51 labelled hyperedges and 21 named open hypotheses. The only nontrivial strongly connected components are the two conversion pairs `{R0,R0D}` and `{RP_SUB4,RPD_SUB4}`; the SCC condensation is acyclic. New edges B18-B21 attach the weighted E-handoff, the absolute-log and mixed power-log defect instances, and residual-to-defect weight transfer to the existing `E_SEED -> E1_SCALAR -> WIGHTMAN` route. Machine-checked reachability: `LOGDEF_B1 + D_INF_LT` now reaches `E_SEED` (alone `LOGDEF_B1` still does not, because `D_INF_LT` is required); `MIXED_DEF + D_INF_LT` and `RESIDUAL_W + D_INF_LT` reach `E_SEED`; with `I2,WARD,OS` they reach `E1_SCALAR` and `WIGHTMAN`. C15 outputs still reach **no** Wall-II node (`H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP`); Wall-II inputs reach none of `E_SEED,R0,RP_SUB4`; `WIGHTMAN` alone does not reach `YM_CLAY`; C15 outputs plus `I2,WARD,OS` do not reach `YM_CLAY` (the independent `CONTINUUM_GAP` conjunct is missing). The C01 interface `C01_BTUN -> E_SEED` (constant `Phi_*(c)=2.7942523523e-5 < 2/137`, optimal ascent `R_*=5.17079056`, 26/5 works, 5 fails; missing `{H-WBOX, H-TUNMATCH, MAC(2), v4 Thm 13(a), Smith chain}`) reaches `E_SEED` independently and neither reaches the other's premises. `C03_TORON_MODEL` has no path to `E_SEED` or any Wall-II node; the shared constrained `1027/1028` boundary `EXACT_1028` has no producer edge. All three missing Wall-II bridge lemmas `WII-1`, `WII-2`, `WII-3` remain `OPEN`.
- **Scope.** Every positive theorem is exact sequence/operator algebra, exact conditional consumer algebra, or an abstract positive-partition statement. **No actual 4D SU(2) Wilson estimate, `(R_p)`, `(L_b^D)`, `(UPT)`, `(CB0)/(CB1)/(UCA)`, `(R_0)`, `D_inf<2/137`, seed `E`, Wall-II input, or mass gap is proved.** All actual-Wilson inputs remain `OPEN`. No breakthrough/Clay-level claim.
- **Constants certified.** `16+2^p = 17,18,20,24`; `1/(16-2^p)=1/15,1/14,1/12,1/8`; round trips `17/15, 9/7, 5/3, 3`; `2/137`; `2/2329=(2/137)/17`; `2/137-17/4097=5865/561289`; `2/2055=2/(15*137)`; `1/4096-1/4097=1/16781312`; `4093/274945015808`; `1/8192`; `512/8192=1/16>2/137`; `zeta(2,3,4)/16` brackets above; `3^5=243<256=2^8`; mixed `b=2` `Li_2(2^{p-4})/(16*2^{p-4})` values above; weighted cutoff samples `K0=6` (power p=0..3, l0=1, C_D=16+2^p, L=2, gamma=2, eps=1/137), `K0=4,5,5,6` (power l0=2, C_D=1), `K0=5,5,4` (abs-log b=2,3,4 at l0=2, C_D=1), `K0=3` (mixed p=1,b=3 at l0=2); residual-to-defect factors `w_T(1)=16+2^p` and `w_T(2)=832/9` for abs-log b=2.
- **Files.** `the working archive/earlier report/CLAIM.md`, `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, reads no external files), `checks.log`, `dag_w51.json`. `checks.py` exit 0: **128 PASS / 0 FAIL**.
- **One-line public summary.** A sharp weighted defect-to-seed handoff theorem, the exact mixed power-log cross-weight norm, and an updated acyclic consumer map attaching the minimal absolute-log defect target to the scalar existence route, with every constant and missing Wilson hypothesis named.
- **Opening exploited.** earlier report two-wall consumer hypergraph (`B1-B17b`, SCCs, Wall-II non-edge, two-box adjacent bridge and earlier report line-137 erratum); earlier report consumer cards E-1/E-2/E-3 and overclaim ledger; earlier report Theorem 2 all-box propagation; earlier report Theorem 1/2 target reduction and absolute-log two-weight theorem; earlier report consumer DAG v2 C01 interface (`C01_BTUN`, `Phi_*`, `R_*`, open hypotheses); earlier report/earlier report C01 contract; earlier report/earlier report C03 consumer DAG/no-edge verdicts; report C15 ledger/LANES/DIRECTIVES and concurrently filed sibling earlier report/289 reports noted (earlier report proves the same mixed power-log classification including `b<0` with 156 PASS checks; Chief acceptance pending and not assumed here). **report delta register:** earlier report supplies certified mixed-theorem tables and agrees with Theorem 2; earlier report sharpens the C15-L4 two-state benchmark constants (`R_p^*`, `D_p^*` for `p in [0,4]`, `D_4^*=11.324910344148058720438888557257163717118284...`, certified 55-place brackets; erratum to the earlier report 70-digit printed value); both are abstract positive-partition results with no new producer edge to `E_SEED` or Wall-II.
- **Ledger item moved.** **C15-L8** (Bridge to C01/C03/E and actual-Wilson instantiation) from OPEN seed-only to a report consumer contract v3: Theorem 1 sharp weighted E-handoff, Card E-4 absolute-log route, Theorem 2 mixed power-log cross-weight norm, new DAG edges B18-B21, and exact missing-hypothesis register; **C15-L1** minimal-target consumer reachability upgraded (the absolute-log defect target now reaches `E_SEED` conditionally); **C15-L3** mixed power-log cross-weight constants independently derived and certified. All actual-Wilson targets stay `OPEN`.

---

## 1. Opening -> result -> ledger change

The report C15 campaign closed with a 60-node two-wall conept map and consumer cards E-1/E-2/E-3 for the power, two-box and UPT routes to seed `E` (earlier report, earlier report). Two gaps remained visible to a consumer:

1. The C15-L1 target reduction (earlier report Theorem 1) proved that the actual-Wilson disjunction "some `(R_p)`, p<4, or some log-defect b>1" is equivalent to the **minimal** absolute-log defect target `(L_b^D)` for some `b>1`. Yet the consumer DAG had no edge from `LOGDEF_B1` to `E_SEED`: B4 mapped log-defect to log-residual and B13 to critical-box summability, while E-1/E-2/E-3 were power-only. A consumer proving the minimal actual-Wilson target still could not invoke a quantitative E contract.
2. The earlier report weighted-operator layer was stated for power weights and the absolute-log weight separately; the mixed power-log cross-weight constants needed by earlier report/289/291 were not integrated into a consumer-ready, arithmetically certified edge.

This report closes both gaps and refreshes the consumer map for report:

- **Opening:** earlier report two-wall map; earlier report cards; earlier report Thm 2; earlier report Thm 1-2; earlier report v2 C01 interface; earlier report/056 C03 interface.
- **Result:** Theorem 1 (sharp weighted E-handoff with necessary-and-sufficient threshold and explicit extremal canonical family), Corollary 1 (residual-to-defect exact local weight `w_T = 16w(S)+w(2S)`), Card E-4 (absolute-log route, exact cutoff), Theorem 2 (mixed power-log cross-weight norm and classification), DAG v3 adding edges B18-B21 and preserving every inherited non-edge.
- **Ledger change:** C15-L8 obtains a complete certified consumer contract v3; C15-L1's minimal target now conditionally reaches `E_SEED`; C15-L3 mixed constants certified in true scope; actual-Wilson leaves unchanged `OPEN`.

## 2. Definitions and inherited objects

Use the exact C15 vocabulary (earlier report Sec. 1, earlier report Sec. 1, earlier report Sec. 1): for cutoff depth `r` and side `S` in a side class `S` closed under `S -> 2S`, `Z_r(S) > 0`, pressure `F_r := lim_{S->inf} S^{-4} log Z_r(S)`, canonical `G_r(S) := log Z_r(S) - F_r S^4 = o(S^4)`, `rho_{N,K} := G_N - G_K`, `D_r(S) := 16 log Z_r(S) - log Z_r(2S)`. The exact dilation identity is `D_N(S)-D_K(S) = 16 rho_{N,K}(S) - rho_{N,K}(2S) =: (T rho_{N,K})(S)` (earlier report Sec. 1 lines 19-23; earlier report eq. (1.1) lines 24-32). Smith's fixed-box seed is `E: exists l0 exists K0 for all N >= K0, |D_N(l0)| <= 2/137` (earlier report Sec. 1 line 28; earlier report Sec. 1 lines 23-30).

The weighted defect hypothesis used below is

    (W^D):    |D_N(S) - D_K(S)| <= C_D w(S) x_K    for all N >= K >= 1, S in S,

with `x_K = L^{-gamma K}`, `L >= 2`, `gamma > 0`, and a positive weight `w: S -> (0,inf)`. The residual weighted hypothesis is

    (W):      |rho_{N,K}(S)| <= C w(S) x_K         for all N >= K >= 1, S in S.

Instances in the corpus: power `w_p(S)=S^p` (`b=0` mixed weight); absolute-log `w_b(S)=w_{4,b}(S)=S^4/[log_2(2S)]^b`; mixed power-log `w_{p,b}(S)=S^p/[log_2(2S)]^b`. In this notation `(R_p^D)=(W^D)` with `w=w_p`; `(R_p)=(W)` with `w=w_p`; `(L_b^D)=(W^D)` with `w=w_b`; `(L_b)=(W)` with `w=w_b`.

## 3. Theorem 1 - Sharp weighted E-handoff (`PROVED`)

**Theorem 1 (earlier report).** Let `S` be a side class closed under doubling, `w: S -> (0,inf)` any positive weight, `x_K = L^{-gamma K}` with `L >= 2`, `gamma > 0`, and `C_D < inf`. Assume `(W^D)`.

1. **All-box convergence and rate.** For every `S in S`, `D_N(S)` converges as `N -> inf` to a finite `D_inf(S)`, and
   `|D_N(S) - D_inf(S)| <= C_D w(S) x_N` for all `N >= 1`.
2. **Quantitative E.** Fix `l0 in S` with `|D_inf(l0)| < 2/137` and put `eps := 2/137 - |D_inf(l0)| > 0`. For every integer `K0 >= 1` with `C_D w(l0) L^{-gamma K0} <= eps` (for instance `K0 = ceil((1/gamma) log_L(C_D w(l0)/eps))` when the right side is positive), one has `|D_N(l0)| <= 2/137` for all `N >= K0`; i.e. Smith's seed `E` holds at `l0`.
3. **Exact threshold (sharpness).** Fix `l0 > 0`, take `S = {2^j l0 : j >= 0}`, any `theta in (0,2/137)`, any `C_D > 0`, and `eps := 2/137 - theta`. There is a positive canonical family with `F_N = 0`, `log Z_N(S) = G_N(S) = o(S^4)` for each `N`, satisfying `(W^D)` with constant `C_D`, such that `D_inf(l0) = theta` and `D_N(l0) = theta + C_D w(l0) x_N` for every `N >= 1`. Consequently, if `C_D w(l0) x_{K0} > eps`, then `|D_{K0}(l0)| > 2/137` and `E` fails at `N = K0`. Therefore, for fixed `l0`, weight `w`, constant `C_D`, rate `x_N`, and two-sided reference gap `eps`, the condition `C_D w(l0) x_{K0} <= eps` is necessary and sufficient for `E` to be guaranteed for all `N >= K0` from `(W^D)` and `|D_inf(l0)| = 2/137 - eps`.

**Proof.** (1) For `N' >= N >= 1`, apply `(W^D)` with `(N',K)=(N',N)`: `|D_{N'}(S)-D_N(S)| <= C_D w(S) x_N`, whose right side is independent of `N'`. Thus `D_N(S)` is Cauchy in `R`; let `D_inf(S)` be its limit. Passing `N' -> inf` in the same inequality gives the rate. (2) By the triangle inequality and `x_N <= x_{K0}` for `N >= K0`, `|D_N(l0)| <= |D_inf(l0)| + C_D w(l0) x_N <= |D_inf(l0)| + C_D w(l0) x_{K0} <= |D_inf(l0)| + eps = 2/137`. (3) On `S={2^j l0: j>=0}`, define for every cutoff `N >= 1` and every `j >= 0`:

    G_N(l0) := theta/16 + (C_D w(l0)/16) x_N,     G_N(2^j l0) := 0 for j >= 1,
    Z_N(S) := exp(G_N(S)),     F_N := 0.

Then `Z_N(S) > 0`; `F_N = 0 = lim_{S->inf} S^{-4} log Z_N(S)` because `G_N` is supported at the single fixed side `l0`; and `G_N = o(S^4)` for each fixed `N` (bounded with support at one point). The canonical identity gives `D_N(l0) = 16G_N(l0) - G_N(2l0) = theta + C_D w(l0) x_N` and, for `j >= 1`, `D_N(2^j l0) = 16*0 - 0 = 0`. Hence `D_N(l0)-D_K(l0) = C_D w(l0)(x_N-x_K)` with `0 <= x_N <= x_K` for `N >= K`, so `|D_N(l0)-D_K(l0)| <= C_D w(l0) x_K`; on `2^j l0` (`j>=1`) both sides are zero. Thus `(W^D)` holds with constant `C_D`. Letting `N -> inf` gives `D_inf(l0)=theta` and `D_inf(2^j l0)=0`. If `C_D w(l0)x_{K0} > eps`, then `|D_{K0}(l0)| = theta + C_D w(l0)x_{K0} > theta + eps = 2/137`, so `E` fails. QED.

**Corollary 1 (residual-to-defect weight, `PROVED`).** Under `(W)` with constant `C`, define `w_T(S) := 16w(S)+w(2S)`. Then `(W^D)` holds with weight `w_T` and constant `C_D = C`, because `D_N-D_K = 16 rho_{N,K}(S)-rho_{N,K}(2S)` gives `|D_N(S)-D_K(S)| <= C[16w(S)+w(2S)]x_K = C w_T(S)x_K`. Hence Theorem 1 applies with `(w_T, C)`: at `l0`, `E` holds for every `K0` with `C w_T(l0) x_{K0} <= eps`, i.e.

    C (16 w(l0) + w(2l0)) L^{-gamma K0} <= eps.

In particular: for `w=w_p`, `w_T(l0)=(16+2^p) l0^p`; for `w=w_b`, the exact local factor is `16 l0^4/[log_2(2l0)]^b + 16 l0^4/[log_2(4l0)]^b = 16 l0^4(1/L(l0)^b+1/L(2l0)^b)` with `L(S)=log_2(2S)`. The global ratio satisfies `w_T(S)/w_b(S) = 16[1+(L(S)/(L(S)+1))^b] <= 32`, with supremum `32` not attained (earlier report Theorem 2(3)); the local expression is sharper than replacing `C` by `32C`.

**Consumer cards (all `PROVED-CONDITIONAL` on the named weighted bound and on `|D_inf(l0)|<2/137`; actual-Wilson premises `OPEN`).**

| Card | Premises | Cutoff `K0 >=` | Exact weight at `l0` | Status / source |
|---|---|---|---|---|
| E-1 (power, inherited) | `(R_p^D)`, `0<=p<4`, constant `C_p^D` | `(1/gamma)log_L(C_p^D l0^p/eps)` | `C_p^D l0^p` | earlier report Thm 2(c); earlier report Card E-1; Theorem 1 instance `w=w_p` |
| E-1R (power residual) | `(R_p)`, constant `C_p` | `(1/gamma)log_L((16+2^p)C_p l0^p/eps)` | `(16+2^p)C_p l0^p` | Corollary 1, `w=w_p` |
| **E-4 (new, absolute-log defect)** | `(L_b^D)`, `b>1`, constant `C_D` | `(1/gamma)log_L(C_D l0^4/(eps L(l0)^b))` | `C_D l0^4/L(l0)^b` | Theorem 1, `w=w_b`; fills the missing `LOGDEF_B1 -> E_SEED` edge |
| **E-4R (new, absolute-log residual)** | `(L_b)`, `b>1`, constant `C` | `(1/gamma)log_L(C 16l0^4(1/L(l0)^b+1/L(2l0)^b)/eps)` | `C(16w_b(l0)+w_b(2l0))` | Corollary 1, `w=w_b` |
| **E-5 (new, mixed power-log defect)** | `(M^D_{p,b})`, `p<4`, `b>=0`, constant `C_D` | `(1/gamma)log_L(C_D l0^p/(eps L(l0)^b))` | `C_D l0^p/L(l0)^b` | Theorem 1, `w=w_{p,b}`; Theorem 2 converts to mixed residual |
| E-2 (two-box) | two-box `|rho_{N,K0}(S)|<=eps` on `S in {l0,2l0}` and `|D_K0(l0)|+17eps<=2/137` | finite `K0` | `17` | earlier report Card E-2; earlier report; sharp |
| E-3 (UPT) | `(UPT)` uniform all-torus KP class | reference KP decay | `C M0^3 exp(-caM0)`; `(R_0)` with `C0=C_poly A0` | earlier report Card E-3; literal `(UPT)=>(R0)=>E` invalid |

**Certified cutoff instances (exact rational arithmetic, `checks.py` S1).** With `eps=1/137`, `L=2`, `gamma=2` (all exact): `theta=1/137`, so `theta+eps=2/137`. Power `p=0..3` at `l0=1` with `C_D=16+2^p`: `K0=6` (`17/4096, 18/4096, 20/4096, 24/4096 <= 1/137`; `K0=5` violates for each). Power at `l0=2`, `C_D=1`: `K0=(4,5,5,6)` for `p=0,1,2,3`. Absolute-log at `l0=2`, `C_D=1`: `w_b(2)=16/2^b`, `K0=5,5,4` for `b=2,3,4` (`b=2`: `4/256<=1/137`, `b=3`: `2/256>1/137>=2/512`, `b=4`: `1/256<=1/137`). Mixed `p=1,b=3,l0=2`: `w=2^{-2}=1/4`, `K0=3` (`(1/4)/64<=1/137<(1/4)/16`). Sharpness construction exact check: for power `p=0..3`, `l0=1`, `theta=1/137`, `C_D=16+2^p`, the constructed `D_N(l0)` satisfies `D_5(l0)>2/137` and `D_6(l0)<=2/137` (e.g. `p=0`: `0.023901>0.014599>0.011450`), and `(W^D)` holds for all `1<=K<=N<=7`; with `C_D=1`, `p=1`, `l0=1`, `K0=4` holds while `D_3>2/137` and `D_4<=2/137`. These exact checks cover the algebra and threshold; they are not actual-Wilson estimates.

## 4. Theorem 2 - Mixed power-log cross-weight norm (`PROVED`)

On a dyadic orbit `S_j = 2^j S_0` with `S_0 in [1,2)`, set `beta := log_2 S_0 in [0,1)` and `n := j+1+beta in [1,inf)`. Then

    w_{p,b}(S_j) = S_0^p 2^{pj} / (j+1+beta)^b,     and     w_{p,c}(S_j) = S_0^p 2^{pj} / n^c.

The right inverse of `(Tf)_j = 16 f_j - f_{j+1}` is `(Ug)_j = sum_{m>=0} 16^{-(m+1)} g_{j+m}` (earlier report eq. (3.1)). Its cross-weight norm is

    K(w_{p,c}, w_{p,b}) = sup_{S_0 in [1,2), j>=0} (1/w_{p,c}(S_j)) sum_{m>=0} 16^{-(m+1)} w_{p,b}(S_{j+m})
                        = (1/16) sup_{n >= 1} n^c sum_{m >= 0} (2^p/16)^m (n+m)^{-b}
                        = (1/16) sup_{n >= 1} n^c sum_{m >= 0} x^m (n+m)^{-b},     x := 2^{p-4}.

**Theorem 2 (earlier report).** For `p < 4` (so `x=2^{p-4} in (0,1)`), `b >= 0`, and all real `c`:

1. `c > b`: `K(w_{p,c},w_{p,b}) = infinity` (the `m=0` term is `(1/16)n^{c-b} -> infinity`).
2. `c = b` (`b >= 0`): `K < infinity` and `K = 1/(16-2^p)` exactly; `p=0,1,2,3` give `1/15,1/14,1/12,1/8`. Proof: `phi(n)=sum_m x^m (n/(n+m))^b` is a sum of nonnegative terms each nondecreasing in `n` and tending to `x^m` as `n -> infinity`; monotone convergence gives `sup_{n>=1} phi(n) = lim_{n->inf} phi(n) = sum_m x^m = 1/(1-x)`, and `1/[16(1-x)] = 1/(16-2^p)`. For `b=0` every term equals `x^m`, so the value holds for every `n`. (For `b<0, c=b` the supremum is instead the `n=1` row value `Li_b(x)/(16x)`, see earlier report.)
3. `c <= 0` (`b >= 0`): `K = Li_b(x)/(16x)` exactly. Proof: for `n >= 1`, `n^c <= 1` and `(n+m)^{-b} <= (1+m)^{-b}`, so `phi(n) <= phi(1) = sum_{m>=0} x^m/(m+1)^b = (1/x) sum_{k>=1} x^k/k^b = Li_b(x)/x`, with equality at `n=1`. For `b=2` and `p=0,1,2,3`, exact rational partial-sum-plus-tail brackets give `Li_2(2^{p-4})/(16*2^{p-4})` equal to `0.06350468...`, `0.06456993...`, `0.06691316...`, `0.07278007...`.
4. `0 < c < b` (`b > 0`): `phi(n) <= 1/(1-x)` because `c <= b` gives `n^c(n+m)^{-b} = n^{c-b}(1+m/n)^{-b} <= 1`; also `phi(n) >= phi_{p;b,0}(1) = Li_b(x)/x` by monotonicity in `c` (`n>=1`), while `phi(n) <= n^{c-b}/(1-x) -> 0` as `n -> infinity`; hence the finite supremum is attained in some finite `n >= 1` and `Li_b(x)/(16x) <= K <= 1/(16-2^p)`. No closed elementary form is needed for the consumer edge; the row supremum is certified by direct rational bounds when used. (Thus for `b>=0`, `K<infinity` iff `c<=b`; for `b<0` the same finiteness criterion `c<=b` is in the filed earlier report report.)
5. Resonant `p = 4` (`x=1`): `K(w_{4,c},w_{4,b}) = (1/16) sup_{n>=1} n^c sum_{m>=0}(n+m)^{-b}` is finite iff `b > 1` and `c <= b-1`, in which case it equals `zeta(b)/16` exactly. Proof: if `b <= 1`, the series diverges termwise; if `b > 1` and `c <= b-1`, `n^c <= n^{b-1}` gives `n^c sum(n+m)^{-b} <= n^{b-1}sum(n+m)^{-b} =: h_b(n)`, and the tail-ratio monotonicity lemma (Laplace representation; earlier report Theorem 2 proof; earlier report Theorem 1) gives `h_b(n) <= h_b(1) = zeta(b)` with equality at `n=1`; if `c > b-1`, the integral comparison `sum_{m>=0}(n+m)^{-b} >= integral_n^inf t^{-b}dt = n^{1-b}/(b-1)` gives `phi(n) >= n^{c+1-b}/(b-1) -> infinity`. This is exactly earlier report Theorem 2 (absolute-log two-weight theorem) and extends it to `p != 4`.
6. `p > 4`: `x=2^{p-4} > 1`, so for every fixed `b` the terms `x^m(n+m)^{-b}` grow exponentially eventually (ratio `-> x > 1`), the series diverges for every `n`, and `K = infinity` for every `c`.

**Consumer edge B21 (`PROVED-CONDITIONAL`).** Assume `(M^D_{p,b})`: `|D_N(S)-D_K(S)| <= C_D w_{p,b}(S) x_K` for all `N>=K`, `S in S`. The canonical tail on each dyadic orbit is `rho_{N,K}(S_j) = sum_{m>=0}16^{-(m+1)}(D_N-D_K)(S_{j+m})` (iterate `rho = (1/16)(D_N-D_K) + (1/16)rho(2S)` and use `rho = o(S^4)`), so

    |rho_{N,K}(S_j)| <= C_D x_K sum_{m>=0} 16^{-(m+1)} w_{p,b}(S_{j+m}) = C_D K(w_{p,c},w_{p,b}) w_{p,c}(S_j) x_K

whenever `K(w_{p,c},w_{p,b}) < infinity`. Thus mixed defect bounds convert exactly to mixed residual bounds, with sharp constant `K` (attained by the extremal row `g=w_{p,b}` at `n=1` for the rows where the sup is at `n=1`). Combined with Theorem 1 for the defect weight `w_{p,b}`, or Corollary 1 for the residual weight `w_{p,c}`, this gives `E` cutoffs in Card E-5/E-4. In the DAG these are edges `MIXED_DEF -> MIXED_RES_C -> RESIDUAL_W -> WEIGHTED_DEF` and `MIXED_DEF -> WEIGHTED_DEF`, then `+ D_INF_LT -> QUANT_E_W -> E_SEED`.

**Constants.** Exact `p=4` brackets: `zeta(2)/16 in (0.10279628,0.10282080)`, `zeta(3)/16 in (0.07512749,0.07512970)`, `zeta(4)/16 in (0.06764513,0.06764528)`. For `p<4, c=b=2`: `K = 1/15,1/14,1/12,1/8`; finite-row checks at `n=1,5,50` all satisfy `phi(n) <= 1/(1-x)` (e.g. `p=0`: `16.26,16.73,17.02 < 16/(1-1/16)=17.066`). `c>b` growth checked at `p=0,b=2,c=3` (`m=0` term `n -> infinity`). `p=4, c=b` growth checked with lower bound `(n+1)/2^b` (`n=100`: `25.25, 12.625, 6.3125` for `b=2,3,4`). `p>4` growth checked at `p=5,b=1` (partial sums increase by more than 10x from `m<=4` to `m<=40`). Independent of the concurrently filed earlier report report (which proves the same classification including `b<0`, with 156 PASS checks; Chief acceptance pending and not assumed here).

## 5. Consumer DAG v3 and interface to C01/C03/constructive existence

`dag_w51.json` is generated by `checks.py` (pure stdlib). Schema: nodes with typed hyperedges `(premises -> conclusion, label, constant, status, missing_hypotheses, source)`, plus `hypotheses`, `wall_ii_nodes`, `orthogonal_nodes`, `c15_output_nodes`, `nontrivial_sccs`, and check metadata. The graph is a **conjunctive hypergraph**: an edge fires only when every premise is present (this matters: e.g. `CB1 + CB1_BUDGET` alone does not reach `E_SEED`; `LOGSUM` is also required).

**Node/edge summary (machine-checked):** 68 nodes, 51 hyperedges, 21 named open hypotheses; SCCs with size >1 are exactly `{R0,R0D}` and `{RP_SUB4,RPD_SUB4}`; condensation is acyclic (66/66 SCCs ordered by topological sort).

**New edges added in report (B18-B21).**

| Edge | Premises | Conclusion | Exact constant / quantifier | Missing actual-Wilson hypothesis |
|---|---|---|---|---|
| B18 | `WEIGHTED_DEF + D_INF_LT` | `QUANT_E_W -> E_SEED` | `K0=ceil((1/gamma)log_L(C_D w(l0)/eps))`; `eps=2/137-|D_inf(l0)|`; threshold `C_D w(l0)x_K0<=eps` exact | weighted defect `(W^D)` and `|D_inf(l0)|<2/137` open |
| B19-log | `LOGDEF_B1` | `WEIGHTED_DEF` | `w_{4,b}(S)=S^4/[log_2(2S)]^b`, `b>1` | absolute-log defect `b>1` open |
| B19-mixed | `MIXED_DEF` | `WEIGHTED_DEF` | `w_{p,b}(S)=S^p/[log_2(2S)]^b`, `p<4, b>=0` | mixed defect open |
| B19-power | `RPD_SUB4` | `WEIGHTED_DEF` | `w_{p,0}(S)=S^p` | `(R_p^D)` open |
| B20 | `RESIDUAL_W` | `WEIGHTED_DEF` | `w_T(S)=16w(S)+w(2S)`, `C_D=C`; exact local factor at `l0` | weighted residual open |
| B21 | `MIXED_DEF` | `MIXED_RES_C` | `K(w_{p,c},w_{p,b})=(1/16)sup_n n^c sum_m x^m(n+m)^{-b}` | mixed defect open |

Additional instance edges `RP_SUB4 -> RESIDUAL_W`, `LOGRES_B1 -> RESIDUAL_W`, `MIXED_RES_C -> RESIDUAL_W` complete the residual-side path. The inherited C15 edges B2-B17b (defect/residual power conversions, UPT, CB0/CB1, two-box adjacent, TRS2, critical sums, E1/Wightman conditional) are retained unchanged with their exact constants and missing hypotheses.

**Reachability table (all machine-checked in `checks.py` S3).**

| Query | Result |
|---|---|
| `UPT` reaches `E_SEED`, `R0`, `B_TUN`, `ALLBOX_PROP` | YES |
| `CB0` reaches `E_SEED`; `CB1+CB1_BUDGET+LOGSUM` reaches `E_SEED` | YES |
| `CB1+CB1_BUDGET` alone reaches `E_SEED` | NO |
| `AR0_2BOX` alone reaches `E_SEED` or `R0` | NO (reaches `TRS2` only) |
| `AR0_2BOX + REF` reaches `E_SEED` | YES (but not `R0`) |
| `REF` alone, `TRS2` alone reach `E_SEED` | NO |
| `R0` alone reaches `E_SEED` | NO (`R0 =/> E`) |
| `RP_SUB4` alone or `RPD_SUB4` alone reaches `E_SEED`/`R0` | NO; `RPD_SUB4 + D_INF_LT` reaches `E_SEED` and `B_TUN`; with `SCALAR_TRACE_LIMIT` reaches `CTL_SCALAR`, `FV_LIM` |
| `LOGDEF_B1` alone reaches `E_SEED` | NO (reaches `LOGRES_B1`, `LOGSUM`, `WEIGHTED_DEF`) |
| **`LOGDEF_B1 + D_INF_LT` reaches `E_SEED`** | **YES (new in report; was NO in earlier report)** |
| `LOGDEF_B1 + D_INF_LT` alone reaches `WIGHTMAN` | NO (needs `I2,WARD,OS` via B14); with them reaches `E1_SCALAR`, `WIGHTMAN` |
| **`MIXED_DEF + D_INF_LT` reaches `E_SEED` and `MIXED_RES_C`** | **YES; `MIXED_DEF` alone reaches neither `E_SEED`** |
| **`RESIDUAL_W` alone reaches `E_SEED`; with `D_INF_LT` reaches `E_SEED`** | NO / YES |
| `LOGRES_B1 + D_INF_LT` reaches `E_SEED` | YES (via `WEIGHTED_DEF`) |
| `C01_BTUN` reaches `E_SEED` | YES (independent C01 route) |
| `C01_BTUN` reaches `R0` or `WEIGHTED_DEF`; C15 outputs reach `C01_BTUN` | NO / NO |
| `C03_TORON_MODEL` reaches `E_SEED` or any Wall-II node | NO / NO |
| `EXACT_1028` (constrained 1027/1028 boundary) reaches `E_SEED` or `E1_SCALAR` | NO / NO |
| `E_SEED + I2 + WARD + OS` reaches `WIGHTMAN`; `E_SEED` alone reaches `WIGHTMAN` | YES / NO |
| C15 outputs + `I2,WARD,OS` reach `YM_CLAY` | NO (missing independent `CONTINUUM_GAP`) |
| C15 outputs reach any Wall-II node `{H2_DIAG,SDPI,COHERENCE,FIBRE,BP_LOC,CONTINUUM_GAP}` | NO (closure intersection empty) |
| Wall-II inputs reach `E_SEED`, `R0`, or `RP_SUB4` | NO (all three) |
| Wall-II inputs + `WIGHTMAN` reach `YM_CLAY`; `WIGHTMAN` alone reaches `YM_CLAY` | YES / NO |
| C15 outputs reach any of `O4C,C2_INF,L10,SI_PLUS,I1,WARD,OS` | NO (all) |

**C01 interface (earlier report v2, earlier report/earlier report).** The C01 path is `C01_W1-BOX-BND -> C01_W1-BTUN -> C01_W1-ASCENT-RSTAR -> C01_W1-E = E_SEED`, with exact constants `c=1/8192`, `Phi_*(c)=2.7942523522e-5 < 2/137` (margin 522.4x), `x_*=2.7115718183e-3`, optimal ascent `R_*=5.17079056` (`26/5` works, `5` fails), legacy floor-safe `t1=20t0` giving `8(32/63)^{19/2}<2/137` (ratio 0.87896) but only moving-side `D`. Missing hypotheses on the C01 edge: `H-WBOX` (pinned tuned box `X<=c`), `H-TUNMATCH` (trajectory/exact-side match), quoted `MAC(2)`, `v4 Thm 13(a)`, and Smith chain; `E`, `FVC`, `(H2)_diag` remain `OPEN`. The C15 `E_SEED` node is identified with C01 `report-E`; the two producer routes meet only at `E_SEED` and neither implies the other's leaves (`C01_BTUN` does not reach `R0`/`WEIGHTED_DEF`; C15 outputs do not reach `C01_BTUN`).

**C03 interface (earlier report/056; earlier report/055).** `C03_TORON_MODEL` carries only reduced-model constants (`Omega_allow(1) in (6.543111,6.543112)` at `K=238,a=21/20`; `(B°)` failure `beta>=0.0882`; `Omega<=27/8` failure `beta>=0.254`; gap thresholds `19/125`, `31/50`; escape factors `~0.7886`, `~0.5047`; Smith E dyadic-box necessity only). It has **no** path to `E_SEED` or any Wall-II node; its escape-window statements are necessity-only, and `L_esc` is the missing trace-control lemma. The constrained `1027/1028` boundary `EXACT_1028` is a shared model-class separator with C15-L6 (`q=1/(e^{2/2055}-1) in (1027,1028)`, `D(1027)>2/137>D(1028)`, `C_1027 (M=1028)` fails E, `C_1028 (M=1029)` holds E) and has no producer edge to actual-Wilson `E_SEED`.

**Wall-II / constructive existence non-edges and missing bridge lemmas.** The closure of all C15 outputs contains none of `H2_DIAG, SDPI, COHERENCE, FIBRE, BP_LOC, CONTINUUM_GAP`, and the closure of Wall-II inputs contains none of `E_SEED, R0, RP_SUB4`. The three missing bridge lemmas remain `OPEN`:

- **WII-1:** uniform terminal KP class -> uniform coarse-block `SDPI/H2` constants for all dyadic levels, including non-Wilson intermediate laws, with uniform `C_A` and summable product `C_B <= Gamma`.
- **WII-2:** scalar dilation defect -> trace/FVC budget (`H2_DIAG`/Def.-44 bridge).
- **WII-3:** defect/tower bounds -> `BP_loc` or coherence/fibre margin.

`YM_CLAY` requires `WIGHTMAN + CONTINUUM_GAP` (and the independent existence/Balaban/Smith/OS/OPE/Ward/E1-E4 inputs); C15 outputs plus `I2,WARD,OS` do not reach it. Actual-Wilson roots named: `(R_p)` (`p<4`), `(L_b^D)` (`b>1`), `(UPT)`, `(CB0)/(CB1)/(UCA)`, `(R_0)`, `|D_inf(l0)|<2/137`, `E`, `FVC`, `(P)_s`, `(B_tun)`, `H2_DIAG`, `BP_loc`, `CONTINUUM_GAP`, mass gap.

## 6. Retained sharp separations and counterexamples (inherited, not producer edges)

| Hypotheses | Refuted conclusion | Witness / label | Scope |
|---|---|---|---|
| `RP_SUB4` | `R0` | `S_s=3^{s^2}, x_s=3^{-s}`; `(R_p)` all `p>0`, fails `p=0` at `N=s+1,K=s`: residual `1/16`, defect `1` | abstract positive class |
| `R0` | `E_SEED` | `Z_r(S)=exp(log2/15)`: residual `0`, `(R_p)` with `C_p=0`, `D=log2>2/137` | abstract positive class |
| `R0` + one-sided `D_inf(l0)<2/137` | `E_SEED` | `log Z_r(S)=-1/15`: `D=-1`, residual `0`, `|D|=1>2/137`, `D_inf=-1<2/137` (earlier report O1) | abstract positive class; two-sided `|D_inf|<2/137` required |
| `E_SEED` | `R0` | disjoint sides `S_K=3^K`, `log I_N=1/16` for `N>=K+1`; `D_r(1)=0`, residual `1/16`, fails `(R_0)` once `3^K>17C_0` | abstract positive class |
| `(L_b^D)` `b>1` (minimal target) | `(R_p)` any `p<4` | positive tower on `{2^j3^k}` with `16h_k=(1+8k/5)^{-b}`; `(L_b^D)` constant 1, violates every `(R_p)` (earlier report Thm 1(2)) | abstract positive class |
| finite-box `(CB0)` layer | `R0` | prime-coordinate model `q=5`, boxes `B={1,2,3,4,6,12,1012,2024}`, `D=0` on `B u 2B`, unit defect at `q^K` | abstract positive class |
| `(H1)+(H2)_diag+BP_loc` | `E_SEED` | repaired earlier report non-flat pure-link separator `D=15log(|H|/z)>2/137` | constrained pure-link class |
| residual-only absolute log `b<=2` | critical summability | exponent `b-1<=1`; harmonic divergence at `b=1` | abstract positive class |
| constrained 1027/1028 | sharp boundary | `q=1/(e^{2/2055}-1) in (1027,1028)`; `C_1027` fails, `C_1028` holds | restricted-flat model only |

For actual 4D SU(2) Wilson these are not counterexamples; they are sharp obstructions to proving conclusions from the listed abstract hypotheses alone. The one-sided E counterexample also explains why `D_INF_LT` remains a separate premise in every new edge (B18/B20) and why `LOGDEF_B1` alone still does not reach `E_SEED`.

## 7. Reproducibility and check summary

`python3 the working archive/earlier report/checks.py` is pure Python 3 stdlib (`fractions`, `json`, `os`, `collections`), deterministic, reads no external files, writes `dag_w51.json` next to itself, and exits 0 only if all checks pass. `checks.log` records **128 PASS / 0 FAIL** (exit 0). Sections:

- **S0 exact constants:** power forward/inverse tables, round trips, `2/137`, `2/2329`, `17/4097 < 2/137`, `5865/561289`, `2/2055`, CB1 budget identities `1/16781312` and `4093/274945015808`, `512/8192=1/16>2/137`, `3^5<2^8`, rational `zeta(2,3,4)/16` brackets by partial sum plus integral tail.
- **S1 weighted E-handoff:** cutoff `K0` exact instances for power, absolute-log and mixed weights at `l0=1,2`; residual-to-defect local factors `w_T`; exact sharpness construction `D_N(l0)=theta+C_D w(l0)x_N`, failure at `K0-1` and success at `K0`, and `(W^D)` verification for all `1<=K<=N<=7`.
- **S2 mixed power-log weights:** `Li_2(2^{p-4})/(16*2^{p-4})` exact brackets for `p=0..3`; `c=b` row bounds against `1/(1-x)` and exact values `1/15,1/14,1/12,1/8`; `c>b` divergence; `p=4` resonant `c=b-1` partial sums below `zeta(b)/16`, `c=b` lower bounds `(n+1)/2^b`; `p>4` divergence partial sums.
- **S3 DAG v3:** node/edge construction, SCC decomposition exactly two conversion pairs, condensation acyclic, reachability/non-reachability queries including the new `LOGDEF_B1+D_INF_LT -> E_SEED` and `MIXED_DEF+D_INF_LT -> E_SEED` edges, C01/C03 interfaces, all Wall-II non-edges, `YM_CLAY` conjunctions, required edge labels, required nodes, and dump of `dag_w51.json`.
- **Controls:** all numerical checks use exact `Fraction` arithmetic with positive and negative assertions; no floating-point-only inequality decides a pass. The `p>4` and `c>b` divergence checks use explicit lower bounds/partial sums, not empirical trends.

## 8. Final label ledger and remaining OPEN items

| Item | Label | Evidence |
|---|---|---|
| Theorem 1 sharp weighted E-handoff and necessary-and-sufficient cutoff threshold | `PROVED` | Sec. 3; S1 |
| Corollary 1 residual-to-defect weight `w_T=16w(S)+w(2S)` | `PROVED` | Sec. 3; S1 |
| Card E-4 absolute-log defect/residual E cutoff | `PROVED-CONDITIONAL` | Sec. 3; S1 |
| Theorem 2 mixed power-log cross-weight norm and cases | `PROVED` | Sec. 4; S2 |
| DAG v3 structure, SCCs, condensation acyclicity, reachability/non-reachability, Wall-II non-edge | `PROVED` (graph algebra; edges conditional) | Sec. 5; S3; `dag_w51.json` |
| New edge `LOGDEF_B1 + D_INF_LT -> E_SEED` (and mixed/residual analogues) | `PROVED-CONDITIONAL` | Sec. 3-5; S1-S3 |
| Inherited separations and counterexamples | `COUNTEREXAMPLE` abstract/model | Sec. 6 |
| Actual 4D SU(2) Wilson `(R_p)`, `(L_b^D)`, `(UPT)`, `(CB0)/(CB1)/(UCA)`, `(R_0)`, `D_inf<2/137`, `E`, Wall-II inputs, mass gap | **`OPEN`** | throughout |

**Remaining OPEN roots named:** actual-Wilson weighted defect bound `(W^D)` for power `p<4` or minimal absolute-log `(L_b^D)` `b>1` or mixed `w_{p,b}`; two-sided reference bound `|D_inf(l0)|<2/137`; actual `(UPT)`, `(CB0)` terminal landing, `(CB1)` summed budget/reference action, `(UCA)`; `I2`, `Ward/F3`, `OS`, independent `CONTINUUM_GAP`; all Wall-II bridge lemmas `WII-1..WII-3`; C01 `H-WBOX`, `H-TUNMATCH`, `(P)_s`; C03 `(P_hol)`, compact transfer, nonzero-mode control above `6.543111`, `L_esc`. No actual 4D SU(2) Wilson target is closed.

*End of REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
