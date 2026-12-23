# report - C16 Bridge/Consumer 2: master closure theorem, exact `B_eff` residual, infinite-dimensional tail obstruction, and consumer DAG

**Slot:** report · **Campaign:** C16 (`O4c/LOC2`, `c_2^\infty=B_L`, history independence, `B_eff`) · **Role:** B2 Bridge/Consumer · **Date:** 2026-12-23
**Files (all in `the working archive`):** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, no network); `checks_output.txt` (**SUMMARY PASS=62 FAIL=0**); `consumer_map.csv` (37 nodes, 39 edges); public candidate via `the release process/submit_public.py --wave report --slot report`.
**Labels (strict):** `PROVED` = algebra/combinatorics/analysis proved here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite arithmetic/float illustration only; `COUNTEREXAMPLE` = explicit model/abstract counterexample, never a counterexample to actual 4D SU(2) Wilson; `OPEN`.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson C16 targets remain `OPEN`.** `(O4c)`/`(LOC2*)` from literal printed Balaban/Smith alone, the actual Balaban `(M_0,R_G)`, `B_eff\le B_L`/`B_eff=B_L`, `(SI+)`, literal L10/E1, Smith `E`, and mass gap are all `OPEN`/`PROVED-CONDITIONAL` exactly on the named readings; **no top-tier/a candidate result or Clay claim**.

2. **Consumer-ready Master Theorem C16-CCT (`PROVED-CONDITIONAL`).** Combining the audited Opening-28 bundle (`(LOC2*)⇒(O4c)`, sharp kernel constants, 23 pairings/463 monomials, Lipschitz `c_2^{\rm loc}`) with the Opening-29 linear-source tail `V_{j+1}=M_0V_j+R_G+O(g_j^2)` gives, under a **capacity contraction** `\|M_0^a\|\le\rho<1` (or weighted decay) and uniform step/torus/history constants:
   `V_\infty=(I-M_0)^{-1}R_G`, `B_eff=c_2^\infty=c_2^{\rm loc}(V_\infty)`, history-independent and uniform in depth; the exact decomposition is
   ```
   B_eff - B_L = [c_2^0 - B_L] + L(V_inf) + Q(V_inf,V_inf),      c_2^loc(V)=c_2^0+L(V)+Q(V,V).
   ```
   With the `L_min+`/`(SI+)` bundle this gives T1 forward containment (`B_eff≤B_L`), T2 two-sided normal-form window (`B_eff=B_L`), and T3 literal `(E1)` only with transient centering `(T)`.

3. **Exact residual split / no structural implication (`PROVED` + `COUNTEREXAMPLE`).** The equality `B_eff=B_L` is equivalent to three logically independent clauses: **(R1)** pure-Wilson two-loop matching `c_2^0=B_L=17/(3π^4)\log L`, **(R2)** existence/value of `V_\infty=(I-M_0)^{-1}R_G`, **(R3)** feedback cancellation `L(V_\infty)+Q(V_\infty,V_\infty)=0`. `(O4c)/(LOC2*)` gives **only quantitative control** of `L,Q,c_2^{\rm loc}`, never (R1)-(R3). An exact contraction model with `λ=1/2, μ=1/50, ℓ=5/8` has `R_*=1/25`, `ℓR_*=1/40`, and realises `B_eff=1/8<B_L(13)` or `B_eff=9/40>B_L(13)` (`149/1000<B_L(13)<3/20`), while the local plaquette realises both feedback signs (`L(S_W)=-167/384,Q=1/8`; `L(S_W^2)=5/8,Q=0`).

4. **New infinite-dimensional obstruction (`PROVED`; `COUNTEREXAMPLE` in the abstract Hilbert tail class).** report's finite-dimensional weakening ("contraction is sufficient, not necessary; no visible eigenvalue `1`, no Jordan/unstable spectrum suffices") **does not lift to the infinite-dimensional Balaban/Smith tail space**. Explicit self-adjoint diagonal cascade on `ℓ²(ℕ)`, `M e_n=(1-2^{-n})e_n`, has spectrum `{1-2^{-n}}\cup\{1\}`, **no eigenvalue 1**, no Jordan blocks, no unstable eigenvalues; yet:
   - **(CE-1, source-driven from below)** `R_G=\sum n^{-(1+\alpha)/2}e_n`, `p_n=n^{-1-\alpha}/\zeta(1+\alpha)`, `0<\alpha<1`: `c_2(j)\uparrow c_2^\infty` pointwise, `\delta_j=c_2^\infty-c_2(j)=\Theta((\log j)^{-\alpha})`, hence the shooting residual is `-\Theta((\log N)^{1-\alpha})\to-\infty` (no `O_h(1)` two-sided window);
   - **(CE-2, initial-history from above)** `R_G=0`, `V_0=\sum v_ne_n`, `v_n=1/(\sqrt n\log n)\in\ell^2`, `L(v)=\sum v_nv_n`: `c_2(j)\downarrow c_2^0`, `\delta_j=\Theta(1/\log\log j)`, weighted residual `+\Theta(\log N/\log\log N)\to+\infty`; with `c_2^0=B_L` this **fails forward containment even though `B_eff=B_L` and `c_2(j)\to B_L` pointwise**.
   Therefore a consumer proof needs **capacity contraction** `\exists a,\rho<1:\|M_0^a\|\le\rho` (equivalently spectral radius `<1`) or an explicit weighted-summability/Dini condition, not spectral exclusion of `1` alone.

5. **No circularity / exact consumer wiring (`PROVED` graph check).** `consumer_map.csv` has 37 nodes, 39 edges, acyclic (topological sort verified). `O4c` does not reach `BEFF_ID/BEFF_EQ_BL/BEFF_LE_BL`; `LOC2*` reaches those only via the independent tail node `BEFF_ID` and independent `R1,R3`; `CAP_CONTRACTION→V_INF_RESOLVENT→C2_INF→BEFF_ID→BEFF_EQ_BL`; `T1/T2/T3/AVG_COBOUND` have **no path** to `UV_TRANSFER`, `SHOOT_UV`, `MASS_GAP_SEED_E`. `AVG_COBOUND` feeds only the Opening-32 weighted tower-sum sub-target.

6. **Certified checks (`62 PASS / 0 FAIL`).** `python3 checks.py` verifies: exact rational constants and Decimal enclosures (`B_L(13)\in[0.149213105997,0.149213105998]`, `149/1000<B_L(13)<3/20`); exact `1+3+1+3+15=23` pairings, `4+27+9+48+375=463` monomials (`101/362` split); contraction-model straddle and cohomology; local-plaquette signs; finite-truncation tail cascade identities and both CE-1/CE-2 growth laws; DAG acyclicity/ancestry.

7. **Audit deltas inherited/recorded.** (i) Printed RG2 Lemmas 1-2 support complex-`B` holomorphy; the missing `BP_RG2_COMPLEX_B.md` note only affected a factor `2` absorbable into `a'` (no mathematical gap). (ii) `N_b^3` is a pointwise-extremal artifact; row-sum Gaussian expectation is `O(N_b)` (sharp) and `N_b^2L_N^3` bounds improve constants only. (iii) `C2_UNIFORM`'s displayed `C'` formula is corrected to `C'=C+Bc_0-Ac_1`; `A'=A,B'=B` (the load-bearing part) is exact. (iv) report finite-dimensional Theorem A must be stated with capacity contraction when lifted to infinite dimension (our CE-1/CE-2); its `O(1/N)` oscillatory-rate wording is already superseded by report (bounded nonzero oscillatory constant).

---

## 1. Setting, exact objects, and constants

`G=SU(2)` fundamental; straight-path Balaban/Smith block flow with odd block factor `L\ge3` (Smith actual `L=13`), pinned Wilson normalization `u=g^{-2}=4x`, recursion `u_{j+1}=u_j-\beta^B_{j+1}(g_0,\dots,g_j)`. Exact two-term split (Smith Thm 4.1/4.8; quoted via `C2_RG`/`SHOOTING_ERROR`):
```
\beta^B_{j+1}=b_j+c_2^{(N)}(j)/u_j+r_j^{(N)},   |\sum_{j<N}b_j-A_LN|\le E,
|r_j^{(N)}|\le C_r u_j^{-2}(1+\log u_j)^M  (M=32 inherited; autonomous core M=0, report),
e_N:=u_0-h-A_LN=O_h(1)+\sum_{j<N} c_2^{(N)}(j)/u_j,
e_N-c_G\gamma_2\log N=O_h(1)+\sum_{m=1}^N (c_2^{(N)}(N-m)-B_L)/(h+A_Lm).
```
Constants:
```
c_G=11/(3\pi^2)=0.3715110067...,   c_*=17/(3\pi^4)=0.05817389944...,
gamma_2=c_*/c_G^2=51/121,           B_L/A_L=17/(11\pi^2)=0.1565872838...,
A_L=c_G\log L,                       B_L=c_*\log L.
```
Certified: `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `149/1000<B_L(13)<3/20`. The stale half-value `17/(22\pi^2)` is rejected (checks A).

Exact localized object: `c_2^{(N)}(j)=c_2^{\rm loc}(V_j)` with `V_j` the inherited normalized non-Wilson tail, and by the 23-pairing Wick formula
```
c_2^{\rm loc}(V)=c_2^0+L(V)+Q(V,V),   c_2^0=c_2^{\rm loc}(0),   L linear, Q symmetric bilinear.
```
Here `c_2^0` is the pure-Wilson 23-pairing mixed derivative (not in general equal to `c_2^\infty`; the Gaussian-determinant tail contributes `L+Q`).

---

## 2. Consumer-ready Master Theorem and exact residual

### 2.1 Named input bundles

**(Bundle O4 - Opening 28; `PROVED-CONDITIONAL` on named readings).**
- Printed Smith Thm 4.1(B1)-(B5), plus Balaban RG2 Lemmas 1-2 analyticity on the complex-`B` domain (1.34) and the B3(b) packaging (or residual `(A1-C)` if a strict OCR audit refuses the superscript reading);
- named local readings `(W),(H),(A),(TL)` plus `(B5')` giving `(LOC2*)`, and the derived tree-localization `(RW2)+(LOC5)` reading;
- external local input data of Theorem 4.1: constants `a,a',\vartheta,\varepsilon_1,E_0,B_0,\kappa,\delta,C_1` uniform in step/history/torus/g.
Consequences (`PROVED-CONDITIONAL`; exact constants audited report/248): `(O4c)` with
```
|Pi^{(2)}_{mu nu}(x)| <= C_5^{(2)} e^{-delta_1^{(2)}|x|_1},
delta_1^{(2)}=delta_0/2,
C_5^{(2)} <= (4A_0^2+9A_0^3)S^2+(27A_0^3+48A_0^4)S^4+375A_0^5S^6,
S=S_4(delta_0/2)=((1+e^{-delta_0/2})/(1-e^{-delta_0/2}))^4;
```
23 connected Wick pairings and `463=4+27+9+48+375` differentiated monomials (5 base factors max, 6 internal fluctuation indices, `463<=575<=1024`); torus split `|Pi^{T_l,2}-Pi^{(2)}|\le C_V^{(2)}e^{-\kappa_V^{(2)}\ell}` for `|x|_\infty\le\ell/4` with `\kappa_V^{(2)}=\min(\kappa_0/2,3\delta_0/16)` and inside-ball polynomial `O(\ell^8)` (exact `c_0\le2`; histogram `0:1524,1:622,2:37`); and the localized Lipschitz bound
```
|c_2^{loc}(V)-c_2^{loc}(V')| <= C_L ||V-V'||       (||V||,||V'|| <= 2E_adm).
```
The implication `(LOC2*)⇒(O4c)` is `PROVED-CONDITIONAL`; deriving `(LOC2*)` line-by-line from literal RG2/Smith B2/B5 is `PROOF SKETCH WITH GAPS` at `(W),(H),(A),(TL),(B5')`; unconditional actual-Wilson `(O4c)` is `OPEN`.

**(Bundle TAIL - Opening 29 linear-source cascade; `PROVED-CONDITIONAL` on Smith F1-F3/B3(c)-(d) readings).**
There are a real Banach tail chart `(E,\|\cdot\|)`, bounded `M_0\in\mathcal B(E)`, `R_G\in E`, `V_0\in E` in the admissible ball, and uniform constants such that
```
V_{j+1}=M_0V_j+R_G^{(j)}+E_j(V_j,g_j),   R_G^{(j)}=R_G+O(e^{-cu_j}),
||E_j(V,g_j)|| <= C_g g_j^2(1+||V||),
```
and one of:
- **(A-cap) capacity contraction:** `\exists a\ge1, 0<\rho<1` with `\|M_0^a\|\le\rho` (equivalently spectral radius `r(M_0)<1`; then `\|M_0^j\|\le C\rho^{\lfloor j/a\rfloor}`);
- **(A-W) weighted decay:** `V_\infty=(I-M_0)^{-1}R_G=\sum_{a\ge0}M_0^aR_G` exists in `E` and `\|V_j-V_\infty\|\le C(\rho_j+u_j^{-1}(1+\log u_j)^M)` with `\sup_N\sum_{j<N}\rho_j/(h+A_L(N-j))\le C_h<\infty` (e.g. `\rho_j=O((\log j)^{-1-\varepsilon})` at the Dini-safe rate; simple convergence alone is **not** sufficient, see §3).

**(Bundle MATCH - independent coefficient data, no structural source).**
- **(R1)** pure-Wilson two-loop matching: `c_2^0=B_L=17/(3\pi^4)\log L`;
- **(R3)** feedback matching: `L(V_\infty)+Q(V_\infty,V_\infty)=0` (for equality), or the combined sign inequality `(c_2^0-B_L)+L(V_\infty)+Q(V_\infty,V_\infty)\le0` (for `B_eff≤B_L`).
- **(Bundle T - Opening 30 `L_min+`, report):** `(L0)=(SI+)` step homogeneity `c_{2,k}\equiv c_2`, `b_k\equiv A_L`, fixed `F`; `(L1)` transformed one-step order-`g^4` expansion with `M=32` remainder; `(L2)` fixed-`F` contraction `Lip(F)\le\rho<1` on `B_r`, `O(1/u)` generation, domain `\delta_0=R_0-R_*\in B_r`; `(L3)` `B_eff=c_2(R_*)=B_L` or `≤B_L`; `(T)` transient centering `c_2(R_*-F^kR_*)\equiv B_L` for all `k` (needed only for T3).

### 2.2 Theorem C16-CCT (`PROVED-CONDITIONAL` on Bundles O4 + TAIL + MATCH)

Assume Bundle O4 (hence `(O4c)` and the localized Lipschitz bound), Bundle TAIL with either (A-cap) or (A-W), and the exact quadratic structure. Then:

**(1) Coefficient attractor and history independence.** `V_\infty` is well-defined in `E`, and with
```
c_2^\infty := c_2^{loc}(V_\infty)=c_2^0+L(V_\infty)+Q(V_\infty,V_\infty)
```
there are constants `C_0,C_1,C',M'<\infty` independent of depth `N`, step `j`, terminal `h`, torus, and initial history `V_0` in the admissible ball such that for every admitted exact-shooting history
```
||V_j-V_infty|| <= C_0(||V_0|| rho^{j/a}+u_j^{-1}(1+log u_j)^M)            (under A-cap),
|c_2^{(N)}(j)-c_2^\infty| <= C_1(||V_0|| rho^{j/a}+u_j^{-1}(1+log u_j)^{M'})       (M'=max(M,1)),
```
and under (A-W) the same with `\rho^{j/a}` replaced by `\rho_j+C u_j^{-1}(1+\log u_j)^M`. Consequently for every `N` and every pair of histories `V_0,\tilde V_0`,
```
|\sum_{j<N}(c_2^{(N)}(j)-\tilde c_2^{(N)}(j))/u_j| <= C_h ||V_0-\tilde V_0||,
(A_L/\log N)\sum_{j<N} c_2^{(N)}(j)/u_j \longrightarrow c_2^\infty     uniformly in history.
```
In particular `B_eff:=c_2^\infty` is depth-, step-, torus-, and history-independent; no `O(1)` history-dependent persistent shift remains; two histories differ in the shooting constant by at most `O_h(\|V_0-\tilde V_0\|/N)` in the linear-feedback contraction case (coboundary `a(\delta)=-\sum_{n\ge0}\ell(F^n\delta)`) or `O_h(\rho^{N/2}\|V_0-\tilde V_0\|)+O_h(\|V_0-\tilde V_0\|/N)` generally.

*Proof.* Under (A-cap), Neumann series gives `V_\infty=(I-M_0)^{-1}R_G` with `\|V_\infty\|\le C\|R_G\|`; unrolling `V_{j+1}=M_0V_j+R_G+E_j` and using `u_j\ge \max(h,c(N-j))` from the step margin gives the displayed `V_j` bound; then `|c_2^{loc}(V_j)-c_2^{loc}(V_\infty)|\le C_L\|V_j-V_\infty\|` yields the `c_2` bound. Splitting `\sum_{j<N}\rho^{j/a}/u_j` at `j=N/2` gives `O_h(1/N)` and the `u_j^{-1}(1+\log u_j)^{M'}/u_j` term is summable by the integral comparison `\int_h^\infty v^{-2}(1+\log v)^{M'}dv<\infty`. The history difference is linear in the same bounds. ∎

**(2) Exact residual decomposition (`PROVED` algebra).** With `B_eff=c_2^\infty`,
```
B_eff - B_L = (c_2^0-B_L) + L(V_\infty) + Q(V_\infty,V_\infty).
```
Hence `B_eff=B_L` iff (R1) and (R3); `B_eff≤B_L` iff `(c_2^0-B_L)+L(V_\infty)+Q(V_\infty,V_\infty)\le0`. The difference `B_eff-B_L` is invariant under tangent-to-identity `u\to u+c_0+c_1/u+\cdots` (with corrected `C'=C+Bc_0-Ac_1`), log changes `u\to u+a\log u` (transporting `B_L\to B_L+aA_L`), and tail-dependent coboundaries `u\to u+s(R)/u` (vanishing at fixed points). Pinning `u=g^{-2}=4x` is required when quoting `B_eff` alone.

**(3) Exact-shooting tuning consequences (`PROVED-CONDITIONAL`).** Let `u_j\ge U_*` with `U_*` satisfying the step margin `(NF4)` `(|B_eff|+\|\ell\|r+\|Q\|r^2)/U_*+C_rU_*^{-2}(1+\log U_*)^M\le A_L/2`. Then:
```
B_eff<B_L:  e_N-c_G gamma_2 log N = -((B_L-B_eff)/A_L) log N + O_h(1) -> -infty  (T1 forward containment);
B_eff=B_L:  e_N-c_G gamma_2 log N = O_h(1)                                        (two-sided pinning/window);
B_eff>B_L:  e_N-c_G gamma_2 log N = +((B_eff-B_L)/A_L) log N + O_h(1) -> +infty  (exit).
```
Adding Bundle T: CFN in `v=u+a(\delta)/u`, `a(\delta)=-\sum_{n\ge0}[c_2(F^n\delta)-B_eff]`, gives
```
v_{k+1}=v_k-A_L-B_eff/v_k+e_k,   |e_k|<=C v_k^{-2}(1+log v_k)^{32},
C=(9/4)2^{32}C_r+9A_LK+(9/2)Lip(a)C_psi+(9/4)|B_eff|C_a,
K=|B_eff|+(||ell||+||Q||r)r+C_a,  C_a=(||ell||r+||Q||r^2)/(1-rho),
```
T1 forward containment for `B_eff≤B_L`; T2 two-sided normal-form window for `B_eff=B_L`; T3 literal original-coordinate pointwise `(E1)` only with `(T)`; averaged coboundary bound `|S_N|≤C_avg/U_*`, `C_avg=3C_a+(2/A_L)Lip(a)C_\psi`.

### 2.3 No structural implication and exact rational straddle (`PROVED` / `COUNTEREXAMPLE`)

**Proposition 2.3 (structural non-implication).** In the exact analytic RG class
```
u'=u-A-(B_0+\ell R)/u,   R'=\lambda R+\mu,   c_2(R)=B_0+\ell R,
```
with `0<λ<1, μ>0, ℓ>0`, every structural/Wick/contraction/analyticity hypothesis (including a quadratic `c_2^{loc}` with `Q=0`, uniform boundedness, and `(A-RG)`) is satisfied, `R_*=\mu/(1-\lambda)`, `B_eff=B_0+\ell R_*`. Choosing `B_0` shifts `B_eff` arbitrarily across `B_L`; no argument from gauge invariance/Wick/23-pairing/`(O4c)`/contraction alone implies `B_eff≤B_L` or `B_eff=B_L`. Exact rational witness: `λ=1/2, μ=1/50, ℓ=5/8` gives `R_*=1/25`, `ℓR_*=1/40`; `B_0=1/10` gives `B_eff=1/8=0.125<B_L(13)`, while `B_0=1/5` gives `B_eff=9/40=0.225>B_L(13)` (certified straddle `149/1000<B_L(13)<3/20`; checks C). The local gauge-invariant plaquette model additionally realises positive and negative feedback (`L(S_W)=-167/384, Q=1/8`; `L(S_W^2)=5/8, Q=0`), and the 0D Gaussian determinant toy gives `c_2^\infty-c_2^0=5/4\ne0` (R3 is not identically zero).

**Consumer-ready statements (for public text / Lean):**
| ID | Statement | Label |
|---|---|---|
| `C16-O4C` | Under `(W),(H),(A),(TL),(B5')` + B1-B5 + complex-`B` reading: `(O4c)` with `δ1=δ0/2`, `κV=min(κ0/2,3δ0/16)`, `C5^{(2)}` bound, 23 pairings/463 monomials. | `PROVED-CONDITIONAL` |
| `C16-ATTR` | Under O4 + TAIL(A-cap or A-W): `V_inf=(I-M0)^{-1}RG`, `c2^inf=c2^loc(V_inf)`, uniform `c2(j)-c2^inf`, history-independent `B_eff`. | `PROVED-CONDITIONAL` |
| `C16-RESID` | `B_eff-B_L=(c2^0-B_L)+L(V_inf)+Q(V_inf,V_inf)`; equality iff (R1)&(R3); scheme-invariant. | `PROVED` algebra |
| `C16-TUNE` | Under C16-ATTR + step margin: `B_eff<,=,>B_L` gives T1 containment / two-sided window / exit; with `L_min+`: CFN, T2, T3 requires `(T)`, averaged `|S_N|≤C_avg/U_*`. | `PROVED-CONDITIONAL` |
| `C16-OBSTR` | Finite-dimensional spectral exclusion of eigenvalue 1 does not lift to infinite-dim tail space; capacity contraction or weighted decay is required for `O_h(1)` residual. | `PROVED` / `COUNTEREXAMPLE` (abstract class) |
| Actual Wilson | `B_eff≤B_L`, `B_eff=B_L`, `c2^inf=B_L`, actual `M0,RG`, `(O4c)` unconditional, L10/E1, mass gap. | `OPEN` |

---

## 3. Infinite-dimensional tail obstruction (new theorem and counterexamples)

### 3.1 Positive criterion (`PROVED`)

Let `E` be a Banach space, `M\in\mathcal B(E)`, `R_G,V_0\in E`, `L\in E^*` bounded, and `c_2(j)=c_2^0+L(V_j)` with `V_j=M^jV_0+\sum_{a<j}M^aR_G` (no noise). If `\rho(M)<1`, i.e. there exist `a\ge1, ρ<1` with `\|M^a\|\leρ`, then `V_\infty=(I-M)^{-1}R_G` exists, `V_j-V_\infty=M^j(V_0-V_\infty)`, `|c_2(j)-c_2^\infty|\le\|L\|\|V_0-V_\infty\|\rho^{\lfloor j/a\rfloor}`, and `\sum_{j<N}|c_2(j)-c_2^\infty|/(h+A_L(N-j))\le C_h\|L\|\|V_0-V_\infty\|/N+\text{const}\cdot\sum_{j<N}\rho^{j/a}/(h+A_L(N-j))=O_h(1)`. This is the Banach-space form of `(LIN)` needed by C16-CCT. Spectral radius `<1` is strictly stronger than "all eigenvalues have modulus `<1`" in infinite dimension when the spectrum accumulates at the unit circle.

### 3.2 Counterexample CE-1 (`PROVED`; abstract `ℓ²` tail class, not 4D Wilson)

Take `E=ℓ²(ℕ_{≥1};\mathbb R)`, `Me_n=λ_ne_n`, `λ_n=1-2^{-n}`. Then `M` is bounded self-adjoint with `\|M\|=1`, `σ(M)=\{1-2^{-n}\}\cup\{1\}`, point spectrum `\{1-2^{-n}\}`; **1 is not an eigenvalue**, there are no Jordan blocks, no eigenvalues `|λ|>1`. Fix `0<α<1`, set
```
p_n = n^{-1-α}/ζ(1+α),   a_n=b_n=\sqrt{p_n},   R_G=\sum_{n\ge1}a_ne_n\in\ell^2,
L(v)=\sum_{n\ge1}b_nv_n   (bounded, \|b\|_2=1),   R_0=0,   V_j=\sum_{a=0}^{j-1}M^aR_G.
```
Then `c_2(j)=c_2^0+\sum_n p_n(1-λ_n^j)` increases to `c_2^\infty=c_2^0+1`, and `\delta_j:=c_2^\infty-c_2(j)=\sum_n p_nλ_n^j`. Let `K=\lfloor\log_2 j\rfloor`.

*Upper bound:* split `n≤K` and `n≥K+1`. For `n≤K`: `λ_n^j≤\exp(-j2^{-n})≤\exp(-2^{K-n})`, so summing `p_{K-L}e^{-2^L}` over `L≥0` gives `\le C K^{-1-α}≤C'K^{-α}`. For `n≥K+1`: `λ_n^j≤1`, so sum `\le\sum_{n>K}p_n\le C''K^{-α}`. Since `K≥\frac12\log_2j`, `\delta_j≤C(\log j)^{-α}`.

*Lower bound:* for `n∈[K+1,2K]`, `j2^{-n}≤2^{K-n}≤1/2`, so Bernoulli `(1-x)^j≥1-jx` gives `λ_n^j≥1/2`; hence `\delta_j≥\frac12\sum_{n=K+1}^{2K}p_n≥cK^{-α}≥c'(\log j)^{-α}`. Thus `\delta_j=\Theta((\log j)^{-α})`.

*Weighted residual:* with `h,A_L>0`, `H_N=\sum_{m=1}^N(h+A_Lm)^{-1}=(1/A_L)\log N+O_h(1)`,
```
S_N:=\sum_{j=0}^{N-1}\delta_j/(h+A_L(N-j)).
```
For `j∈[N/2,N-1]`, `\log j\asymp\log N`, so `S_N\asymp(\log N)^{-α}\sum_{m=1}^{N/2}(h+A_Lm)^{-1}=\Theta((\log N)^{1-α})→\infty`. Therefore
```
W_N(c_2)-(c_2^\infty/A_L)\log N=O_h(1)-S_N=-\Theta((\log N)^{1-\alpha})→-\infty.
```
So `(A_L/\log N)W_N(c_2)\to c_2^\infty` (slope correct, pointwise convergence) but **no `O_h(1)` remainder holds**: the two-sided pinning/window conclusion of C2_UNIFORM (0.5)/report Theorem A fails under the weakened infinite-dimensional spectral hypotheses. Moreover for any fixed `a,\rho<1`, `\lambda_N^a>1/2` once `a<2^{N-2}` (checks E: values `0.7787` at `N=10,20` for `a=2^{N-2}`); thus no capacity contraction `\|M^a\|\leρ<1` with `a` independent of `N` holds for the truncations, explaining why the quantitative hypothesis is genuinely stronger than all eigenvalue conditions.

### 3.3 Counterexample CE-2: initial-history positive divergence (`PROVED`; abstract `ℓ²` tail class)

Same `M` (`λ_n=1-2^{-n}`), but `R_G=0`, `R_0=V_0=\sum_{n\ge2}v_ne_n` with `v_n=1/(\sqrt n\log n)\in\ell^2`, and `L(v)=\sum_{n\ge2}v_nv_n` (bounded; `b=v`). Then
```
c_2(j)-c_2^0=L(M^jV_0)=\delta_j:=\sum_{n\ge2}\frac{λ_n^j}{n(\log n)^2}>0,
c_2(j)\downarrow c_2^0  (pointwise, dominated by \sum p_n<\infty).
```
For `j=2^K`, `n≥K+1` gives `λ_n^j≥1/2` by Bernoulli, so `\delta_j≥\frac12\sum_{n>K}1/(n\log^2n)\asymp1/\log K\asymp1/\log\log j`. For `n≤K`, `λ_n^j≤e^{-2^{K-n}}` and `1/(n\log^2n)≤K^{-1}`, so that part is `\le CK^{-1}\sum_{L≥0}e^{-2^L}=O(K^{-1})`. Hence `\delta_j=\Theta(1/\log\log j)`. Consequently
```
\sum_{j<N}\delta_j/(h+A_L(N-j)) = \Theta(\log N/\log\log N) \to +\infty.
```
Setting `c_2^0=B_L` (or shifting by a constant) gives `B_eff=B_L` by the ratio criterion, `c_2(j)\downarrow B_L` pointwise, yet `e_N-c_G\gamma_2\log N\to+\infty`, so **forward containment (T1) fails for every fixed `O_h(1)` bound**, and the difference between the histories `V_0` and `0` diverges `+\Theta(\log N/\log\log N)`. This is the sharpest bridge warning: even `B_eff=B_L` plus pointwise convergence is insufficient for tuning without quantitative tail decay; the actual-Wilson proof must establish capacity contraction or a weighted-Dini bound on `V_j` (or directly on `c_2(j)-c_2^\infty`), not merely `B_eff` identification.

*Scope.* Both counterexamples are exact infinite-dimensional linear-cascade constructions in the stated `ℓ²` class. They are not 4D SU(2) Wilson maps, do not refute C2_UNIFORM Theorem (which assumes uniform `\|M_0^a\|\le C L^{-\alpha a}`), and do not refute actual Wilson; they isolate precisely the extra hypothesis needed to lift the finite-dimensional spectral weakening of report to the infinite-dimensional Balaban/Smith tail space.

---

## 4. Consumer chain, DAG, and no circularity

`consumer_map.csv` (+ checks F) records the 37-node/39-edge DAG. Key ancestry:
```
PRINTED_B1_B5 + WICK_23 -> LOC2_STAR -> O4C -> O4C_TO_L1 -> L1_ORL -> LMIN -> CFN -> T1/T2/AVG
SMITH_LIN_TAIL + CAP_CONTRACTION -> TAIL_CASCADE -> V_INF_RESOLVENT -> C2_INF -> BEFF_ID -> COEFF_MATCH
BEFF_ID + R1_PURE_MATCH + R3_FEEDBACK_MATCH -> COEFF_MATCH -> BEFF_EQ_BL / BEFF_LE_BL -> L3_COEFF -> LMIN
CFN + TRANSIENT_T -> T3_E1;  AVG_COBOUND -> OPEN_32_WEIGHTED_SUM
```
Verified facts (checks F): DAG acyclic (Kahn sort all 37 nodes); `O4C` does not reach `BEFF_ID`, `BEFF_EQ_BL`, or `BEFF_LE_BL`; `LOC2_STAR` does not reach `V_INF_RESOLVENT`, `CAP_CONTRACTION`, `R1_PURE_MATCH`, or `R3_FEEDBACK_MATCH`; removals of `BEFF_ID` disconnect `LOC2_STAR` from `BEFF_EQ_BL`/`BEFF_LE_BL`; `CAP_CONTRACTION→V_INF_RESOLVENT→C2_INF→BEFF_ID→BEFF_EQ_BL`; both `R1` and `R3` are ancestors of `BEFF_EQ_BL`; `O4C` reaches `T1_CONTAIN/T2_WINDOW` only via `L1_ORL/LMIN/CFN`; `T1/T2/T3/AVG_COBOUND/BEFF` have no path to `UV_TRANSFER`, `SHOOT_UV`, or `MASS_GAP_SEED_E`.

**What C16 moves / does not move for adjacent campaigns.** C16-CCT moves the conditional existence-side renormalization chain (`R1`-`R3` decomposition, coefficient attractor under capacity contraction, CFN/T1/T2/T3 synthesis) and the Opening-32 weighted tower-sum sub-target (`AVG_COBOUND`). It does **not** discharge `(O4c)` unconditionally, `(LOC2*)` print readings, `(SI+)`, `(L1)/(L2)`, `(R1)/(R3)`, actual `M_0,R_G`, `SHOOT`, `UV_TRANSFER`, `(I1)/(I2)`, `(CB0)/(CB1)`, `VOLUME_P0`, `E`, or mass gap. Public/Lean statements should use `C16-O4C`, `C16-ATTR`, `C16-RESID`, `C16-TUNE`, `C16-OBSTR` from §2.3 with labels exactly as tabulated; never state "`B_eff≤B_L` follows from O4c/contraction" or "`B_eff=B_L` follows from c2 convergence".

---

## 5. Certified computation, audits, and limits

**Run (from `the working archive`):** `python3 checks.py` → `checks_output.txt` **SUMMARY PASS=62 FAIL=0**, pure Python 3 stdlib (`fractions`, `decimal`, `math`), deterministic, no file/network reads. Sections: A constants/exact identities; B matching/monomial enumeration; C contraction-model straddle/cohomology/decomposition; D local-plaquette exact rationals; E finite-truncation cascade, CE-1/CE-2 asymptotics, capacity-contraction obstruction; F DAG acyclicity/ancestry. Exact `Fraction` checks verify all rational algebra; the asymptotic growth tables and finite `ℓ²` tail sums are `NUMERICAL` illustrations of the proved analytic bounds.

**Audit ledger (inherited, verified or flagged):**
- Complex-`B` holomorphy is printed in RG2 Lemmas 1-2 on the domain (1.34); the missing `BP_RG2_COMPLEX_B.md` is a textual red flag only, its `C_1→2C_1` factor absorbable into `a'`.
- `23` pairings and `463` monomials (not `437`/`63` or crude `575`) verified independently; Cauchy-min sharp constant `4/r_0` on `D_{r_0/4}` and `δ→δ/2` exponent sharp; `N_b` expectation is `O(N_b)` not `N_b^3`; `N_b^2L_N^3` improves constants only.
- `C2_UNIFORM` displayed `C'` erratum fixed to `C'=C+Bc_0-Ac_1` (`A'=A,B'=B` remains correct); report finite-dimensional Theorem A requires capacity contraction in infinite dimension (CE-1/CE-2); report already corrected its oscillatory rate to `O_h(1)` bounded nonzero.
- `B_eff` alone is scheme-dependent; `B_eff-B_L` is invariant under admissible `u`-reparametrizations with transported target; pin `u=1/g^2=4x`.
- External survey (report): no external 4D weak-coupling theorem supplies `M_0,R_G`, `B_eff≤B_L`, or `(O4c)`; all external comparators remain method/statement-fidelity only, with credits as in report (Shoal, an external public claim Apache-2.0 pin `319ecd52...`, Alpöge-Sussman cite-only no licence, Goldstein-Guevara Apache-2.0/CC-BY-4.0, Smith Zenodo CC-BY-4.0, etc.). No external files copied.

**Limits.** Everything proved here is exact algebra/combinatorics, an abstract Banach/`ℓ²` tail obstruction, finite-dimensional model-class counterexamples, or conditional implications from named Smith/Balaban readings. No unconditional actual 4D SU(2) Wilson estimate, existence novelty, mass gap, or a candidate result is claimed; Clay remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
