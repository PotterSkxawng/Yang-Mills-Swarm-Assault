# report - R1 Red-Team: Opening 9 (R3 all-N closure impossibility and block-factor trade-off)

**Slot:** report (R1 Red-Team, Opening 9) · **Wave:** report · **Date:** 2026-12-23
**Inputs audited (read-only):** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `the working archive`, `the working archive` (+ `checks.py` E5), `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, and sibling report Opening-9 drafts an earlier working report, an earlier working report (for adversarial audit; not copied).
**Labels:** `PROVED` (complete proof or exact finite algebra/formal germ), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERROR`, `OPEN`. No toy/formal-germ/reduced-model statement below is an actual 4D SU(2) Wilson theorem. Actual coarse-action membership `(CB0)/(UCM)` and the Clay mass gap remain `OPEN`.

---

## 0. Verdict card (one screen)

1. **Actual 4D SU(2) Wilson problem unchanged: `OPEN`.** Every positive result here is an exact formal-power-series/analytic-germ statement about the one-step 2×2 straight-path blocked single-plaquette marginal, exact finite enumeration/spin-network algebra, or an abstract finite-dimensional closure obstruction. No actual Wilson membership, no (H2)/(CB0), no mass gap.

2. **Exact `m_4/t^{16}` is `PROVED` independently:**
   \[
   m_4(t):=E_{\rm exact}[\chi_{j=2}(W_P)]=E[U_4(W_P)]=\frac{t^{16}}{41\,472\,000}+O(t^{18}),\qquad t=2r_1(\beta)=\frac{\beta}{2}-\frac{\beta^3}{48}+\cdots,
   \]
   equivalently `[t^{16}]m_4=5r_4(t)^4|_{t^{16}}=5/120^4=1/41472000`. The sibling drafts earlier working reports obtained the same value; this report **fills their open amplitude check** by proving the planar `b×b` all-spin-`j` spin-network integral is
   \[
   J_j(b)=\int\chi_{j}(W_{\partial b\times b})\prod_{f\in b\times b}\chi_j(U_f)\,dU_{\rm links}=d_j^{\,1-b^2},\qquad d_j=2j+1,
   \]
   for **all** `j,b` (link integration of two spin-`j` loops at every link; `V=(b+1)^2`, `L=2b(b+1)` gives `d_j^{V-L}=d_j^{1-b^2}`). For `b=2`, `j=1/2,1,3/2,2` this gives `1/8,1/27,1/64,1/125`; independent Haar Monte Carlo gives `0.1261(7), 0.0383(7), 0.00823(74)` (**NUMERICAL**, matches `1/8,1/27,1/125`; n=4 at 2σ). Consequently
   \[
   m_n(t)=(n+1)r_n(t)^4+O(t^{4n+2})=c_n\,t^{4n}+O(t^{4n+2}),\qquad
   c_n=\frac{1}{(n+1)^3(n!)^4}\quad(n\ge1),
   \]
   with `c_1=1/8, c_2=1/432, c_3=1/82944, c_4=1/41472000`. The equality/minimal-support argument (boundary-link incidence count) is `PROVED` (see §2); only the planar 4-face configuration contributes at cost `4n`.

3. **All-N closure impossibility for `N`-coupling character exponential families: `PROVED` formal germ, and the earlier working reports mechanism audits clean.** Exact leading log-density coefficients `γ_n(t)=A_n t^{4n}+O(t^{4n+2})` have `A_n=[z^n]\log C(z)`, `C(z)=Σ_{n≥0}c_n z^n={}_0F_3(;2,2,2;z)`. Matching `m_1,…,m_N` forces the truncated family to predict `m_{N+1}^{pred}=c_{N+1}-A_{N+1}` at order `t^{4(N+1)}` versus exact `c_{N+1}`, so mismatch `=-A_{N+1}`. Exact values verified here: `A_1=1/8`, `A_2=-19/3456`, `A_3=31/82944`; N=1 `m_2^{pred}/m_2^{exact}=(1/128)/(1/432)=27/8`; N=2 ratio `-30`; N=3 ratio `(347/11943936)/(1/41472000)=43375/36` (**PROVED** exact Fractions). `A_n≠0` for every `n` follows from `C∈LP_+` (Hurwitz 1890; Sokal JMAA 515 (2022) 126432 Thm 1; external theorem cited, not re-proved here; credited). Without LP+, entire order `1/4` only proves infinitely many `A_n≠0`. **Red-team caveat:** the phrase “moment/Hankel rank obstruction” is *not* the operative mechanism for exponential families - see §4.

4. **`β^{10}` bent-pair coefficient and the report “factor 1024” flag: report is CORRECT; the flag is an `ERROR` (`COUNTEREXAMPLE` to report checks.py E5).**
   `r_1=I_2/I_1=β/4-β^3/96+β^7/23040-…` (**not** `β/2`). Hence
   \[
   E_{\rm fine}[\chi_{1/2}(W_B)]-\tfrac12 a_1(\beta)^2=6r_1^{10}+O(\beta^{12})=\frac{3}{524288}\beta^{10}+O(\beta^{12})=\frac{3}{512}t^{10}+O(t^{12}),
   \]
   with bent total `β^{10}` coefficient `-7/1572864` and `½a_1^2` coefficient `-1/98304=-16/1572864`, difference `9/1572864=3/524288`. report §4 item 6 / `checks.py` E5 used `r_1~β/2` and printed a spurious factor-1024 discrepancy; the real `1024` is only `t=2r_1` vs `β` conversion. **Terminology correction:** this is the connected **bent two-coarse-plaquette observable**, not the covariance of two separate plaquette characters. Adjacent/diagonal `χ_1` pair covariance vanishes through `t^{12}` and therefore at `β^{10}` (`0`); first possible connected term cost `≥14` remains `OPEN`. Stale earlier working reports `t^8/288=β^8/73728` is retracted.

5. **All-`b` trade-off `(2/3)^{b²-1}`: exact to leading germ for all `b`, with one honest proof gap.** The exact planar `b×b` amplitudes are `a_1^{planar}=d_{1/2}^{1-b²}(d_{1/2}r_1)^{b²}=2r_1^{b²}` and `a_2^{planar}=3^{1-b²}(3r_2)^{b²}=3r_2^{b²}` (**PROVED** all `b` by `J_j(b)=d_j^{1-b²}`). Single-Wilson matching `2r_1(β_eff)=a_1` gives `a_2^{exact}/a_2^{Wilson}=(2/3)^{b²-1}` (`b=2:8/27`, `b=3:256/6561`, `b=4:(2/3)^{15}`), and cumulative per-`ln S` mismatch `(b²-1)/ln b` is strictly increasing for `b≥2` (`f'(b)=(2b²ln b-b²+1)/(b ln²b)>0`), so `b=2` optimal. **Red-team gap:** report asserts `a_2=3r_2^{b²}+O(β^{2b²+2})` for all `b`; potential nonplanar all-spin-1 supports of degree `<2b²` are excluded here by boundary-incidence counting for `b=2` (equality=flat block, **PROVED**) but for `b≥3` only by an incomplete minimality sketch (`b=3` coverage bound gives `F≥8` vs `b²=9`, degree `16<18`; exclusion of folded/capped minimal configurations not proved). Formula is `PROVED-CONDITIONAL` on the planar minimal-support lemma for `b≥3`; `PROOF SKETCH WITH GAPS` as an all-b theorem.

6. **Independent surface enumeration (`surf_audit.py`, **PROVED** finite enumeration).**
   - Single coarse plaquette boundary, `L=2`: boundary-anchored cores `{4:1, 8:16, 10:40}`; targeted cube-link attachment (`flat area-4 + disjoint unit cube sharing a link`, area `4+6=10`) yields total area counts `{4:1, 8:16, 10:96}`, independently matching the corrected earlier working reports/earlier working reports support count `1,16,96` (the amplitude distribution `16×1/512+80×1/128` and sums `1/8,1/8,21/32` are quoted from earlier working reports/report, not re-evaluated here). report's printed single-plaquette area-10 table (`16×1/512 + 24 degree>2 =40`) is **stale/incomplete** relative to the corrected 96 supports (it missed the 60/56 cube-linked degree-4 class); its bent-pair counts are unaffected because flat bent area is 8 and `8+6=14>10`.
   - Bent orthogonal pair: exactly `1` area-8 support (`V=15,E=22,2^{V-E}=1/128`) and `3` area-10 supports (`V=17,E=26,2^{V-E}=1/512`), all link-degree 2; coplanar adjacent pair: exactly `1` area-8 support, no area-10 support. This independently confirms report Theorem 2 counts/amplitudes and report coplanarity.

7. **Series reconciliation (`PROVED` through β^14; full β^16 `OPEN`/conditional).** Corrected `m_1(t)=t^4/8+t^8/8+21t^10/32+77t^12/512+89t^14/64+O(t^16)`, `m_1(β)=β^4/128-β^6/768+β^8/1536+509β^10/1105920-165277β^12/849346560+1515833β^14/11890851840+O(β^16)` (all verified exact by composition in `checks.py`). earlier working reports area12/14/16 evaluator errors and report missed area-10 supports are confirmed stale. report vs report full `β^{16}` discrepancy is scope, not contradiction: all-half `-4103867/11415217766400` (report exact) + report mixed-spin cost-16 terms (`(10/81)t_1^6t_{1/2}^4`, `(3/256)t_{3/2}t_{1/2}^{13}`) gives `-3427667/11415217766400` (report; numerical MC confirmation), while report wrong higher-spin gives `+5126635471/24965081255116800`. Full β^16 is `PROVED-CONDITIONAL` on the two mixed-spin amplitudes (Gram re-evaluation not performed here; MC is `NUMERICAL`, not exact proof).

---

## 1. Conventions and exact source reconciliation

SU(2) characters `U_n(cosθ)=sin((n+1)θ)/sinθ` (spin `j=n/2`, dim `n+1`), Haar orthonormal `⟨U_a,U_b⟩=δ_ab`, `U_aU_b=Σ_{c=|a-b|,step2}^{a+b}U_c`. Wilson density `q=Σ(n+1)r_nU_n`, `r_n=I_{n+1}/I_1`, `c_n=2I_{n+1}/β`, `t=2r_1`, `t_n=(n+1)r_n`. Character moments `m_n=E[U_n]`. Exact blocked `L=2` marginal is expanded as
\[
m_n(t)=\sum_{S,j_f} W(S,\{j_f\};j=n/2)\prod_f d_{j_f}r_{2j_f}(\beta),
\]
with `W` the SU(2) spin-network integral; cost in `t` is `Σ_f 2j_f`.

**Stale vs corrected values (audited):**

| object | stale | corrected (`PROVED` here from corrected inputs) |
|---|---|---|
| `m_1[t^10]` | report `3/16` | `21/32` |
| `m_1[β^10]` | report `11/4423680` | `509/1105920` |
| `m_1[β^12]` | report `-3277/849346560`; report `-164737/849346560` | `-165277/849346560` |
| `m_1[β^14]` | report `1542923/11890851840` | `1515833/11890851840` |
| area-10 support count | report `36` | `96` (`16×1/512 + 80×1/128`) |
| `λ_1[t^10],λ_1[t^12]` | report `3/16, 943/6912` | `21/32, 2093/13824` (report) |
| `λ_2[t^12]` | report `-4483/311040` | `-2399/155520` (report); kills unchanged |
| bent `β^10` flag | report factor 1024 | false alarm; `3/524288` correct |
| report single-plaquette area10 table | `16+24=40` | stale; `96` total (bent pair counts unaffected) |

Full `β^{16}`: all-half exact `-4103867/11415217766400`; adding report mixed-spin terms gives `-3427667/11415217766400`; report's wrong higher-spin amplitudes give `+5126635471/24965081255116800`. The present red-team did not re-evaluate the two mixed-spin spin networks with an exact Gram evaluator; treat full β^16 as `PROVED-CONDITIONAL`/`NUMERICAL` MC evidence (report) and all-half as `PROVED`. None of the `m_4/t^{16}` or N=1,2,3-kill results below depends on the uncertified full β^16 coefficient of `m_1` (subleading `λ` corrections enter at odd mod-4 `t`-orders and cancel at `t^{4(N+1)}`).

---

## 2. Exact `m_4/t^{16}` and the planar amplitude (proof)

**Lemma (planar `b×b` spin-`j` amplitude; `PROVED` all `b,j`).** Let `P` be a `b×b` planar block of fine plaquettes with boundary loop `∂P`. Then
\[
J_j(b):=\int_{SU(2)^{L}}\chi_j(W_{\partial P})\prod_{f\in b\times b}\chi_j(U_f)\,dU_{\rm links}=d_j^{\,1-b^2},\qquad d_j=2j+1.
\]
*Proof.* Every fine link of the planar block lies in exactly two loops among the `b²+1` loops (boundary + faces): boundary links lie in the boundary loop and one face; internal links lie in two faces. For a single link, the Haar integral of two spin-`j` representation matrices `D^j⊗D^j` maps to the unique invariant tensor in `V_j⊗V_j` (multiplicity one), with normalization `1/d_j` (Peter-Weyl orthogonality). Contracting the resulting invariant pairings through the lattice graph gives `d_j` raised to the number of closed index cycles; the cycles are in bijection with the `V=(b+1)^2` lattice vertices of the `b×b` grid, so the integral is `d_j^{V-L}`, `L=2b(b+1)` links. Hence `V-L=1-b^2`. ∎
(For `b=2`: `J_{1/2}=1/8`, `J_1=1/27`, `J_{3/2}=1/64`, `J_2=1/125`. Exact published values for the first three match; `J_2=1/125` is confirmed by independent Haar MC `0.008234(743)` over 2M samples in `mc_Jj.c`.)

**Theorem (`PROVED`).** For every `n≥1`,
\[
m_n(t)=c_n t^{4n}+O(t^{4n+2}),\qquad c_n=\frac{1}{(n+1)^3(n!)^4}.
\]
In particular `[t^{16}]m_4=1/41472000`.

*Proof.* At each of the `8` boundary links of the coarse `2×2` loop, the boundary insertion spin `j_b=n/2` must occur in the tensor product of incident face spins (triangle inequality), so the sum of incident face spins is `≥n/2`. Summing over the 8 boundary links gives `4n ≤ Σ_f d_f j_f`, where `d_f∈{0,1,2}` is the number of boundary links met by face `f`. A fine plaquette meets at most two boundary links, and exactly two only for the four in-plane corner faces of the planar `2×2` block; hence `2Σ_f j_f ≥ Σ_f d_f j_f ≥ 4n`. The `t`-cost is `Σ_f 2j_f`, so cost `≥4n`; equality forces `S` to be exactly the four corner faces with `j_f=n/2` each. There the contribution is `J_{n/2}(2) · ((n+1)r_n)^4|_{t^{4n}} = (n+1)^{-3}(t^n/n!)^4 = c_n t^{4n}`. Since `m_n(t)` is even in `t` (the `8`-link coarse plaquette holonomy is invariant under the center sign flip; `m_n(-β)=m_n(β)` and `t(-β)=-t(β)`), the next power is `≥4n+2`. ∎

*Red-team remarks:* (i) report's Lemma 1 left the `n=4` flat amplitude `[verify n=4]`; the lemma above proves it for all `n,b` and also validates report's `a_2=3r_2^{b²}` planar term. (ii) report's `m_4` structural proof is correct; its statement that "at each boundary link the adjacent fine face must carry representation U_4" is the `k=1` special case of the incidence bound (for higher `n` one could have multiple faces per link, but cost `≥4n` forces the single planar face). (iii) `m_4` here is `E[U_4]=E[χ_{spin 2}]`; do not confuse with the ordinary fourth moment `E[x^4]`.

**N=3 closure check (`PROVED` Fractions).** The `N`-coupling exponential closure matching `m_1,…,m_N` through leading order predicts `m_{N+1}^{pred}=c_{N+1}-A_{N+1}`. Exact:
`A_1=1/8`, `A_2=-19/3456`, `A_3=31/82944`; `m_4^{pred}[t^{16}]=c_4-A_4=347/11943936`, `m_4^{exact}=1/41472000`, ratio `43375/36`; mismatch `-A_4=+43339/1492992000`. `checks.py` verifies these exact Fractions; the mod-4 parity argument above shows subleading even `λ` corrections cannot alter the `t^{4(N+1)}` coefficient.

---

## 3. All-N exponential closure and the log-density coefficient

Write `q(t,x)=1+Σ_{n≥1}m_n(t)U_n(x)`. In the character algebra, the top-fusion quotient `U_aU_b≡U_{a+b} (mod lower)` gives
\[
\log q(t,x)=\mathrm{const}(t)+\sum_{n\ge1}\gamma_n(t)U_n(x),\qquad
\gamma_n(t)=A_n t^{4n}+O(t^{4n+2}),\quad A_n=[z^n]\log C(z),
\]
`C(z)=Σ_{n≥0}c_n z^n={}_0F_3(;2,2,2;z)`. Proof of `γ_n` formula: a product of `r` factors `U_{m_i}` contains `U_n` at top degree only if `Σm_i=n`; its `t`-order is `≥4Σm_i=4n`; hence the`t^{4n}U_n` coefficient is `[z^n]Σ_r (-1)^{r+1}(Σ_{j≥1}c_jz^j)^r/r=[z^n]\log C(z)`. No subleading `λ` or moment coefficient enters at order `t^{4n}` because all series are even in `t` (`4n+2` would change total mod 4 and cannot reach `4n` from smaller leading indices without adding a fractional `1/2`).

**All-N theorem (`PROVED` with cited external input).** Fix `N≥1`. No `N`-coupling character exponential family `q_λ∝exp(Σ_{k=1}^N λ_k(t)U_k)` with `λ_k∈R[[t]]` matches all exact moments `m_n(t)` through order `t^{4(N+1)}`; if it matches the first `N` moments, its `m_{N+1}` prediction differs at order `t^{4(N+1)}` by `-A_{N+1}`. If `C∈LP_+` (`0F3(;2,2,2;z)` has only real negative zeros by Hurwitz 1890 / Sokal 2022 Thm 1), then `C(z)=∏(1+z/r_j)`, `r_j>0`, so `A_n=(-1)^{n+1}n^{-1}Σr_j^{-n}≠0` for every `n`, giving impossibility for every `N`. Independently, entire order `1/4` implies `log C` is not a polynomial, hence infinitely many `A_n≠0`, enough to exclude matching **all** moments by any finite `N` (without needing every `A_n≠0`). External input credited: A. D. Sokal, JMAA 515 (2022) 126432, Thm 1 (attributing Hurwitz 1890); not re-proved here.

**Red-team audit of the “moment/Hankel rank obstruction” route (`PROVED` scope corrections).**
- The exact blocked single-plaquette law has a strictly positive density `q(t,x)>0` on `x∈(-1,1)` for sufficiently small real `t≠0` (for `|t|` small, `|Σ_{n≥1}m_n(t)U_n(x)|<1/2` uniformly since `m_n=O(t^{4n})`), hence full support; all ordinary Hankel matrices `H_N=(μ_{i+j})_{0≤i,j≤N}`, `μ_k=E[x^k]`, are positive definite (`det H_N>0`) and the Hankel rank is infinite. So finite-support/≤N-point (rank-`N` Hankel) closures cannot match the exact marginal. **BUT** a finite-coupling exponential family `exp(Σ_{k=1}^Nλ_kU_k)` also has a positive density on the full interval, infinite Hankel rank, and infinite-support measure! Therefore **Hankel rank does NOT prove non-closure of finite exponential families**; the operative obstruction is the graded log-density coefficient `A_{N+1}` above. Any claim that a rank/Hankel determinant argument alone kills finite-N exponential closures is a logical gap.
- Finite **character-degree density** closure `q_N=Σ_{n≤N}a_nU_n` is killed more directly (`PROVED`): orthogonality forces `m_{N+1}=0`, while exact `m_{N+1}=c_{N+1}t^{4(N+1)}+...≠0`; our general formula `c_n=1/((n+1)^3(n!)^4)` supplies every `N`.
- Finite **moment-prefix** closure (moments `m_0..m_N`) is non-unique: report's explicit positive `q_0,q_1` with equal first two character moments and different `m_3`/ring trace `X_2` is a valid abstract `COUNTEREXAMPLE` to prefix-determinacy (not to Wilson). Our `m_4` computation adds one more exact nonzero target moment, not a determinacy theorem.

---

## 4. `β^{10}` pair covariance / bent pair; correction of report E5

**Exact series (`PROVED` Fractions in `checks.py`).**
`r_1(β)=β/4-β^3/96+β^5/1536-β^7/23040+…`; `t=2r_1=β/2-β^3/48+…`.
Bent orthogonal union `B=∂P_1+∂P_2` (12-fine-link cycle):
- `E_bent=2r_1^8+6r_1^{10}+O(β^{12}) = β^8/32768 -7β^{10}/1572864+O(β^{12})`.
- Single-plaquette prediction through this order `½a_1²`, `a_1=2r_1^4+32r_1^8+O(r_1^{10}) = β^8/32768-β^{10}/98304+…`.
- Difference `6r_1^{10}+O(β^{12})=3β^{10}/524288+(3/512)t^{10}`; `6(β/4)^{10}=6β^{10}/2^{20}=3β^{10}/524288`.

**Red-team finding (`ERROR`/`COUNTEREXAMPLE` to report, not to Wilson):** report §4 item 6 and `checks.py` E5 assert `r_1~β/2` and flag a factor-1024 discrepancy. That is false: `r_1=I_2/I_1~β/4`; the factor `1024=2^{10}` is exactly `t^{10}/r_1^{10}` (because `t=2r_1`), not an error in report. report's `3β^{10}/524288` is correct. The related phrase “adjacent-pair covariance `6r_1^{10}`” in the R3 card should read **bent-pair connected expectation**; the actual covariance of two separate adjacent/diagonal plaquette characters `Cov(χ_1(V_P),χ_1(V_Q))` vanishes through `t^{12}` (earlier working reports full support enumeration; our series composition gives `Cov=0` at `β^8,β^{10},β^{12}`; first connected term `≥t^{14}`, `OPEN`). earlier working reports's `t^8/288` is stale and retracted.

**Enumeration audit (`surf_audit.py`).** Bent boundary has boundary-anchored cores `{8:1,10:3}`, all degree 2; flat area is 8, so no cube-link attachment can enter at area `≤10` (`8+6=14`), hence the `1+3` list is complete through area 10. Amplitudes via index-loop count `2^{V-E}`: area-8 surface `V=15,E=22` gives `2^{-7}=1/128`; area-10 `V=17,E=26` gives `2^{-9}=1/512` each. Coplanar boundary has only the area-8 surface (`1/128`), no area-10. Single coarse boundary: boundary cores `{4:1,8:16,10:40}` plus targeted cube-link unions (flat area-4 plus a disjoint unit cube sharing a link, area 10) total `{4:1,8:16,10:96}`, matching corrected report/026/307/339; report's single-plaquette `16×1/512+24` table is incomplete (`40` vs `96`) but harmless to its bent-pair theorem.

---

## 5. All-`b` block-factor trade-off: what is proved, what is gap

**Proved all-`b` planar amplitudes.** Using `J_j(b)=d_j^{1-b²}` (§2):
`a_{2j}^{planar}=J_j(b)·(d_j r_{2j})^{b²}=d_j^{1-b²}d_j^{b²}r_{2j}^{b²}=d_j r_{2j}^{b²}`. Thus for `b≥2`:
`a_1^{planar}=2r_1^{b²}`, `a_2^{planar}=3r_2^{b²}`, and the leading small-β values `a_1~β^{b²}/2`? Check `2r_1^{b²}=2(β/4)^{b²}=2^{1-2b²}β^{b²}`; for `b=2` `2^{-7}=1/128` ✓; `b=3` `2^{-17}` ✓. `a_2=3r_2^{b²}=3β^{2b²}/24^{b²}`. `β_eff≈4r_1^{b²}=4^{1-b²}β^{b²}`. Wilson `a_2^W=3r_2(β_eff)≈β_eff²/8=2^{1-4b²}β^{2b²}`. Ratio `a_2^exact/a_2^W=2^{b²-1}3^{1-b²}=(2/3)^{b²-1}` (**PROVED** for the planar contributions; exact leading mismatch if planar is the whole leading term).

**Minimal-support gap.** For `b=2`, the incidence bound in §2 (with `n=2` boundary `j=1`) gives `4n=8≤Σ d_f n_f≤2Σ n_f`, so cost `≥8=2b²`; equality forces the four planar faces with spin1 → `a_2=3r_2^4+O(β^{10})` **PROVED**, including leading ratio `8/27`. For `b≥3`, the same incidence bound only gives `4n=8≤Σ d_f n_f`; the four corner faces can cover `8` boundary links, and remaining `4b-8` boundary links need faces covering one each, so the naive coverage bound is `F≥4+(4b-8)=4b-4` spin1 faces (cost `8b-8`), which for `b=3` is `16<18=2b²`; for `b≥4` even smaller. We found no explicit lower-cost valid support (for `b=3`, all degree conditions force filling the center face to avoid degree-1 internal links, giving `F=9`; `b=4` similarly suggests the full `b×b` block), but report's claim `O(β^{2b²+2})` and uniqueness of the planar leading spin-1 support for all `b≥3` are only `PROOF SKETCH WITH GAPS` here. Hence the **leading trade-off formula** `(2/3)^{b²-1}` is `PROVED-CONDITIONAL` on the planar minimal-support lemma for `b≥3` (`PROVED` for `b=2`; exact planar amplitude `PROVED` all `b`). The optimization `f(b)=(b²-1)/ln b` strictly increasing for `b≥2` is `PROVED` algebra (`g(b)=2b²ln b-b²+1`, `g'=4b ln b>0`, `g(2)=8ln2-3>0`), and crossover arithmetic quotients from report are `NUMERICAL` (e.g. `b=2..8` bumped/leading `0.744,1.674,2.975,4.649,6.696,11.91` at `β=2.2`).

---

## 6. Files and reproducibility

All under `[redacted]/yang-mills/the working archive`:

- `REPORT.md` - this report.
- `checks.py` → `checks.log` - pure Python 3 stdlib exact `Fraction` checks: Bessel series `r1..r4`, reversion `β(t)`, planar amplitude `m_n` leading formula and `m_4[t^16]=1/41472000`, corrected `a_1(β)` vs stale earlier working reports, bent `β^{10}=3/524288` and report E5 false flag, coplanar covariance zero, all-`b` planar coefficients/trade-off ratios, log-density `A_n=[z^n]log C(z)` (`A_1..A_5=1/8,-19/3456,31/82944,-43339/1492992000,215857/89579520000`), N=1,2,3 closure ratios, scope checks (**ALL CHECKS PASSED**).
- `surf_audit.py` → `surf_audit.log` - independent fast boundary-anchored surface enumeration and targeted cube-link attachment; outputs single `{4:1,8:16,10:96}`, bent `{8:1,10:3}`, coplanar `{8:1}` with degree profiles.
- `mc_Jj.c` (compiled `mc_Jj`) → `mc_Jj.log` - independent Haar SU(2) Monte Carlo of `J_j(2)` for `j=1/2,1,2` (`n=1,2,4`): `0.12606(716), 0.03832(728), 0.00823(743)`; matches `1/8,1/27,1/125`.
- `enum_surfaces.py`, `test_enum.py` - exploratory enumeration utilities (superseded by `surf_audit.py`; not used for conclusions).

Run:
```sh
cd [redacted]/yang-mills/the working archive
python3 checks.py
python3 surf_audit.py
./mc_Jj 4 2000000
```

**Public-submission safety.** This R1 red-team report contains only internal exact algebra/errata and standard math; no external unlicensed text copied. If submitted, route through `the release process/submit_public.py --wave report --slot report`; do not edit `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
