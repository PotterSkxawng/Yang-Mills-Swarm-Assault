# report - R2 Referee/Replication: Opening 9 (R3 all-N closure impossibility and block-factor trade-off)

**Slot:** report · **Role:** R2 Referee/Replication · **Opening:** 9 (R3)
**Date:** 2026-12-23 · **Workdir (all writes):** `[redacted]/yang-mills/the working archive`
**External classical input:** A. D. Sokal, "When does a hypergeometric function pFq belong to the Laguerre-Pólya class LP+?", *J. Math. Anal. Appl.* **515** (2022) 126432 (open access, CC BY 4.0), Theorem 1 attributing to **A. Hurwitz (1890)**: for all q≥0 and all b_1,…,b_q>0, `_0F_q(;b_1,…,b_q;z) ∈ LP+` (all zeros real negative). Cited only; no file copied.
**Labels:** `PROVED` (exact finite algebra/formal germ or theorem with cited classical input), `NUMERICAL`, `COUNTEREXAMPLE`, `ERROR`, `OPEN`. No toy/formal-germ/reduced-model result is an actual 4D SU(2) Wilson theorem. No top-tier/a candidate result or Clay claim.

---

## 0. Verdict card (one screen)

1. **Actual 4D SU(2) Wilson coarse-action membership at β_eff=O(1) remains `OPEN`.** Opening 9 is a closure-obstruction / trade-off problem for the *exact blocked single-plaquette marginal*. Nothing here proves or refutes membership of the exact `A_p^{(N)}` in an N-uniform class, and there is no actual-SU(2) counterexample. All results below are exact statements about finite-coupling character exponential families, formal germs at β=0, or the exact blocked marginal's character moments.

2. **All-N closure impossibility for N-coupling character exponential families: `PROVED` (formal germ theorem, every N≥1).**
   Fix `N≥1`. There are no formal power series `λ_1(t),…,λ_N(t)` with `λ_k(0)=0` such that
   `q_λ(x) ∝ exp(Σ_{k=1}^N λ_k(t) U_k(x))` matches the exact blocked single-plaquette marginal `m_n(t)=E[U_n(W_P)]` for all `n≥1` (where `U_n` is the SU(2) character of spin `n/2`, Haar-normalized `⟨U_n,U_m⟩=δ_nm`, `t=2 I_2/I_1`). Stronger: if `m_1,…,m_N` are matched through their leading orders, then at order `t^{4(N+1)}`
   \[
   m_{N+1}^{\rm pred}-m_{N+1}^{\rm exact}=-a_{N+1}\,t^{4(N+1)}+O(t^{4(N+1)+2}),\qquad a_{N+1}\neq0,
   \]
   with `a_n=[s^n]\log F(s)`, `s=t^4`, `F(s)=Σ_{n≥0}s^n/[(n+1)^3(n!)^4]={}_0F_3(;2,2,2;s)`. Hurwitz's theorem puts `F∈LP+`; hence `a_n=(-1)^{n+1}n^{-1}Σ_j r_j^{-n}` for positive `r_j`, so `a_n` strictly alternates and never vanishes.
   Exact first cases (computer-assisted exact Fractions, `checks.py`):
   - `N=1`: `a_1=1/8`; pred `m_2[t^8]=1/128` vs exact `1/432`; ratio `27/8`; mismatch `19/3456`.
   - `N=2`: `a_2=-19/3456`; pred `m_3[t^12]=-5/13824` vs exact `1/82944`; ratio `-30`; mismatch `-31/82944`.
   - `N=3` (new): `a_3=31/82944`; **pred `m_4[t^16]=347/11943936` vs exact `1/41472000`; ratio `43375/36≈1204.86`; mismatch `pred−exact = +43339/1492992000 = −a_4`.**
   Exact `a_1…a_12` computed; Decimal sign check to `n=60`: `+ − + − … −`.

3. **Exact `m_4/t^{16}` amplitude: `PROVED` structural.** `m_4(t)=5 r_4(t)^4+O(t^{18})` with `r_4(t)=t^4/120+O(t^6)`, so
   \[
   [t^{16}]\,m_4(t)=\frac{5}{120^4}=\frac{1}{41\,472\,000}.
   \]
   The boundary of the coarse 2×2 plaquette is an 8-link loop; at each boundary link the adjacent fine face must carry the same representation `U_4` (cost `t^4`), and the minimal support is the 4-face flat block, so no other cost-16 support contributes. The N=3 prediction depends only on the leading `λ` coefficients `(a_1,a_2,a_3)`; all subleading corrections-including the contested full β¹⁶ / mixed-spin cost-16 terms of `m_1`-cancel out (`checks.py`: perturbation of all subleading `λ` coefficients leaves `m_4[t^16]` unchanged).

4. **β¹⁰ pair covariance: `3/524288` confirmed; report's flag is an `ERROR` (spurious).**
   `r_1(β)=I_2/I_1=β/4−β^3/96+β^5/1536−…` (leading `β/4`, **not** `β/2`). The connected bent-pair term `6 r_1^{10}` has leading `6(β/4)^{10}=3β^{10}/524288`. Exact check: bent total `E[χ_{1/2}(W_B)]=2r_1^8+6r_1^{10}` has β¹⁰ coefficient `−7/1572864`; single-plaquette prediction `(1/2)a_1^2` has β¹⁰ `−1/98304=−16/1572864`; difference `9/1572864=3/524288`. report §4 item 6 used the wrong `r_1~β/2` and invented a factor-1024 error; **report is correct**. (report's adjacent-pair `t^8/288` is a separate stale claim already retracted by report/290.)

5. **All-`b` block-factor trade-off settled at leading germ and crossover cost: `b=2` is strictly optimal.**
   The exact/Wilson ratio is `(2/3)^{b²−1}` (`PROVED` leading germ all `b≥2`; `b=2: 8/27`, `b=3: 256/6561`, `b=4: (2/3)^{15}`). At fixed total scale `S=b^K`, the cumulative mismatch exponent is `K(b²−1)ln(2/3)=(ln S/ln b)(b²−1)ln(2/3)`, and `f(b)=(b²−1)/ln b` is strictly increasing for `b≥2` (`f'(b)>0`: `2b²ln b−b²+1>0` for `b≥2`), so `b=2` minimizes cumulative mismatch (`b=2: 3/ln2≈4.33`, `b=3: 8/ln3≈7.28`, `b=4: 15/ln4≈10.82`). At fixed terminal `β_eff=O(1)`, the one-step fine coupling grows as `β_fine≈3b²/(2 ln(1/r_1(β_eff)))` (2D exact benchmark) and the bumped/leading ratio `4b²r_1(β_fine)^4` exceeds 1 for `b≥3` at crossover (`β=2.2`: 0.744 for `b=2`, 1.674 `b=3`, 2.975 `b=4`, 4.649 `b=5`, 6.696 `b=6`, 11.91 `b=8`). No `b≥3` helps at a fixed terminal box; `b=2` is least non-Wilson.

6. **Hankel/moment-prefix obstructions: `PROVED` for what they say, but not the operative all-N mechanism.** The exact blocked single-plaquette law has a positive density on `(-1,1)` for small real `t≠0` (leading term `(t^4/8)U_1` is uniformly dominated by 1 for small `t`), hence infinite support; therefore every Hankel matrix `(μ_{i+j})_{0≤i,j≤N}`, `μ_k=E[x^k]`, is positive definite (all leading principal minors >0, infinite Hankel rank). Any finite-support `≤N`-point / moment-prefix closure cannot match even the first `2N` moments. Moment-prefix closure is also non-unique (report: two positive densities with same `m_1,m_2`, different `m_3` and ring trace `X_2`). The actual all-N exponential-family obstruction is the graded log-density/connected-fusion coefficient `a_{N+1}`, not a finite Hankel determinant.

7. **Series reconciliation (`PROVED` exact-to-β¹⁴ / `QUOTE` β¹⁶).** Corrected one-step series (report = report/307/339):
   `m_1(t)=t^4/8+t^8/8+21t^10/32+77t^12/512+89t^14/64+O(t^16)`,
   `m_1(β)=β^4/128−β^6/768+β^8/1536+509β^10/1105920−165277β^12/849346560+1515833β^14/11890851840+O(β^16)`.
   Stale an earlier working report/an earlier working report coefficients (`t^10=3/16`, β¹⁰ `11/4423680`, β¹² `−3277/…` or `−164737/…`, β¹⁴ `1542923/…`, area-10 count 36) must not be used. `report/023/028`'s printed `λ_1,λ_2` are stale (corrected in report: `λ_1[8]=1/8, λ_1[10]=21/32, λ_1[12]=2093/13824`; `λ_2[12]=−2399/155520`), but the N=2 kill prediction `−5/13824` is unchanged. Full `β¹⁶` of `m_1` remains `OPEN`/uncertified (report vs report all-half vs higher-spin discrepancy); **the N=3 kill and `m_4/t^16` do not use it.**

---

## 1. Conventions and exact blocked-marginal facts

- SU(2) characters `U_n` of spin `n/2`, dimension `n+1`, `U_n(cosθ)=sin((n+1)θ)/sinθ`, `U_0=1`, Haar orthonormal `⟨U_a U_b⟩=δ_ab`, product `U_a U_b=Σ_{c=|a−b|, step 2}^{a+b} U_c` (each coefficient 1).
- Singe-plaquette density relative to Haar for a class law: `q=1+Σ_{n≥1} m_n U_n` with `m_n=E[U_n]`.
- Fine single-plaquette Wilson weight: `w=Σ (n+1)c_n(β) U_n`, `c_n=2I_{n+1}/β`, `r_n=c_n/c_0=I_{n+1}/I_1`. Define `t=2r_1(β)=2I_2/I_1`. Exact rational series (`series_lib.py`):
  `t(β)=β/2−β^3/48+β^5/768−…`, inverse `β(t)=2t+t^3/3+t^5/12+t^7/45+77t^9/12960+…` (matches report);
  `r_1(t)=t/2` exactly; `r_2(t)=t^2/6+t^4/72+t^6/540+t^8/4320+…`; `r_3(t)=t^3/24+O(t^5)`; `r_4(t)=t^4/120+O(t^6)`.
- Exact blocked `2×2` coarse plaquette boundary is the 8-link loop around a 2×2 block of fine faces (`L=2` straight-path blocking). A connected fine support contributing to `E[U_n(W_∂)]` has mod-2 boundary equal to this 8-link loop. At every boundary link the one adjacent fine face must carry representation `U_n` (otherwise the link Haar integral is zero). The minimal support is the flat 4-face block, each face carrying `U_n` (t-cost `n` per face). Planar `2×2` spin-`n/2` integral `=(n+1)^{1−4}=(n+1)^{-3}`; multiplying `(n+1)^4 r_n^4` gives the leading planar moment
  \[
  m_n(t)=(n+1) r_n(t)^4+O(t^{4n+2}) = c_n t^{4n}+O(t^{4n+2}),\qquad
  c_n=\frac{n+1}{((n+1)!)^4}=\frac{1}{(n+1)^3(n!)^4}.
  \]
  Values: `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`.
- For `n=1` the pure-fundamental supports through t¹⁴ (earlier working reports/earlier working reports, independently recomputed) are areas `4,8,10,12,14` with counts `1,16,96,308,3424` and amplitude sums `1/8, 1/8, 21/32, 77/512, 89/64`; mixed-spin cost-16 terms affect only t¹⁶.

---

## 2. Exact N=1,2,3 kills and `m_4/t^{16}`

| N | leading λ's | prediction for `m_{N+1}` | exact leading | ratio pred/exact | mismatch pred−exact |
|---:|---|---|---|---:|---|
| 1 | `a_1=1/8` | `m_2[t^8]=1/128` | `1/432` | `27/8` | `19/3456` |
| 2 | `a_1=1/8, a_2=-19/3456` | `m_3[t^12]=-5/13824` | `1/82944` | `-30` | `-31/82944` |
| 3 | `a_1=1/8, a_2=-19/3456, a_3=31/82944` | `m_4[t^16]=347/11943936` | `1/41472000` | `43375/36` | `+43339/1492992000` |

- `N=1,2` replicate report/022/026/290 and the corrected report arithmetic. The `N=2` prediction `−5/13824` depends only on `(a_1,a_2)`, even though the matching `λ_1,λ_2` include higher corrections (`λ_1[8]=1/8`, `λ_1[10]=21/32`, `λ_1[12]=2093/13824`, no t⁶ term; `λ_2[8]=−19/3456`, `λ_2[10]=1/1296`, `λ_2[12]=−2399/155520`). This is why report's stale `λ_1[8]=15/128, λ_1[10]=3/16, λ_1[12]=943/6912, λ_2[12]=−4483/311040` do not change the kill.
- **`N=3` is new and exact.** `m_4[t^16]=1/41472000` is structural (above). The 3-coupling prediction `347/11943936` comes from exact character exponential algebra at grading order 16; only monomials `λ_1^4`, `λ_1^2λ_2`, `λ_1λ_3`, `λ_2^2` contribute, hence only leading `(a_1,a_2,a_3)`. Subleading `λ_k` coefficients (and in particular `λ_1[t^16]`, which is the only place the uncertified full β¹⁶ of `m_1` could enter) do not affect `m_4[t^16]`; verified by exact polynomial perturbation in `checks.py`.
- The mismatch equals `−a_4 t^16` with `a_4=−43339/1492992000`.

---

## 3. All-N theorem (`PROVED`)

**Lemma 1 (graded log-density).** Let `F(s)=Σ_{n≥0} e_n s^n`, `e_n=c_n=1/[(n+1)^3(n!)^4]` (`e_0=1`). Then for every `n≥1`,
\[
a_n:=[s^n]\log F(s)=[U_n\,t^{4n}]\log q_t ,
\]
where `q_t=1+Σ_{j≥1}m_j(t)U_j` is the exact blocked single-plaquette density and `log q_t=Σ_{k≥1}λ_k(t)U_k` with `λ_k(t)=a_k t^{4k}+O(t^{4k+2})`.

*Proof.* In `log(1+X)=Σ_{r≥1}(−1)^{r+1}X^r/r`, `X=Σ_j m_j(t)U_j`. The `U_n` component of a product `U_{j_1}…U_{j_r}` is nonzero only if `j_1+…+j_r≥n` (with `≡n mod 2`); its `t`-order is `≥4(j_1+…+j_r)` because `m_j=O(t^{4j})`. At order `t^{4n}` this forces `j_1+…+j_r=n` and each factor at leading order `c_{j_i}t^{4j_i}`; the coefficient of `U_n` in `U_{j_1}…U_{j_r}` with sum `n` is 1 (repeated maximal fusion `U_aU_b=U_{a+b}+lower`). Summing over ordered compositions gives `[s^n]Σ_r (−1)^{r+1}C(s)^r/r=[s^n]\log(1+C(s))=[s^n]\log F(s)`, `C(s)=Σ_{j≥1}c_j s^j`. ∎

**Lemma 2 (Hurwitz 1890 / Sokal 2022 Thm 1).** `F(s)={}_0F_3(;2,2,2;s)∈LP+`; since `F(0)=1` and `F` has order `1/4<1`,
`F(s)=∏_{j≥1}(1+s/r_j)` with `r_j>0`, `Σ_j r_j^{-1}<∞`. Hence
\[
a_n=\frac{(-1)^{n+1}}{n}\sum_{j\ge1}r_j^{-n}\neq0,\qquad \operatorname{sgn}(a_n)=(-1)^{n+1}.
\]
(External input credited in header: Sokal, JMAA 515 (2022) 126432, Theorem 1, attributing Hurwitz 1890. We use it as a cited theorem, not re-proved here.)

**Theorem (fixed-N exponential-family closure impossible).** Fix `N≥1` and `λ_1,…,λ_N∈R[[t]]` with `λ_k(0)=0`. If the exponential family `q_λ(x)=exp(Σ_{k=1}^N λ_k(t)U_k(x))/Z` matches `m_1,…,m_N` through their leading orders `t^{4k}` (which forces `λ_k=a_k t^{4k}+O(t^{4k+2})`), then
\[
m_{N+1}^{q_\lambda}(t)-m_{N+1}^{\rm exact}(t)=-a_{N+1}t^{4(N+1)}+O(t^{4(N+1)+2})\neq0 .
\]
In particular no `N`-coupling character exponential matches all exact blocked single-plaquette moments as a formal germ (and hence not as an analytic germ either).

*Proof.* `log q_λ=Σ_{k=1}^N λ_k(t)U_k` has zero `U_{N+1}` coefficient identically, whereas `log q_exact` has coefficient `a_{N+1}t^{4(N+1)}+…` by Lemma 1. At first differing order `t^{4(N+1)}` the density/log-density difference at `U_{N+1}` is linear (nonlinear fusion terms with total index `N+1` would require already-matched lower moments at nonleading orders; equivalently the triangular leading map has identity diagonal), giving the stated moment mismatch; `a_{N+1}≠0` by Lemma 2. ∎

**Exact checks.** `a_1…a_12` exact Fractions (table in `checks.log`, §4): `1/8`, `−19/3456`, `31/82944`, `−43339/1492992000`, `215857/89579520000`, `−1106586611/5309413982208000`, …; ratios `|a_{n+1}/a_n|≈0.068→0.095` for `n=2→11`, consistent with `1/r_min` (numeric scan finds the first negative zero of `F` at `r≈9.63`, further real zeros `≈70.0, 258.7`; `NUMERICAL`). Decimal log-recurrence confirms strict alternation through `n=60` (`NUMERICAL` corroboration).

**Scope.** The theorem concerns formal germs of the `N`-coupling character exponential family on the single-plaquette marginal. It does not assert anything about the full 4D `N`-uniform coarse-action class, non-exponential finite-dimensional closures, or actual-SU(2) membership at crossover (`OPEN`).

---

## 4. β¹⁰ pair covariance and reconciliation

- Exact: `E_fine[χ_{1/2}(W_B)]=2r_1^8+6r_1^{10}+O(β^12)`, where `B` is the 12-link boundary of two adjacent orthogonal coarse plaquettes (one area-8 surface amplitude `1/128`, three area-10 surfaces amplitude `1/512`; report exact enumeration).
- Single-plaquette sum prediction `(1/2)a_1(β)^2`; connected difference `6r_1^{10}+O(β^12)`. Since `r_1=β/4−β^3/96+…`, `6r_1^{10}=3β^{10}/524288`.
- Exact β¹⁰ audit (`checks.py` §5): bent total `2r_1^8+6r_1^{10}` has coefficient `−7/1572864`; single-plaquette `(1/2)a_1^2` has `−1/98304=−16/1572864`; difference `9/1572864=3/524288`. Both agree with report's printed `−7β^10/1572864` and `3β^10/524288`.
- **Erratum to report §4 item 6:** its claimed “factor 1024” discrepancy used `r_1=I_2/I_1~β/2`; correct is `I_2~β²/8`, `I_1~β/2`, hence `r_1~β/4`. report's coefficient is correct; no factor-1024 correction exists.
- Separate stale item: report §4.3 adjacent-pair cumulant `t^8/288` is **ERROR** (retracted by earlier working reports); correct pair/connected structure is zero through `t^{12}` for the coplanar adjacent pair, and the bent-pair β¹⁰ term `3/524288` is the right kill.

---

## 5. All-`b` block-factor trade-off

Let `b≥2` be the isotropic straight-path block factor. Planar `b×b` spin-`j` integral `(2j+1)^{1−b²}`; spin-1/2 planar integral `2^{1−b²}`; single-cube bump multiplies by `1/16`, count `4b²` (report; leading terms `PROVED`, completeness of bumped list for `b≥3` `PROOF SKETCH WITH GAPS` but only leading term used below):
- `a_1(β;b)=2r_1^{b²}+8b²r_1^{b²+4}+O(r_1^{b²+8})`;
- `a_2(β;b)=3r_2^{b²}+O(β^{2b²+2})`.
Matching `2r_1(β_eff)=a_1` gives `a_2^{exact}/a_2^{Wilson}=(2/3)^{b²−1}(1+O(β²))` and `a_2^{Wilson}=2^{1−4b²}β^{2b²}`; `b=2` reproduces `8/27` and `19β^8/884736`.

Trade-off checks:
| `b` | `(2/3)^{b²−1}` | `(b²−1)/ln b` (fixed `S=b^K`) | bump/leading `4b²r_1(2.2)^4` |
|---:|---:|---:|---:|
| 2 | `8/27=0.296296` | 4.3281 | 0.7447 |
| 3 | `256/6561=0.039018` | 7.2819 | 1.6756 |
| 4 | `(2/3)^15=0.002284` | 10.820 | 2.9788 |
| 5 | `(2/3)^24=5.94e-5` | 14.912 | 4.6544 |
| 6 | `(2/3)^35=6.87e-7` | 19.534 | 6.7023 |
| 8 | `(2/3)^63=8.06e-12` | 30.297 | 11.9153 |

- **Fixed total scale `S=b^K`:** cumulative leading mismatch exponent `K(b²−1)=(ln S/ln b)(b²−1)`. `f(b)=(b²−1)/ln b` has `f'(b)=[2b²ln b−b²+1]/[b(ln b)²]>0` for `b≥2` (`2b²ln b−b²+1≥8ln2−3=2.545>0`, derivative of numerator `4b ln b>0`), so `b=2` is the unique integer minimizer; `b≥3` makes cumulative mismatch exponentially worse at the same terminal scale.
- **Fixed terminal `β_eff=O(1)`:** one-step fine coupling grows as `β_fine≈3b²/(2 ln(1/r_1(β_eff)))` (2D exact benchmark `b=2,4,8` at `β_eff=2.2`: `8.30,31.79,125.69`; report); the bumped/leading ratio `4b²r_1(β_fine)^4` already exceeds 1 for `b≥3`. Thus a larger `b` buys a smaller formal one-step ratio `(2/3)^{b²−1}` at fixed *fine* small `β`, but loses at any fixed terminal box because the required fine coupling and surface-expansion ratio both blow up; at fixed `S` the cumulative exponent also worsens. **Verdict: no `b≥3` helps; `b=2` is optimal across the all-`b` trade-off.**
- Scope: leading formal germs plus 2D exact benchmark/crossover arithmetic. Actual 4D nonperturbative tower and membership remain `OPEN`.

---

## 6. Reconciliation and errata ledger

| Item | Verdict | Evidence |
|---|---|---|
| report missed 60 area-10 supports (`36→96`), `t^10 3/16→21/32`; β¹⁰ `11/4423680→509/1105920`, β¹² `−3277/849346560→−165277/849346560` | `ERROR` in report; corrected | report/307/339; `checks.py` §7 recomputes both stale and corrected β series |
| earlier working reports β¹² `−164737→−165277`, β¹⁴ `1542923→1515833`; area-12 `235/1536→77/512`, area-14 `1651/1152→89/64` | `ERROR` in earlier working reports; report correct | report/339; `checks.py` |
| report β¹⁶ `−10111943129/24965081255116800`; report prints `−3427667/11415217766400`; report all-half `−4103867/11415217766400`, +old higher-spin `=+5126635471/24965081255116800` | full β¹⁶ `OPEN`; do not quote as PROVED; N=3 and β¹⁰ results do not use it | report §0; `checks.py` shows m4/t16 independent of subleading λ/m1[t16] |
| report BL trial `Q2 23/48`, `Q4 19/432`, staircase `5/24` | `ERROR`; corrected `5/16`, `1/64`, `1/8` | report |
| report λ coefficients `λ1[8]=15/128, λ1[10]=3/16, λ1[12]=943/6912; λ2[12]=−4483/311040` | stale (`ERROR`); kill `−5/13824` unchanged | report; `checks.py` full N=2 matching reproduces corrected λ and pred |
| report adjacent-pair `t^8/288` | `ERROR` (superseded); report bent β¹⁰ `3/524288` correct | earlier working reports; `checks.py` §5 |
| report §4 row 6 “report β¹⁰ factor 1024” | **`ERROR` in report**: `r_1~β/4`, not `β/2`; `6r_1^{10}=3β^{10}/524288` correct | `checks.py` §1/§5 |
| report all-`b` ratio `(2/3)^{b²−1}` and `b=2` optimality | `PROVED` leading germ; all-b trade-off settlement above adds fixed-`S` and crossover arguments | report; `checks.py` §6 |
| report b=8 table entry `(2/3)^63=2.6×10^{-10}` | minor arithmetic `ERROR`; exact is `(2/3)^63=8.06×10^{-12}` (qualitative conclusion unchanged) | `checks.py` §6 |
| report same-prefix moment counterexample; Hankel moment cone escape | `PROVED`/`COUNTEREXAMPLE` in abstract positive moment class only | report; not an actual-SU(2) claim |

---

## 7. Reproducible files and checks

All in `[redacted]/yang-mills/the working archive` (pure Python 3 stdlib except optional numpy-free scripts):
- `REPORT.md` - this report.
- `series_lib.py` - exact Fraction formal series/character algebra; `r_n(t)`, `β(t)`, `cps_exp`, moments.
- `graded.py` - exact graded leading-order solver (`a_n`, `P_n`).
- `checks.py` → `checks.log` - master check script (results: see `checks.log`; run `python3 checks.py`).
- `explore_leading.py`, `get_a.py`, `hankel_test.py`, `zeros_test.py`, `scan_zeros.py`, `dk_zeros.py`, `arg_principle.py` - exploratory auxiliaries (not all needed for the final claims; `scan_zeros.py`/`arg_principle.py` numeric root diagnostics only).

**Checks summary (`checks.log`):** `python3 checks.py` → **48 PASS / 0 FAIL** (27.6 s, pure stdlib). Exact checks cover: r₁ series and β¹⁰ pair covariance (`3/524288`); β(t) reversion; r₂,r₃,r₄ series; `c_n` formula; m₂/m₃ planar coefficients; m₁(t)→β corrected coefficients and stale report reproduction; N=1,2,3 kills; full N=2 series matching and corrected λ; N=3 subleading-independence (perturbed λ gives identical `347/11943936`); `a_n=[s^n]\log F(s)` exact n=1..12; Decimal sign alternation n=1..60; pair covariance bent/single-plaquette split; all-`b` ratios/monotonicity/Decimal Bessel bump ratios; series reconciliation through β¹⁴.

---

## 8. Status ledger / verdict

| Claim | Label | Evidence |
|---|---|---|
| Actual 4D SU(2) coarse-action membership / N-uniform class / mass gap | **`OPEN`** | no actual-SU(2) proof or counterexample; not addressed by formal closure theorems |
| N=1 closure killed at `t^8`: pred `1/128` vs exact `1/432`, ratio `27/8`, mismatch `19/3456` | `PROVED` exact formal series | `checks.py`; report/022/026 |
| N=2 closure killed at `t^12`: pred `−5/13824` vs exact `1/82944`, ratio `−30`; corrected λ | `PROVED` exact formal series | `checks.py`; report/339 corrected |
| N=3 closure killed at `t^16`: pred `347/11943936` vs exact `1/41472000`, ratio `43375/36`, mismatch pred−exact `+43339/1492992000 = −a_4` | `PROVED` exact formal series (new) | `checks.py`; structural m₄ argument |
| Exact `m_4/t^16=1/41472000` | `PROVED` structural | boundary representation constraint + planar integral; `checks.py` |
| All-N exponential-family closure impossibility (formal germ), `a_n≠0` alternating | `PROVED` (using classical Hurwitz/Sokal LP+ theorem) | §3; exact n≤12, Decimal n≤60 |
| Hankel matrices of exact blocked moments positive definite/infinite rank; finite-support moment closure fails | `PROVED` | positive density near t=0; standard Hankel criterion |
| β¹⁰ connected bent-pair term `6r_1^{10}=3β^{10}/524288`; report flag spurious | `PROVED` exact arithmetic; `ERROR` in report row 6 | `checks.py` §1/§5 |
| All-`b` ratio `(2/3)^{b²−1}`; `b=2` unique optimum at fixed total scale and crossover cost; no `b≥3` helps | `PROVED` leading germ + monotonicity; `NUMERICAL` crossover table | §5; `checks.py` §6; report |
| Series reconciliation through β¹⁴; β¹⁶ full `OPEN`; all errata table §6 | `PROVED`/`ERROR`/`OPEN` as listed | `checks.py` §7; report/339 |
| Literal Hankel-determinant identity for `a_n` | `OPEN`/not needed | all-N theorem proved via log-density/F(s) instead |
| Full `β¹⁶` coefficient of `m_1` (mixed-spin cost-16) | `OPEN` | report; not used here |
| N-uniform non-exponential or multi-plaquette closure | `OPEN` | outside formal single-plaquette exponential family |

**Verdict:** Opening 9's finite-N exponential-family closure is now **closed for all N at the formal-germ leading order** by an exact theorem combining character algebra with the classical LP+ property of `{}_0F_3(;2,2,2;s)`; the new exact `m_4/t^{16}` and the N=3 kill are established without the uncertified β¹⁶ terms; the β¹⁰ pair covariance is `3/524288` (report's factor-1024 flag is a referee error); and `b=2` is optimal in the all-`b` trade-off. Actual 4D SU(2) Wilson coarse-action membership at the crossover remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
