# C07-L1: actual-Wilson SDPI Gram proof chain, input independence, exact refined rates, and the precise open lemma

## Integrator card

| Field | Value |
|---|---|
| Exact claims / labels | **C07-L1 actual-Wilson all-f level-uniform Gram inequality and `(M1)-(M4)`:** **OPEN** for actual Wilson at `β_W>0` (top and intermediate rungs) and along tuning; the **only proved actual-Wilson window is `β_W=0`**, where the full chain holds exactly with `K_0=K_1=0, a=0, m=1, u=2, Γ_∞=1, C_B=1, ϖ=1/2` (`PROVED`, using quoted v7 Prop. 103(i)). **Complete shortest proof chain** from the abstract block algebra to Cor. 102 with every constant stated: `PROVED-CONDITIONAL` on the named open Wilson lemma O. **Input-independence/necessity theorem** for `(M1),(M2),(M3)`: **PROVED** by three exact rational scalar-block witnesses. **Refined chain rates:** Theorem-101 level-1 retention **PROVED**; constant-`u` benchmark optimum `Φ_ret=0.1103821305` at `m_c=(3+√17)/2` **PROVED**; full level-dependent backward-recursion optimum `t*=8.574477779266`, `ϖ*=0.116625178319` **PROVED algebra + NUMERICAL root**, with exact-rational certified lower bound `ϖ≥1/9=0.111111…`; old `0.06324573` is exact only for the coarse `min(ϖ_0,1/u)/Γ` Cor. 102 formula. **Errata:** earlier report false equality `β=β_0/(1−κ)` (inequality only); report “exact sharp rate `0.0632457`” overstatement; earlier report `1/(16e²)=4.229×10^{-3}` factor-2 wording. **Failing lemma:** Lemma O, with first non-derivable clause `(O2)` on intermediate non-Wilson rungs (diagonal coherence `C2-diag`). |
| Scope | Exact positive Hilbert-block operator algebra, exact rational scalar-block sharpness/independence, exact pushforward/Gram arithmetic, and conditional Cor. 102 propagation. Actual 4D `SU(2)` Wilson is proved only at `β_W=0` (product Haar). At `β_W>0` all of `(M1)-(M4)`, `(H1)` on all tori, and the diagonal-limit/regularity package remain `OPEN`. RP-Gaussian and U(1)-Villain facts are model/testbed obstructions only, never actual-Wilson counterexamples. |
| Constants | `C_B*(n)=(1+K_0/n)(1+rK_1/(n−K_1))`, `r=u/m=1+(1+a)/m`; threshold `K_1**=0.5941737946…` and `n^{-2}` threshold `2.0834488640…`; old `m*=1.400063625…`, `Γ_∞=6.5878852685`, `Φ_old=0.0632457319`; constant-`u` refined `m_c=(3+√17)/2=3.561552812809`, `Γ_∞(m_c)=4.5297186936`, `Φ_ret=0.1103821305` (factor `1.7453`); level-dependent `t*=8.574477779266`, `ϖ*=0.116625178319` (factor `1.8440`), certified rational feasible sequence at `t=9` gives `ϖ≥1/9`; gap `m_*=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)=(625/256)m_*`; `8/(625e²)=0.00173229…`, `1/(32e²)=0.00422923…`, `1/(16e²)=0.00845846…`; RP Gaussian `κ=675/3619`; BEE-1 `K_0=2B/(4−B)`. |
| Files | `REPORT.md`; `checks.py` → `checks.log` (pure Python 3 stdlib, 41 PASS / 0 FAIL; exact `Fraction` algebra and witnesses, 80-digit `Decimal` infinite products/root with analytic tail bounds). |
| One-line public summary | Complete proof chain for the actual-Wilson SDPI Gram target with exact constants: the chain closes at `β_W=0`, fails at the precisely named intermediate-rung lemma for `β_W>0`, its three scalar inputs are provably independent and load-bearing, and the Cor. 102 rate is exactly sharpened by Theorem 101 from `0.06325` to `0.11663`. |
| Opening exploited | report C12 sharp Gram chain (earlier report Thm 1/2/3/5/10; earlier report finite-`n` optimizer; earlier report exact `β(C_A)` threshold; earlier report/388 Lean attainer), the `(M1)`→BEE-1 reduction (earlier report), `(M2)`→`C2-diag` reduction (earlier report/earlier report), exact `SU(2)` leading coefficients (earlier report/earlier report), and Cor. 102/Theorems 100-101 as quoted in the core re-derivation. |
| Ledger item moved | **C07-L1**: shortest complete proof chain fixed; input independence proved; actual-Wilson `β_W=0` exact window proved; precise failing lemma O isolated; exact chain rate and constants sharpened (also feeds C07-L4 consumer constants). |

---

## 1. Verdict table

| Result | Label | Exact content |
|---|---|---|
| One-step Schur/Gram criterion | `PROVED` (earlier report quoted, rechecked) | For `C_A>α`: `S(n',n;C_A,C_B) ⇔ T−T_A/C_A−T_B/C_B≥0 ⇔ C_B≥β(C_A):=‖B_c^{1/2}S_A^{-1}B_c^{1/2}‖`, `S_A=A−C(D−C_A^{-1}I)^{-1}C^*`; `β≤β(C_A)≤β+δ²/(C_A−α)`. |
| Cross-leakage and Schur bound | `PROVED` | `δ²≤αβκ`; `β≤β_0/(1−κ)`. Equality `β=β_0/(1−κ)` is **false** in general: rational 4×4 example gives `β=2<8/3`. |
| Sharp closure `C_B*` and sharpness | `PROVED` | Under `α≤u_0=1+a`, `β_0≤1+K_0/n`, `κ≤K_1/n`, `u=u_0+m`, `r=u/m`: `S(n',n;u,C_B*(n))` with `C_B*(n)=(1+K_0/n)(1+rK_1/(n−K_1))`; scalar attainer hits the frontier exactly and every smaller `C_B` fails. |
| Input independence `(M1),(M2),(M3)` | `PROVED` (+ `COUNTEREXAMPLE` witnesses) | At `n=2,K_0=0,K_1=1,a=0,m=3/2`, `C_B*=8/3`. Violating only `(M1)` (`β_0=11/10`) gives frontier `44/15`; violating only `(M2)` (`κ=3/4`, `m=1`) gives `7>3`; violating only `(M3)` (`α=3/2`, `m=1`) gives `5>3`. No one input follows from the other two; each is load-bearing. |
| Exact product/optimizer old constants | `PROVED` algebra + certified brackets | Threshold brackets `0.5941<K_1**<0.5942`, `2.0834<K_1**^{(2)}<2.0835`; `7/5<m*<14001/10000`; `Γ_∞=6.5878852685`, `Φ_old=0.0632457319`. Valid but **not** the sharp rate of the full Theorem 101 chain. |
| Refined rate, constant `u` | `PROVED` | `ϖ≥min(ϖ_0,C_B*(n_0)/u)/Γ_∞(m)` (Theorem 101 retention). At benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `ϖ_0=1/2`: unique maximizer `m_c=(3+√17)/2`, `Φ_ret=1/(2Γ_∞(m_c))=0.1103821305` (exact `Γ_∞` bracket given numerically). |
| Refined rate, level-dependent `u_j` | `PROVED` algebra/global optimality + `NUMERICAL` root + exact rational lower certificate | Backward recursion `P_K=1`, `u_i=t/P_{i+1}`, `P_i=F_i(u_i)P_{i+1}`, root `P_0(t)=ϖ_0t` gives exact optimal uniform rate; benchmark `t*=8.574477779266`, `ϖ*=0.116625178319`; certified feasible rational sequence gives `ϖ≥1/9`. |
| Actual-Wilson `β_W=0` window | `PROVED` (quoted S(1,1) + exact algebra) | At product Haar `S(1,1)` holds (v7 Prop. 103(i)); hence `α≤1`, `β=1`, `δ²=κ=0`, `β_0=1`. `(M1)-(M4)` hold with `K_0=K_1=0,a=0`; `m=1,u=2` gives `S(2,1)`, `C_B=1`, `Γ_∞=1`, `ϖ=1/2` (old, refined, and level-dependent optima coincide). |
| Actual-Wilson `β_W>0` / tuning | `OPEN` | Lemma O below is unproved; no actual Wilson `(M1)-(M4)`, `(H1)`, or `(H2)` theorem exists. Strong-coupling top-step `C_B=1+O(β_W)` is not summable. |
| Failing lemma O | `OPEN` (precise statement, §6) | First non-derivable clause `(O2)` (`κ≤K_1/n` or `K_1/n²`) on intermediate non-Wilson rungs, equivalently diagonal coherence `C2-diag` plus uniform `α`; even top-rung `(O1)-(O3)` are open at `β_W>0`. |

## 2. Shortest complete proof chain for C07-L1

**Setup.** Let `T=[[A,C],[C^*,D]]>0` on `H_c⊕H_v`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, `A,D>0`, `S=A−CD^{-1}C^*>0`, `D_A=D−C^*A^{-1}C>0`. Define
`α=‖T^{-1/2}T_AT^{-1/2}‖=‖D_A^{-1}‖`, `β=‖B_c^{1/2}S^{-1}B_c^{1/2}‖`, `β_0=‖A^{-1/2}B_cA^{-1/2}‖`, `κ=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖`, `δ²=‖T_AT^{-1}T_B^{1/2}‖²`.

**(L0) Split/Gram dictionary.** By Def. 99, `S(n',n;C_A,C_B)` is `T−T_A/C_A−T_B/C_B≥0`. By earlier report Thm 1: `T−T_A/C_A>0 ⇔ C_A>α`; for `C_A>α`, `S(C_A,C_B) ⇔ C_B≥β(C_A)` where `β(C_A)=‖B_c^{1/2}S_A^{-1}B_c^{1/2}‖`, `S_A=A−C(D−C_A^{-1}I)^{-1}C^*`; and `β≤β(C_A)≤β+δ²/(C_A−α)`. (Proof: Schur complements in the `c` and `v` blocks; resolvent identity yields the upper bound.)

**(L1) Cross-leakage and Schur loss.** `β≤β_0/(1−κ)` and `δ²≤αβκ`. Proof of `δ²`: factor `D^{-1}C^*S^{-1}B_c^{1/2}=(D^{-1}C^*S^{-1/2})(S^{-1/2}B_c^{1/2})`; with `K=C^*A^{-1}C≤κA`, Woodbury gives `C^*S^{-1}C=K+KD_A^{-1}K`, hence `D^{-1}C^*S^{-1}CD^{-1}=D^{-1/2}M(I−M)^{-1}D^{-1/2}` for `M=D^{-1/2}KD^{-1/2}≤κI`; therefore its norm is `≤κ‖D_A^{-1}‖=κα`, and `δ²≤(κα)β`. This removes the older `/(1−κ)` leakage loss.

**(L2) Sharp per-step closure.** Assume `α≤u_0=1+a`, `β_0≤1+K_0/n`, `κ≤K_1/n` (`n>K_1`), choose `u=u_0+m` (`m>0`, `r=u/m=1+u_0/m`). Then
`C_B*(n)=(1+K_0/n)(1+rK_1/(n−K_1))` satisfies `S(n',n;u,C_B*(n))`.
Indeed `β+δ²/(u−α)≤β(1+(r−1)κ)≤β_0(1+rκ/(1−κ))≤(1+K_0/n)(1+rK_1/(n−K_1))`.
Sharpness: for rational `K_0,K_1,n,m,u` with `0<K_1<n`, the scalar block `A=(u−m)K_1(n−K_1)`, `C=K_1`, `D=n/[(u−m)(n−K_1)]`, `B_c=(1+K_0/n)A` has exact invariants `α=u−m`, `β_0=1+K_0/n`, `κ=K_1/n` and frontier exactly `C_B*(n)`; any smaller `C_B` fails (`checks.py §B`).

**(L3) Dyadic product.** For `n_i=2^i n_0` (`n_0>K_1`), `U_i(m)=C_B*(n_i;m)`, `Γ_K=∏_{i=0}^{K−1}U_i`, `Γ_∞=∏_{i≥0}U_i∈(1,∞)`: `logΓ_∞=∑_i[log(1+K_0/n_i)+log(1+rK_1/(n_i−K_1))]<∞`; `Γ_∞=G_0(K_0,n_0)∏_i(1+r x_i)/(1−x_i)`, `x_i=K_1/n_i`, `G_0=∏(1+K_0/n_i)` independent of `a,m`.

**(L4) Upward step and exact rate.** v7 Thm 100/101: from `BP(n_0,ϖ_0)` and `S(n_j,n_{j−1};C_{A,j},C_{B,j})`, `1≤j≤k`,
`BP(n_k,ϖ_k)` holds with `ϖ_k=min(ϖ_0/Γ_1, min_{1≤j≤k}1/(C_{A,j}Γ_{j+1}))`, `Γ_j=∏_{i=j}^k C_{B,i}`.

**(L5) Cor. 102.** With `C_{A,j}≤u`, `C_{B,j}≤U_j`, the displayed Cor. 102 coarse corollary gives `ϖ=min(ϖ_0,1/u)/Γ_∞`, and the separate diagonal-limit/regularity package gives `m_*=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)=(625/256)m_*`. This is the whole chain; steps L0-L4 are proved, L5 is conditional on Wilson inputs `(M1)-(M4)`, `(H1)` and the separate A′ package.

## 3. Independence and necessity of `(M1),(M2),(M3)`

At `n=2,K_0=0,K_1=1,a=0`, `u_0=1`. Take `m=3/2`, `u=5/2`, `r=5/3`, so `C_B*(2)=(1)(1+(5/3)/(2−1))=8/3`. Exact rational scalar blocks (`checks.py §C`):

| Missing input | `α` | `β_0` | `κ` | frontier `β+δ²/(u−α)` | vs `C_B*=8/3` |
|---|---:|---:|---:|---:|---|
| `(M1)` dropped (`β_0>1`) | `1` | `11/10` | `1/2` | `44/15` | `>` |
| `(M2)` dropped (`κ>1/2`), `m=1,u=2` | `1` | `1` | `3/4` | `7` | `>` `C_B*=3` |
| `(M3)` dropped (`α>1`), `m=1,u=2` | `3/2` | `1` | `1/2` | `5` | `>` `C_B*=3` |

In each row the other two bounds hold exactly and the closure constant `C_B*` fails. Hence none of the three scalar inputs is implied by the other two, each is load-bearing, and no proof of the chain can drop one without extra structure (e.g. joint correlations of `α,β_0,κ`).

## 4. Sharpening the chain rate: Theorem 101 retention and level-dependent optimization

The report chain plugged into the coarse displayed form `ϖ=min(ϖ_0,1/u)/Γ_∞`. Applying Thm 101 directly to the same constants is strictly better because the first-level `C_A` pays only the suffix product `Γ_2=Γ_∞/U_1`, not `Γ_1=U_1Γ_2`:

**Theorem R1 (constant-`u` retention; `PROVED`).** Under L2-L4 with `C_{A,i}=u` and `C_{B,i}=U_i(m)` for every level,
`ϖ≥min(ϖ_0,U_1(m)/u)/Γ_∞(m)`. Indeed the `j=1` term is `1/(uΓ_2)≥U_1/(uΓ_∞)` and `j≥2` terms are larger since `U_i≥1`; the `ϖ_0` term is `ϖ_0/Γ_∞`. Consequently whenever `1/u<ϖ_0<U_1/u` this strictly exceeds `min(ϖ_0,1/u)/Γ_∞`.

**Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `ϖ_0=1/2`.** Here `U_1(m)=2+1/m`, `u=1+m`. On `m≤m_c:=(3+√17)/2`, `U_1/u≥1/2=ϖ_0`, so `Φ_ret=1/(2Γ_∞(m))`; `Γ_∞` decreases in `m`, so this increases up to `m_c`. For `m>m_c`, `d/dm log Φ_ret=−1/[m(2m+1)]−1/(1+m)+(1/m²)∑_{l≥0}1/(2^{l+1}−1+1+1/m)<−1/[m(2m+1)]−1/(1+m)+1/m²<0` for `m≥2`. For `m<1`, `Φ_ret=1/(2Γ_∞(m))<1/(2Γ_∞(m_c))`. Thus `m_c` is the exact global optimizer on `m>0`:
`m_c=3.561552812809…`, `Γ_∞(m_c)=4.5297186936…`, `Φ_ret=0.1103821305…` (old `Φ_old=0.0632457319…` at `m*=1.400063625…`; factor `1.7453`). This also exceeds the old “leading exponential surrogate” `0.0757393` legitimately as an exact-product rate.

**Theorem R2 (full level-dependent optimum; `PROVED` algebra, root `NUMERICAL` + certified rational lower).** Allow `u_i=u_0+m_i>u_0`, `s_i=u_i/(u_i−u_0)=1+u_0/m_i>1`, `F_i(s_i)=(1+K_0/n_i)(1+A_i s_i)`, `A_i=K_1/(n_i−K_1)`. For a finite depth `K`, any choice satisfying L2 yields by Thm 101 the rate `ϖ_K({s_i})=min(ϖ_0/∏_{i<K}F_i, min_{i<K}1/[u_i∏_{j>i}F_j])`. Put `t=1/ϖ`. Define the backward recursion (all constraints binding):
`P_K=1`; for `i=K−1,…,0`: `u_i^{rec}=t/P_{i+1}`, `P_i=F_i(u_i^{rec}/(u_i^{rec}−u_0))P_{i+1}` (infeasible if `u_i^{rec}≤u_0`). Then:
- For any feasible sequence, backward induction gives `u_i≤u_i^{rec}`, `F_i(s_i)≥F_i(s_i^{rec})`, hence `P_0(s)≥P_0^{rec}(t)≥?` and feasibility `P_0(s)≤ϖ_0t` forces `P_0^{rec}(t)≤ϖ_0t`.
- `P_0^{rec}(t)` is strictly decreasing in `t`, `→+∞` at the lower feasibility edge, finite at `t→∞`, while `ϖ_0t` increases; so the unique root `P_0^{rec}(t*)=ϖ_0t*` is the exact minimal feasible `t`, attained by the recursion (all constraints equal `t*`). For the infinite tower, the limit `P_0(t)=lim_K P_0^{rec,K}(t)` yields the exact optimal uniform-in-`k` rate `ϖ*=1/t*`.

Benchmark `(0,1,2,0)`: `t*=8.574477779266…`, `ϖ*=1/t*=0.116625178319…` (factor `1.8440` over old), optimal margins `m_0=3.561553…`, `m_1=5.365460…`, `m_2=6.416532…`, …, `m_i→t*−1=7.574477…`. An explicit rational sequence (`m_0…m_{11}` rounded to `10^{-6}`, tail `m=75743/10000`) satisfies every finite- and tail-constraint at `t=9` in exact `Fraction` arithmetic, certifying `ϖ≥1/9=0.111111…` (`checks.py §D`). This certified rational lower bound alone exceeds the constant-`u` exact optimum `0.1103821305`.

Conditional gap constants at benchmark: old `m_*^{Cor102}=1.0956×10^{−4}`, `m_*^{imp}=2.6748×10^{−4}`; refined level-dependent `m_*^{Cor102}=2.020×10^{−4}`, `m_*^{imp}=4.932×10^{−4}` (same hypotheses, higher rate; strict `625/256` ratio unchanged).

## 5. Exact actual-Wilson window at `β_W=0`

At `β_W=0` (product Haar), v7 Prop. 103(i) gives `S(1,1)` for the actual Wilson measure on every dyadic split; equivalently `T−T_A−T_B≥0`. Exact consequences (using L0/L1 and quoted product-Haar `δ=0, κ=0, β=1, β_0=1`): `α≤1` (take `C_A→1^+` or directly `T−T_A/2−T_B=(T−T_A−T_B)+T_A/2≥0`), so `(M3)` holds with `a=0`; `(M1)` with `K_0=0`; `(M2)` with `K_1=0`; all torus/level/tuning uniformity holds trivially (the measure is independent of `β`). Choosing `a=0`, boundary `m=1−a=1`, `u=2` gives `C_B*(n)=1` for all `n`, `Γ_∞=1`, and `ϖ=1/2` in every formula: old `min(1/2,1/2)=1/2`; R1 `min(1/2,1/2)=1/2`; R2 recursion `F_i=1`, root `1=ϖ_0t ⇒ t=2, ϖ=1/2`, `u_i=2, m_i=1`. `checks.py §E` verifies all arithmetic and the `K_1=0` edge (`m*=1−a` boundary optimum). This closes C07-L1 for actual Wilson **at `β_W=0` only**.

## 6. Precise failing lemma for actual Wilson at `β_W>0`

**Lemma O (Open; level-uniform Wilson Gram inputs).** For the actual 4D `SU(2)` Wilson dyadic block-spin tower `μ^{(j)}_{k,L}` (`1≤j≤k`) along tuning `β_k→∞` on all legal tori `L∈L_k` (the Cor. 102 quantifiers), there exist constants `a≥0`, `K_0,K_1<∞`, `m>0` independent of `j,k,L` such that at every rung `j=1..k`:
- **(O1)** `β_{0,j}≤1+K_0/n_{j−1}` for all real gauge-invariant coarse `g`;
- **(O2)** `κ_j≤K_1/n_{j−1}` (or the strengthened `K_1/n_{j−1}²` branch);
- **(O3)** `α_j≤1+a`;
- **(O4)** `(O1)-(O3)` hold uniformly on every intermediate non-Wilson law `μ^{(j)}`, every torus and along tuning.

**Status and exact reductions (no new Wilson theorem; no counterexample to Lemma O itself).**
- At `β_W=0`, Lemma O holds as proved in §5. At `β_W>0`, none of O1-O4 is proved for actual Wilson.
- **O1** is equivalent to the averaged exterior estimate `BEE-1`: `D_{n'}(g)≤(B/n')Σ_{n'}(g)`, which implies `K_0=2B/(4−B)`; `B=0` at `β_W=0`. At fixed `β_W>0` only a boundary-layer/polymer sketch exists; v7 gives `C_B=1+O(β_W)` (non-summable).
- **O2** is the first non-derivable clause on intermediate rungs. A sufficient pair is diagonal coherence `C2-diag`: `∃C<∞`, `‖Σ_xw_x(g)‖²≤Cn'^2Σ_x‖w_x(g)‖²` for all coarse `g`, plus a uniform `α` bound; earlier report Prop. 1.3 gives `κ≤αR_coh/n'^4≤αC/n'^2`. Top-step `(X),(D)` with `R_{n'}=O(n'^4)` yields only `κ=O(β_W²)` independent of `n'`; the exact RP Gaussian block/fibre law has `κ=675/3619>0` independent of `n'` (proving positivity/RP/coarse-law alone cannot give O2; not a Wilson counterexample); intermediate `μ^{(j)}` are non-Wilson with no six-staple/polymer representation; the leading localized Wilson trial saturates `R_coh∼(7/5)n'^2`, consistent with `C2-diag` but not a proof. Hence **O2 on intermediate rungs is the precise failing lemma of the chain**.
- **O3** at `a=0` requires `α_j≤1` for actual Wilson at `β_W>0`, not proved (v7 gives `α≤1+O(β_W)`; strong-coupling trial `R_A<n/(n+1)+β_W²/[16(n+1)²]` stays below 1 but is only a lower bound). A fixed `a>0` absorbs `1+O(β_W)` at fixed small coupling, but not along `β_k→∞`.
- **O4** cannot be inferred from top-step strong-coupling bounds: the available `C_B=1+O(β_W)` iterates to `(1+cβ_W)^k→∞` (not `1+K/n` summable). The exact solvable compact `U(1)` Villain tower shows diagonal `(H1)` can hold while diagonal `(H2)` fails (abelian separator, not `SU(2)`); v7 Remark 123 states intermediate laws are non-Wilson. The `SU(2)` case remains `OPEN`.

**Close/refute criterion.** Proving O1-O4 (or O2 on intermediate rungs plus top-rung estimates) closes C07-L1 via §2 with the §4 rates; an actual-Wilson counterexample to an O-clause at the required quantifiers would falsify this certificate chain (not necessarily `(H2)`).

## 7. Errata / inherited-claim audit

1. **earlier report Lemma A equality:** “`β=β_0/(1−κ)`” is false for general blocks; only `β≤β_0/(1−κ)` holds (earlier report/195 already corrected; exact rational 4×4 witness `β=2<8/3`; conclusions unchanged because only `≤` is used). Also its proof line in the no-margin theorem uses the scalar equality; the inequality direction suffices.
2. **report “exact sharp conditional rate 0.0632457” overstatement:** `0.0632457319` is the exact optimizer only inside the coarse Cor. 102 formula `min(ϖ_0,1/u)/Γ_∞`. The full Cor. 102-Theorem 101 chain gives `0.1103821305` (constant `u`, exact at `m_c=(3+√17)/2`) and `0.116625178319` (level-dependent, exact recursion; certified `≥1/9`). The old “leading surrogate 0.0757393 is not a finite-product bound” is legitimately exceeded by the exact-product refined chain.
3. **earlier report `1/(16e²)=4.22923×10^{-3}` wording:** `1/(16e²)=0.00845846…` is the coefficient in `m_*^{imp}=ϖ/(16e²ℓ)`; its ideal maximum at `ϖ≤1/2` is `1/(32e²)=0.00422923…`; literal Cor. 102 ideal max is `8/(625e²)=0.00173229…` (earlier report/195 state the `1/(32e²)` ideal max correctly).
4. **Scope caveat (not algebra error):** the `a=0` benchmark in earlier report Theorem 10 assumes `α_j≤1`; at actual Wilson `β_W>0` this is unproved (use `a>0` for fixed small `β_W`). All old thresholds/brackets and `625/256` rechecked exactly (`checks.py §D`).

## 8. Files, reproducibility, labels

- `REPORT.md` (this report); `checks.py` → `checks.log`: pure Python 3 stdlib, no file reads, deterministic, **41 PASS / 0 FAIL**. Sections: `§A` exact scalar/4×4 block identities and strictness; `§B` attainer sharp frontier; `§C` independence witnesses; `§D` exact rational threshold/m brackets, old and refined rates, level-dependent root and exact-Fraction certified lower bound `1/9`; `§E` `β_W=0` window; `§F` BEE-1 arithmetic, RP Gaussian constants, dyadic summability, Thm 101 two-level check.
- Internal seeds read-only: report C12/C14 dossiers and earlier report/191/195/376/388 reports; `SDPI_GRAM_CLOSE`, `SDPI_GRAM_VERDICT`, `M1_ALLF`, `M1_OPERATOR`, `M2_LEAKAGE_PROOF`, `M2_COHERENCE`, `SDPI_SU2_COEFFS`, `CORE_REDERIVATION`, `U1_FAILURE_THEOREM`; C07 ledger/lanes/directives/dossier and sibling claims. No external files copied; external credit state unchanged (Shoal issues #8/#11; YM Lean package pin `319ecd5…` Apache-2.0; Alpöge-Sussman cite-only; KITP statements; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0).
- **Labels:** `PROVED` - L0-L4 abstract operator algebra, sharpness/attainer, input-independence witnesses, Theorem R1 and its benchmark optimum, R2 recursion/global-optimality algebra, exact `β_W=0` actual-Wilson window, exact rational brackets/certificate. `NUMERICAL` - infinite-product/root decimals `m*`, `Φ_old`, `Φ_ret`, `t*`, `ϖ*` (analytic tail bounds; root and lower certificate also exact-Fraction checked where stated). `PROVED-CONDITIONAL` - Lemma O ⇒ BP/gap propagation with §4 constants. `COUNTEREXAMPLE`/`ERRATUM` - strict `β` inequality 4×4 example, earlier report wording, rate-sharpness overstatement, factor-2 wording. `OPEN` - actual 4D `SU(2)` Wilson at `β_W>0`: `(M1)-(M4)`, `(H1)` all tori, A′ regularity, Lemma O, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
