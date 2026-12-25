# earlier report - Campaign C15 Bridge/Consumer 2 (B2): Consumer Contract v2 for E / mass gap / H2, corrected log-defect and UPT cutoffs, and overclaim corrections

## Integrator card

- **Slot / role / wave:** earlier report, Bridge/Consumer 2 (B2), Campaign C15 (report); date 2026-12-24.
- **Exact claims and labels:**
  1. **Consumer Contract v2 for E (`PROVED-CONDITIONAL` on explicitly named hypotheses; all actual 4D SU(2) Wilson inputs remain `OPEN`).** Six consumer-ready E-handoff cards with exact constants and cutoff formulas: **E-P** power-defect `(R_p^D)` cutoff `K_0=ceil((1/gamma)log_L(C_p^D l0^p/eps))`; **E-L** minimal absolute-log-defect `(L_b^D)`, `b>1`, cutoff `K_0=ceil((1/gamma)log_L(C_D w_b(l0)/eps))`, `w_b(S)=S^4/[log_2(2S)]^b`, plus residual conversion `(L_b^D)=>(L_c)` for `c<=b-1` with exact constant `C_D*zeta(b)/16` and residual-to-defect factor `32`; **E-U** corrected UPT fork `(UPT_act)=>{((RR_diag)=>E),((RESP)=>(R_0))}` with finite-size coefficient `16(1+e^{-aM/4})<=32`, explicit `x_safe` and `K_0`; **E-2** sharp two-box handoff constant `17`, ceiling `eps<=2/2329`; **E-ADJ** adjacent-step `(REF)+(AR_0)` constant `1/(1-L^{-gamma})`; **E-CB** conditional CB0/CB1 propagation with sharp `psi`-threshold `psi_c+C<=g(x)=2x-eps_c`.
  2. **Erratum E-1 (`PROVED` exact, correction to earlier report eq. (2.1)).** The compact formula `c_p^*(b)=max(1, 2^q e^{-b}[b/(q ln 2)]^b)` (`q=4-p`) is false for `b<q ln 2`: the second term can exceed 1 even though the true supremum is 1. Correct exact piecewise law: `c_p^*(b)=1` if `b<=q ln 2`, and `c_p^*(b)=2^q e^{-b}[b/(q ln 2)]^b` if `b>q ln 2`. At `(p,b)=(0,2)` the true value is `1` (forward `(R_0)=>(L_2^D)` sharp constant `17`) while the erroneous `max` gives `1.126730642257...` (wrong constant `19.154...`). The threshold `b>1`, the cited sample values `c_0^*(1)=1`, `c_3^*(1)`, `c_0^*(3)`, `c_0^*(6)`, and all main theorems survive.
  3. **Erratum E-2 (`PROVED` consumer-card correction, propagating earlier report Thm A).** earlier report Card E-3 still used an uncorrected generic finite-size bound and omitted the explicit direct-E cutoff. Replace with `|D_N(h;l0)|<=K(a,theta) M_N^4 e^{-a M_N/4}[16+16e^{-a M_N/4}]<=32 K(a,theta) M_N^4 e^{-a M_N/4}`, `M_N=l0 L^N`; the coefficient `17` is valid only for `M>=16 ln 2/a`, and the cutoff is `K_0=max(N_0, ceil((1/ln L) ln(4 x_safe/(a l0))))`, `x_safe=max(8, 2 ln(137*2^24 K(a,theta)/(54 a^4)))`.
  4. **Erratum E-3 (`PROVED` abstract / `QUALIFICATION`, propagating earlier report into the consumer bridge).** A bare CB1 budget `<1/4097` is insufficient for the displayed symmetric X-form; the sharp conditions are `psi_c+C<=g(x)=2x-eps_c` (psi-form) or `delta>x` vacuous / `0<=delta<=x` with `2delta-C>=eps_c` (X-form), `eps_c=log(1+(e^x-1)^2)`, `x=1/8192`; the gap-`>=b` parenthetical is not a standalone alternative without a spectral-tail/multiplicity bound.
  5. **Scope closure for mass gap and H2 (`PROVED` typed-graph non-edge; physical targets `OPEN`).** In the machine-checked typed consumer closure from all C15 hypothesis nodes, the only reachable nodes are `E_SEED`, `E1_SCALAR`, `CTL_SCALAR`, and conditionally `WIGHTMAN`. No C15 hypothesis or theorem reaches `CONTINUUM_GAP`, `(H2)_diag`, `BP_LOC`, `SDPI`, `COHERENCE`, `FIBRE`, the C17 `H2` node, `WALL_II_MG`, or misses `WII_1..WII_3`; `CB1_BARE` has no E edge, `CB1_PSI` reaches `E_SEED` conditionally, and tower sources reach no seed. Any citation `UPT=>H2`, `E=>mass gap`, or `(R_p)=>(H2)_diag` is rejected as an overclaim.
- **Scope:** all positive theorem cards are exact operator/sequence algebra, conditional consumer algebra, or statements in the abstract positive-partition/positive-transfer class. No actual 4D SU(2) Wilson `(R_p)`, `(L_b^D)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap, or H2 estimate is proved or refuted here; all remain `OPEN`. No breakthrough claim is made.
- **Constants certified:** `17,18,20,24,32`; `1/15,1/14,1/12,1/8`; `17/15,9/7,5/3,3`; `2/137=0.01459854...`; `2/2055`; `2/2329`; `1/4097`; `1/16781312`; `4093/274945015808`; `1/8192`; `K(w0)=1/15`; `K(w_adapted)=1/8`; `zeta(2)/16=0.10280836...`, `zeta(3)/16 in (0.0751,0.0752)`, `zeta(4)/16 in (0.06764,0.06765)`; `eps_c in (1.4902980201734e-8,1.4902980201735e-8)`; `g(x)=2.4412572201979...e-4`; CB1 slack `1/(4096*4097)-eps_c in (0,5e-8)`; `c_p^*(b)` piecewise values; direct-E sample `x_safe(a=2,K=1)=29.58788...`.
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (pure Python 3 stdlib, deterministic, reads no files, **75 PASS / 0 FAIL**, including graph mutation negative controls).
- **One-line public summary:** Consumer-ready theorem cards and exact constants for the dilation-defect bridge to E, mass gap and H2, with a corrected piecewise log-defect constant, corrected UPT finite-size cutoff, sharp CB1 consumer conditions, and a machine-checked scope closure excluding mass-gap/H2 claims.
- **Opening exploited:** earlier report B2 consumer contract (Cards E-1/E-2/E-3, MG-1, H2-1, OP-1, overclaim ledger O1-O8) plus post-earlier report accepted results absent from that contract: earlier report Thm 1-4 (`(L_b^D)`, `zeta(b)/16`, Smith barrier), earlier report Thm A-D (corrected coefficient `32`, oracle fork, `x_safe`), earlier report/293 tower weights, earlier report Thm 1-2 (sharp CB1 psi/X thresholds), and report sibling claims (earlier report/290/295 as conditional read-only inputs).
- **Ledger item moved:** **C15-L8** (consumer bridge to C01/C03/E, mass gap and H2): upgrades the earlier report contract to v2 with log-defect E handoff, corrected UPT cutoff and coefficient, sharp CB1 consumer conditions, exact cutoff certificates, and machine-checked non-edge closure for mass gap/H2. **C15-L1/L5** consumer constants corrected by errata E-1/E-3. All actual-Wilson leaves remain `OPEN`.

---

## 1. Definitions and scope lock

For each cutoff depth `r` and side `S` in a side class closed under `S -> 2S`: `Z_r(S)>0`, `F_r:=lim_{S->inf} S^{-4} log Z_r(S)`, `G_r(S):=log Z_r(S)-F_r S^4=o(S^4)`, `rho_{N,K}:=G_N-G_K`, `D_r(S):=16 log Z_r(S)-log Z_r(2S)`, and the exact dilation identity

    D_N(S)-D_K(S) = 16 rho_{N,K}(S) - rho_{N,K}(2S) =: (T rho_{N,K})(S).        (1.1)

Hypothesis targets (all `OPEN` for actual 4D SU(2) Wilson):

- `(R_p)` / `(R_p^D)`: `|rho_{N,K}(S)|` or `|D_N(S)-D_K(S)| <= C S^p x_K`, `0<=p<4`, `x_K=L^{-gamma K}`.
- `(L_b^D)`: `|D_N(S)-D_K(S)| <= C_D w_b(S) x_K`, `w_b(S)=S^4/[log_2(2S)]^b`, fixed `b>1`; `(L_b)` is the residual-level version.
- `E`: `exists l0 exists K0 forall N>=K0: |D_N(l0)|<=2/137` (two-sided; see E-2 errata).
- `(UPT_act)`: uniform activity-form KP tail for `A_K^W` and `A_K^W+W_{N,K}` with constants `a,theta<=a/2,C_act,A_0,L,gamma`, `||w^1-w^0||_a<=C_act x_K`, `x_K<=A_0 L^{-gamma K}`.
- `(RR_diag)`: diagonal reference admission only (`u_N,v_N` on `M_N=l0 L^N` and `2M_N`, `||u_N||_a,||v_N||_a<=theta`).
- `(RESP)`: `sup_{N>=K,S}|G_{K,W_{N,K}}(S)-G_K(S)|<=C_0 L^{-gamma K}`.
- `CB1-psi*`: `psi_c+C<=g(x)`, `x=1/8192`, `psi=2X(T)-X(2T)`, `g(x)=2x-eps_c`, `eps_c=log(1+(e^x-1)^2)`.

**Actual-Wilson scope lock.** No item in this report supplies an actual 4D SU(2) Wilson input. Smith's only available terminal bound is volume-exponential and cannot yield `(L_b^D)` on growing boxes (earlier report Thm 4); the terminal response `TR` remains the precise failing lemma. Accordingly every consumer theorem below is labelled `PROVED-CONDITIONAL` on its named hypothesis, and every abstract tower/counterexample is labelled ABS only.

---

## 2. Consumer Contract v2 - E handoff cards

### Card E-P - Power-defect handoff (`PROVED-CONDITIONAL`; generalizes earlier report Card E-1)

**Hypotheses.** Canonical `G_r`, `(R_p^D)` on a doubling-closed side class with `0<=p<4`, constant `C_p^D`, rate `x_N=L^{-gamma N}` (or `(R_p)` with `C_p^D=(16+2^p)C_p`), and at fixed `l0`: `|D_inf(l0)|<2/137`, where `D_inf(S)=lim_{N->inf}D_N(S)` exists by all-box propagation. Put `eps:=2/137-|D_inf(l0)|>0`.

**Conclusion.** Every integer `K_0 >= (1/gamma) log_L(C_p^D l0^p/eps)` gives `|D_N(l0)|<=2/137` for all `N>=K_0` (`E` holds at `l0`).

**Proof.** `|D_N(l0)-D_inf(l0)|<=C_p^D l0^p x_N` (earlier report Thm 2(a)); at `N>=K_0`, `|D_N(l0)|<=|D_inf(l0)|+eps=2/137`. ∎

**Two-sided qualification (unchanged from earlier report O1).** One-sided `D_inf(l0)<2/137` is insufficient: `log Z_r(S)=-1/15` has `D=-1<2/137`, `rho=0`, all `(R_p)` with `C_p=0`, yet `|D_N|=1>2/137`.

### Card E-L - Minimal absolute-log-defect handoff (`PROVED-CONDITIONAL`; new consumer route)

**Hypotheses.** `(L_b^D)` for a fixed `b>1` with constant `C_D`, rate `x_K=L^{-gamma K}` on a doubling-closed side class, and `|D_inf(l0)|<2/137`; `eps:=2/137-|D_inf(l0)|>0`; `w_b(l0)=l0^4/[log_2(2 l0)]^b`.

**Conclusion.** `D_inf(l0)` exists and for every integer

    K_0 >= ceil( (1/gamma) log_L( C_D w_b(l0) / eps ) )

one has `|D_N(l0)|<=|D_inf(l0)|+C_D w_b(l0) x_{K_0}<=2/137` for all `N>=K_0`; hence `E`. This is the exact consumer form of the minimal actual-Wilson target `(L_b^D)`, `b>1`, from earlier report Thm 1.

**Proof.** For `M>=N`, `(L_b^D)` gives `|D_M(l0)-D_N(l0)|<=C_D w_b(l0)L^{-gamma N}`, so `D_N(l0)` is Cauchy with limit `D_inf(l0)` and `|D_inf(l0)-D_N(l0)|<=C_D w_b(l0)x_N`. At `N>=K_0`, `C_D w_b(l0)x_N<=eps`, giving `|D_N(l0)|<=|D_inf(l0)|+eps=2/137`. ∎

**Companion residual conversion (`PROVED`, earlier report Thm 2).** `(L_b^D)` implies `(L_c)` for every `c<=b-1` with exact constant `C_D zeta(b)/16` (attained at `S=1`); at `c=b` the cross-weight norm is infinite; `(L_b)` implies `(L_b^D)` with sharp factor `32` (supremum, not attained). In particular the one-log-loss consumer form is `|rho_{N,K}(S)|<=C_D(zeta(b)/16) w_{b-1}(S)x_K`.

**Exact cutoff certificate (`b=2, C_D=1, l0=1, L=2, gamma=19/10, eps=1/137`).** `w_2(1)=1`, and `K_0=4` is exact: `137^10 <= 2^76` certifies `2^{-76/10}<=1/137`, while `137^10>2^57` certifies failure at `K=3` (checks S1).

**Comparison with E-P at the same parameters.** Under `(R_1)` with `C_1=1` and the same `l0,L,gamma,eps`, `C_1^D=16+2=18` and `K_0=6` is exact (`2466^5<=2^57` holds, `2466^2>2^19` fails). Thus the strictly weaker minimal target `(L_b^D)` can give a smaller consumer cutoff than the power route at equal asserted constants (checks S1). This is a consumer algebra comparison, not an actual-Wilson estimate.

**Scope lock on forward constants (Erratum E-1).** `(R_p)` implies `(L_b^D)` with constant `(16+2^p) c_p^*(b) C_p`, where `c_p^*(b)=sup_{S>=1} S^{p-4}[log_2(2S)]^b`. The exact piecewise value is in Section 3. Using the erroneous `max(1, ...)` form would inflate the forward constant (e.g. `17` to `19.154...` at `p=0,b=2`).

### Card E-U - Corrected UPT fork and explicit direct-E cutoff (`PROVED-CONDITIONAL`; corrects earlier report Card E-3)

**Hypotheses.** `(UPT_act)` with parameters `a>0`, `0<theta<=a/2`, `K(a,theta)`, `A_0`, `L>=2`, `gamma>0`, and fixed `l0`.

**Conclusion (fork).** `(UPT_act)` implies both branches independently:

1. **Direct branch `(RR_diag)=>E`.** For every `N`, with `M_N=l0 L^N`,

        |D_N(h;l0)| <= K(a,theta) M_N^4 e^{-a M_N/4} [16+16 e^{-a M_N/4}]
                    <= 32 K(a,theta) M_N^4 e^{-a M_N/4}.        (2.1)

   Set `x_N:=a l0 L^N/4` and

        x_safe := max( 8, 2 ln( 137 * 2^24 * K(a,theta) / (54 a^4) ) ).

   Then every integer `K_0 >= max( N_0, ceil((1/ln L) ln(4 x_safe/(a l0))) )` gives `|D_N(h;l0)|<=2/137` for all `N>=K_0`: `E` holds. This branch uses only diagonal reference admission, not the perturbation/response clause.
2. **Response branch `(RESP)=>(R_0)<=>(R_0^D)=>transfer`.** `(UPT_act)` gives `(RESP)` with `C_0=C_resp(a,theta) C_act A_0`, where

        C_resp(a,theta) = K(a,theta) * sup_{M>=2} M^4 e^{-aM/4}
                        = K(a,theta) * { (16/a)^4 e^{-4}, 0<a<=8 ; 16 e^{-a/2}, a>=8 }.

   Hence `(R_0)` with `C_0`; `(R_0)=>(R_0^D)` with exact `17C_0`; canonical inversion returns `(R_0)` with `1/15`; round-trip `17/15`. This branch supplies no seed by itself.

**Correction to earlier report Card E-3 (Erratum E-2).** Replace the uncorrected displayed bound `|D_K^{(2)}(l0)|<=C M_0^3 e^{-caM_0}` and generic direct-UPT claim by (2.1), the exact coefficient `16(1+e^{-aM/4})=<32` with threshold `17` valid iff `M>=16 ln 2/a`, the exact `C_resp` pieces, and the explicit `x_safe/K_0`. The literal chain `(UPT)=>(R_0)=>E` remains invalid at its second arrow (`log Z_r=1/15` gives `rho=0`, `(R_0)` with `C_0=0`, yet `D=1>2/137`). `E` does not imply `(RESP)` either (disjoint `3^k` profile), and `E` requires all sufficiently large `N`, not a subsequence (sparse `N=2^j` profile gives `D=15`).

**Certified arithmetic (checks S2).** `e^4>54` by exact rational Taylor sum `k<=11` (`k<=8` fails); `32*4096*(4/a)^4=2^25/a^4`; `16(1+t)<=17 iff t<=1/16`; sample `x_safe(a=2,K=1)=29.58788...` gives `K_0=6`.

### Card E-2 - Two-box terminal handoff (`PROVED-CONDITIONAL`, sharp constant)

If for fixed `K_0,l0` and all `N>=K_0`, `|rho_{N,K_0}(l0)|<=eps` and `|rho_{N,K_0}(2l0)|<=eps`, then `|D_N(l0)|<=|D_{K_0}(l0)|+17 eps`. The constant `17` is sharp at `(a,b)=(eps,-eps)` on `|16a-b|`; at `D_{K_0}=0` the exact ceiling is `eps<=2/2329`; `2/137-17/4097=5865/561289>0`.

### Card E-ADJ - Adjacent-step finite-depth route (`PROVED-CONDITIONAL`)

Under `(REF)` (`|D_k(l0)|->0`) and `(AR_0)` with `|G_{k,W}-G_k|<=C_adj x_k`, `x_k<=A_0 L^{-gamma k}`, one gets `(R_0)` with `C_0=C_{0,adj}A_0/(1-L^{-gamma})` (tower collapse factor `1/(1-L^{-gamma})`, sharp) and `E` by choosing `K_0` with `|D_{K_0}(l0)|<=1/137` and `17 C_0 L^{-gamma K_0}<=1/137`. Consumer form: `K_0 >= max(K_ref, (1/gamma)log_L(17 C_0*137))`.

### Card E-CB - Conditional CB0/CB1 consumer landing (`PROVED` abstract / `PROVED-CONDITIONAL` to E)

- **CB1 sharp consumer condition (Erratum E-3).** For the fine one-box bound `X_f<=x=1/8192`, with terminal `psi_c<=theta` and summed budget `C`, the necessary and sufficient condition is

        psi_c + C <= g(x) := 2x - eps_c,   eps_c = log(1+(e^x-1)^2).        (2.2)

  In X-form parameterization `X_c<=x-delta` plus budget `C`, the exact region is `delta>x` (vacuous) or `0<=delta<=x` and `2delta-C>=eps_c`. A bare budget `C<1/4097` is **not** sufficient for symmetric `0<=eps_*<eps_c`; the displayed symmetric X-form needs the exact `2delta-C>=eps_c` (or `psi`-form (2.2)). `eps_c in (1.4902980201734e-8,1.4902980201735e-8)`, `g(x)=2.4412572201979...e-4`, and the exact slack `g(x)-1/4097=1/(4096*4097)-eps_c=4.4687...e-8>0` (checks S6).
- **Gap parenthetical.** The alternative "or gap `>=b`" is not standalone: with at most `M` excited weights and gap `>=b`, `X(T)<=log(1+M e^{-bT})`; without a multiplicity/tail bound, a gap-`1` family with `M_T=floor((e^x-1)e^T)+1` has `X(T)>x` for every `T`.
- **CB0 finite-box separation.** Finite-box `(CB0)` data do not imply `(R_0)`: for every box set `B` whose complement of `B union 2B` contains infinitely many doubling orbits, choose `S_K` avoiding `B union 2B` with distinct orbits and `log I_N(S_K)=(1/16)1_{N>=K+1}`; then `D_N=0` on all `B` while the jump at `S_K` is `1`, violating `(R_0)` once `17C_0 3^{-K}<1`. `CB0` reaches `E_SEED` only through exact block-spin propagation conditionally.
- **Consumer DAG rule.** Only `CB1_PSI` (condition (2.2)) has an edge to `E_SEED`; `CB1_BARE` has none.

### Card E-SEED - What consumers may cite as seed `E`

`E` is the fixed-box scalar condition `exists l0 exists K0 forall N>=K0: |D_N(l0)|<=2/137`. It requires all sufficiently large `N` (not a subsequence), both signs (`|.|`), and it is a fixed-box scalar defect seed with no spectral-gap content. A consumer may cite `E` only together with the route producing it (`E-P`, `E-L`, `E-U`, `E-2`, `E-ADJ`, or conditional `E-CB`).

---

## 3. Erratum E-1 - exact piecewise `c_p^*(b)` (correction to earlier report eq. (2.1))

earlier report Theorem 1 defines `c_p^*(b):=sup_{S>=1} S^{p-4}[log_2(2S)]^b` and displays `max(1, 2^q e^{-b}[b/(q ln 2)]^b)` with `q=4-p`, while its prose correctly says the maximum is at `S=1` for `b<=q ln 2` and at `S_*=exp(b/q-ln 2)>1` otherwise. The compact `max` is wrong because the interior expression, evaluated at the negative critical point `v_*=b/q-ln 2<0`, can exceed `1`. Correct statement:

    c_p^*(b) = 1                                        if b <= q ln 2,
             = 2^q e^{-b} [b/(q ln 2)]^b                if b > q ln 2.        (3.1)

**Proof.** Write `S=e^v`, `v>=0`; `f(v)=e^{-qv}(1+v/ln 2)^b`; `(ln f)'(v)=-q+b/[(1+v/ln 2)ln 2]`. For `v>=0`, `(1+v/ln 2)ln 2 >= ln 2`. If `b<=q ln 2`, then `(ln f)'<=-q+b/ln 2<=0`, strictly negative except boundary, so `sup=f(0)=1`. If `b>q ln 2`, the unique zero is `v_*=b/q-ln 2>0`, where `1+v_*/ln 2=b/(q ln 2)`, giving the second branch. The expression `e^{-qv_*}(...)` is strictly less than `1` only when `v_*>=0`, i.e. `b>=q ln 2`; at `b=q ln 2` both branches give `1`. ∎

**Counterexample to the `max` formula.** Take `p=0` (`q=4`), `b=2<4 ln 2`. True `c_0^*(2)=1`; the erroneous formula evaluates to `16 e^{-2}[2/(4 ln 2)]^2 = 4/(e^2 ln 2^2)=1.126730642257...>1` (certified by rational bounds in checks S3). A consumer using it would cite `(16+1)*1.1267...=19.154...` instead of the sharp `17` for `(R_0)=>(L_2^D)`. At `b=1` the same error gives `4/(e ln 2)=2.123...` instead of `1`.

**What survives.** All sample values quoted in earlier report (`c_0^*(1)=1`, `c_3^*(1)=1.061475690846...`, `c_0^*(3)=1.009122626436...`, `c_0^*(6)=4.073313900742...`) lie in the correct branch; the sharp forward constant `(16+2^p)c_p^*(b)` and all threshold `b>1` conclusions are unchanged. Only the compact `max` display and any consumer evaluating `c_p^*` below threshold must be corrected to (3.1).

---

## 4. Mass-gap and H2 consumer verdict (machine-checked closure)

**Typed graph.** Nodes: C15 hypothesis nodes `H_RP, H_RPD, H_LOG, H_UPT, H_RESP, H_CB0, H_CB1_PSI, H_CB1_BARE, H_AR0_REF, H_TOWER, H_TWOSTATE`; intermediate/consumer nodes `E_SEED, E1_SCALAR, CTL_SCALAR, WIGHTMAN`; forbidden targets `CONTINUUM_GAP, H2_DIAG, BP_LOC, SDPI, COHERENCE, FIBRE, C17_H2, WALL_II_MG`; missing bridge lemmas `WII_1, WII_2, WII_3`.

**Audited edges (proved or explicitly conditional):**
`H_RP -> H_RPD, H_LOG`; `H_RPD -> H_RP, E_SEED`; `H_LOG -> E_SEED`; `H_UPT -> E_SEED, H_RESP`; `H_RESP -> H_RP, H_RPD`; `H_CB0 -> E_SEED`; `H_CB1_PSI -> E_SEED`; `H_AR0_REF -> H_RP`; `E_SEED -> E1_SCALAR, CTL_SCALAR`; `E1_SCALAR -> WIGHTMAN`. `H_CB1_BARE`, `H_TOWER`, `H_TWOSTATE` have no E edge.

**Closure verdict (`PROVED` for the audited graph; checks S8).**

1. The reachable set from all C15 hypothesis nodes is `{H_RP, H_RPD, H_LOG, H_UPT, H_RESP, H_CB0, H_CB1_PSI, H_AR0_REF, E_SEED, E1_SCALAR, CTL_SCALAR, WIGHTMAN}`.
2. No forbidden target `CONTINUUM_GAP, H2_DIAG, BP_LOC, SDPI, COHERENCE, FIBRE, C17_H2, WALL_II_MG, WII_1..3` is reachable.
3. Negative controls: adding `E_SEED->CONTINUUM_GAP` or `E_SEED->H2_DIAG` makes that target reachable; deleting `H_RP->H_LOG` makes `H_LOG` unreachable from `H_RP`.

**Physical verdict (`OPEN`).** No theorem in the audited C15/C20 corpus proves a continuum mass gap or supplies `(H2)_diag`/Wall-II inputs. The three missing bridge lemmas remain `OPEN`: `WII_1` (terminal KP class -> uniform coarse block SDPI/H2), `WII_2` (scalar defect -> trace/FVC budget), `WII_3` (defect bound -> `BP_loc`/coherence/fibre). Positivity/reflection positivity alone does not supply coherence/fibre constants. The C17 `H2` node is orthogonal: `E` feeds C17 only through an independent continuation input, never as an H2 bound. Consumers must reject `UPT=>H2`, `E=>mass gap`, `(R_p)=>(H2)_diag`, `CB1=>mass gap`, and `tower=>E`.

**Scope locks on emerging sibling claims.** (i) Any KP-envelope direct-E cutoff (sibling earlier report) is an exact optimal threshold inside the inherited KP-envelope class `|G_M|<=K(a,theta)M^4 e^{-aM/4}`; it remains conditional on KP admission `(UPT_act)/(RR_diag)` and is not an actual-Wilson E proof. (ii) Any log-defect-to-E bridge (sibling earlier report) is conditional on `(L_b^D)` and the two-sided seed `|D_inf(l0)|<2/137`; `(L_b^D)` alone does not imply E (`log Z_r=const`). (iii) Mixed power-log two-weight formulas (sibling earlier report) are operator algebra; they do not supply the actual-Wilson defect bound. None of these changes the `OPEN` scope in Section 1.

---

## 5. Consumer decision procedure v2 (checklist)

To license `E` for a future actual-Wilson input, a consumer must exhibit **one** of:

1. **Log-defect route (preferred minimal target, E-L).** `(L_b^D)` for some `b>1` with explicit `C_D,gamma,L`, and `|D_inf(l0)|<2/137`; set `eps=2/137-|D_inf(l0)|`, `K_0=ceil((1/gamma)log_L(C_D w_b(l0)/eps))`.
2. **Power-defect route (E-P).** `(R_p^D)` (or `(R_p)` with `C_p^D=(16+2^p)C_p`) for some `p<4` and `|D_inf(l0)|<2/137`; `K_0=ceil((1/gamma)log_L(C_p^D l0^p/eps))`.
3. **UPT fork (E-U).** Either `(RR_diag)` with explicit `a,theta,K(a,theta),l0,N_0` and `K_0` from `x_safe`; or `(RESP)` giving `(R_0)` (no seed); never cite `(UPT)=>(R_0)=>E`.
4. **Two-box route (E-2).** Uniform `|rho_{N,K_0}(l0)|,|rho_{N,K_0}(2l0)|<=eps` and `|D_{K_0}(l0)|+17eps<=2/137` (at `D_{K_0}=0`, `eps<=2/2329`).
5. **Adjacent route (E-ADJ).** `(REF)+(AR_0)` and `K_0` as in Card E-ADJ.
6. **CB route (E-CB).** Conditional block-spin propagation with `CB1-psi*` (`psi_c+C<=g(x)`) or the exact X-region `2delta-C>=eps_c`; bare `<1/4097` or gap-`>=b` is not accepted.

For mass gap or H2 the decision is `OPEN`: supply an independent Wilson-specific lemma from `WII_1..WII_3` (H2) or a separate spectral/continuum-gap input. None of `(R_p),(L_b^D),(UPT),(CB0),(CB1),E`, towers, or any C15 theorem supplies one.

---

## 6. Certified computation

Run from repository root:

```sh
python3 the working archive report/checks.py > the working archive report/checks.log
tail -1 the working archive report/checks.log   # SUMMARY: PASS=75 FAIL=0
```

`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, reads no files. Sections:

- **S0** exact power constants `16+2^p`, `1/(16-2^p)`, products `17/15,9/7,5/3,3`, `2/137=15*(2/2055)`, two-box margins `5865/561289`, `2/2329`, CB1 budget identities `1/16781312`, `4093/274945015808`, `1/8192<1/4097`.
- **S1** exact integer cutoff certificates: log route `K_0=4` (`137^10<=2^76`, `137^10>2^57`) and power route `K_0=6` (`2466^5<=2^57`, `2466^2>2^19`).
- **S2** exact rational `e^4>54` Taylor certificate (and failure at `k<=8`), `e^4<55`, `32*4096*(4/a)^4=2^25/a^4`, corrected coefficient `16(1+t) in (16,32)` and `<=17 iff t<=1/16`, sample `x_safe(a=2,K=1)=29.58788...`, `K_0=6`.
- **S3** rational brackets for `e`, `ln 2`, erratum E-1: false `max` formula at `(p,b)=(0,2)` in `(1.12673064225717,1.12673064225718)` >1 vs true `c_0^*(2)=1`; false value >1 at `(0,1)`; interior samples `c_3^*(1)`, `c_0^*(3)` match stated brackets; derivative sign proof for `c_0^*(1)=1`.
- **S4** alternating eta-series brackets `zeta(2)/16 in (0.10280,0.10282)`, `zeta(3)/16 in (0.0751,0.0752)`, `zeta(4)/16 in (0.06764,0.06765)`; `(R_0)=>(L_1^D)` constant 17; residual-to-defect factor `20` at `S=1,b=2` in `(16,32)`.
- **S5** `log Z=+/-c` two-sided witnesses (`D=+/-1`, `rho=0`, `c>2/2055` threshold), one-sided failure `D_inf=-1<2/137`, two-box sharpness `17eps` at `(eps,-eps)` and `eps<=2/2329`.
- **S6** exact rational bracket `eps_c in (1.4902980201734e-8,1.4902980201735e-8)`, `g(x)>1/4097`, slack `1/(4096*4097)-eps_c in (0,5e-8)`.
- **S7** exact geometric weight sums `K(w0)=1/15`, `K(w_adapted)=1/8`, partial-sum check, adapted weight ratio `2^{-j}`.
- **S8** typed consumer graph closure, forbidden-target non-reachability, `CB1_BARE` no edge, `CB1_PSI` edge, tower sources no seed, and three graph-mutation negative controls.

All analytic inequalities use `Fraction`/integer certificates except explicitly labelled Decimal display (`x_safe`, `eps_c` bracket midpoint, `zeta` midpoint). Finite rational checks certify the stated algebra and bounds, not actual-Wilson estimates.

---

## 7. Line-locked source verdicts and ledger change

| Source | Statement locked / corrected | Verdict for consumers |
|---|---|---|
| earlier report REPORT.md Cards E-1/E-2/E-3, MG-1/H2-1, OP-1, O1-O8 | Consumer baseline; two-sided E correction O1; 17 two-box; WII-1..3 non-edge | `PROVED-CONDITIONAL` / `OPEN`; **Card E-3 coefficient/cutoff corrected here (E-2)** |
| earlier report REPORT.md Thm 1-4, eq. (2.1), lines 42-63, 102-163 | Minimal target `(L_b^D)`, two-weight `zeta(b)/16`, Smith barrier; compact `c_p^*` formula | **eq. (2.1) `max` display corrected to piecewise (E-1)**; theorems survive |
| earlier report REPORT.md Thm A-D, eq. (2.1), (2.2), (3.1)-(3.3) | Corrected finite-size coefficient `16(1+e^{-aM/4})<=32`, `C_resp` pieces, UPT fork, explicit `x_safe` | `PROVED-CONDITIONAL`; **propagated into Card E-U (E-2)** |
| earlier report REPORT.md Thm 1-2, eq. (1.4)-(1.5), Prop. 3-4, §6.2 | Sharp CB1 psi threshold, X-form boundary, gap counterexample, finite-box CB0 support | `PROVED` abstract / `QUALIFICATION`; **locked into Card E-CB (E-3)** |
| earlier report/293 tower-weight results | `K(w0)=1/15`, `K(w_adapted)=1/8`, tower ratio 1; all-weight defeat refuted | `PROVED` abstract; towers reach no E seed |
| earlier report scope card MG-1/H2-1; earlier report §6 | No C15/C20 edge to continuum gap or Wall-II/H2; missing WII-1..3 | `OPEN` physical; graph non-edge `PROVED` in checks S8 |

**Opening exploited -> result -> ledger status change.** Opening: earlier report consumer contract plus post-earlier report accepted C15 results. Result: Consumer Contract v2 (cards E-P/E-L/E-U/E-2/E-ADJ/E-CB/E-SEED), exact erratum E-1 piecewise `c_p^*(b)`, propagated corrections E-2/E-3, exact cutoff integer certificates, and machine-checked mass-gap/H2 non-edge closure. Ledger change: **C15-L8** consumer bridge upgraded to v2 with the minimal log-defect E route and corrected constants; **C15-L1/L5** consumer constants corrected; actual-Wilson leaves unchanged `OPEN` (no breakthrough claim is made). earlier report out.

*End of REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
