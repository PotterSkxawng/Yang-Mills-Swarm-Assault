# Relaxation separators for Balaban-Smith UV stability: per-step interval horizons, one-sided bands, and the extensive-only threshold

## Integrator card

- **Exact claims / labels:** Four finite-dimensional relaxation theorems on the Smith-Balaban UV-stability band system. **PROVED:** Theorem 1 (sharp criteria on the band class `B`), Theorem 2 (exact criteria and maximal horizon on the per-step interval relaxation `I`, with strict inclusion `B ⊊ I` and an explicit scaled admissible counterexample), Theorem 3 (sharp one-sided band separators `B_+`, `B_-`), Theorem 4 (exact extensive-only defect interval and exact iff seed threshold), plus two arithmetic errata to the seed phrasing. **COUNTEREXAMPLE:** the explicit admissible interval histories violating the band-only criterion; the upper-only/lower-only witnesses. **OPEN (unchanged):** actual 4D SU(2) Wilson existence, mass gap, `E`, `(I1)`, `(I2)`, all-field Wightman/E1/E4, contacts, sharp-time fields, Clay.
- **Scope:** exact theorems about finite-dimensional sequences `u_j=g_j^{-2}` in explicitly defined classes (`B`, `I`, `B_+`, `B_-`) and about an abstract two-sided box for `log Z`; no claim that actual 4D SU(2) Wilson trajectories realize the extremal histories. Actual-Wilson targets remain **OPEN**.
- **Constants:** `D'=3A/2+2E`; `E_*=E_1:=max(2E−A/2,0)`; `R1(β)=β(2+β)=(1+β)^2−1`; `R1(1/7)=15/49`, `R2(1/7)=15/64`; horizon `N_max=⌊R1(β)/(E_*γ^2)⌋` when `E_*>0`; scaled counterexample `A=E=10^9`, `β=1/7`, `γ^2=30/(343·10^9)` with `D'γ^2=15/49=R1`, `E_*γ^2=45/343`, `N=3` ratio `478/343>64/49`; extensive-only threshold `E_++E_-≤1/(1096 S^4)` for `|D_N(S)|≤2/137`; at `S=2`, `E_±=1`: defect radius `512`, ratio `35072`; Smith displayed convention ratio `35072(1+e^{20})≈1.7016×10^{13}`.
- **Files:** `REPORT.md` (this public report); supporting pure-stdlib `checks.py` and `checks.log` (`303 PASS / 0 FAIL`, exact `Fraction` arithmetic, read-only TeX locator checks).
- **One-line public summary:** Per-step interval bounds lose the uniform falling comparison once the horizon exceeds `N_max=⌊R1(β)/(E_*γ^2)⌋`, one-sided band halves control only their own comparison, and a two-sided extensive bound forces the finite-size seed iff `E_++E_-≤1/(1096 S^4)`.
- **Opening exploited:** the sharp-band UV-transfer package for Smith's Proposition 4.30 (single condition `D'γ^2≤R1`, sharp last-window witness, two-point extensive-bound separator). It left the three named relaxations unordered; here each is forced to an exact criterion or an explicit separator.
- **Ledger item moved:** **C13-L6** (Model separators and no-go for extensive-only/interval/band relaxations): **OPEN → DECIDED at the relaxation-class level** (new interval-relaxation horizon theorem + strict `B⊊I` separation; sharp one-sided band separators; exact extensive-only threshold and seed arithmetic errata). Actual-Wilson part of the campaign remains **OPEN**.

---

## 1. Setup and objects

Let `N≥1`, `A>0`, `E≥0`, `γ>0`, `β>0`, and put

\[
G:=\gamma^{-2},\qquad u_j:=g_j^{-2}\ (0\le j\le N),\qquad
D':=\tfrac32A+2E,\qquad
E_*:=E_1:=\max(2E-\tfrac12A,\,0),
\]
\[
R_1(\beta):=\beta(2+\beta)=(1+\beta)^2-1,\qquad
R_2(\beta):=\frac{R_1(\beta)}{(1+\beta)^2}.
\]

A **history** `u=(u_0,\dots,u_N)` is **admissible** if `u_j≥G` for all `j` (equivalently `g_j∈(0,γ]`). This is the exact-shooting history object of Smith's Proposition 4.30; `u_N=h` when a terminal value is fixed. The two conclusions of (4.30c) in Smith are:

\[
\textbf{(G)}\quad g_n\le(1+\beta)(n-m)^{1/2}g_m
\quad\Longleftrightarrow\quad
\frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}\le(1+\beta)^2(n-m),
\tag{G}
\]
\[
\textbf{(F)}\quad g_m\le(1+\beta)g_n
\quad\Longleftrightarrow\quad
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}\le(1+\beta)^2,
\tag{F}
\]
required for every `0≤m<n≤N` (write `t:=n−m`).

**Elementary identity.** For every `t≥1`,
\[
1+R_1(\beta)t=(1+\beta)^2t-(t-1)\le(1+\beta)^2t. \tag{1}
\]
Also `0≤E_*≤D'`, and `D'−E_*≥A>0` when `E_*>0` (indeed `D'−E_*=(3A/2+2E)−(2E−A/2)=2A` if `E_*>0`, and `D'−0>0` otherwise); more simply `D'−E_*≥A`.

**Relaxation classes.**
- **Band `B`:** for all `0≤m<n≤N`, `t=n−m`,
  \[
  \tfrac12At-2E\le u_m-u_n\le\tfrac32At+2E. \tag{B}
  \]
- **Per-step interval `I`:** for all `0≤k<N`,
  \[
  \tfrac12A-2E\le u_k-u_{k+1}\le\tfrac32A+2E. \tag{I}
  \]
- **One-sided bands:** `B_+` keeps only the upper inequality of (B); `B_-` keeps only the lower inequality. Thus `B=B_+\cap B_-`.
- **Extensive-only `Ext`:** the only information on the pair `(X,Y)=(\log Z_N(S),\log Z_N(2S))` is the two-sided box `-E_-S^4≤X≤E_+S^4`, `-16E_-S^4≤Y≤16E_+S^4`.

Since (B) at `t=1` is exactly (I), we have `B⊆I` (and `B⊆B_±`). The content of Theorems 1-2 is that this inclusion is strict for `E>0`, and the relaxation changes a uniform-in-`N` criterion into a finite-horizon one.

---

## 2. Theorem 1 - exact criteria on the band class `B` (`PROVED`)

**Theorem 1.** Let `u∈B(A,E,γ,N)`.
1. **(G)** holds for every `u∈B` if and only if `D'G^{-1}=D'γ^2≤R_1(β)`.
2. **(F)** holds for every `u∈B` if and only if `E_*G^{-1}=E_*γ^2≤R_1(β)`.
3. Both **(G)** and **(F)** hold for every `u∈B` if and only if `D'γ^2≤R_1(β)`. (Because `E_*≤D'`.)

**Proof.** *Sufficiency of (1).* If `d:=u_m-u_n`, then (B) gives `d≤D't` and `u_n≥G`. Therefore
\[
\frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}=1+\frac{d}{u_n}
\le1+\frac{D't}{u_n}\le1+D'tG
\le1+R_1(\beta)t\le(1+\beta)^2t
\]
by (1). This is **(G)**.

*Sufficiency of (2).* From the lower half of (B),
`u_n−u_m≤2E−At/2≤E_*` for `t≥1` (using `E_*=max(2E−A/2,0)`). Hence
\[
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}=1+\frac{u_n-u_m}{u_m}
\le1+\frac{E_*}{u_m}\le1+E_*G\le1+R_1(\beta)=(1+\beta)^2,
\]
which is **(F)**.

*Necessity of (1).* Suppose `D'/G>R_1(β)`. For any `N≥1` define
\[
u_k:=G+D'+\tfrac12A(N-1-k)\quad(0\le k\le N-1),\qquad u_N:=G. \tag{2}
\]
For `m<n≤N−1`, `u_m−u_n=A(n−m)/2`, inside (B). For `m≤N−1`, `n=N`, with `t=N−m`,
`u_m−u_N=D'+A(t−1)/2=A t/2+A+2E`, which lies between `At/2−2E` and `3At/2+2E` because `A≤At`. Also `u_j≥G` with equality only at `j=N`. Thus `u∈B`. At `(m,n)=(N−1,N)`,
`g_N^2/g_{N−1}^2=u_{N−1}/u_N=1+D'/G>1+R_1(β)=(1+β)^2`, violating **(G)** at `t=1`.

*Necessity of (2).* Suppose `E_*>0` and `E_*/G>R_1(β)`. Let `u_0:=G`, `u_1:=G+E_*` when `N=1`; for `N≥2` define
\[
u_k:=G+\tfrac12A(N-1-k)\quad(0\le k\le N-2),\qquad u_{N-1}:=G,\qquad u_N:=G+E_*. \tag{3}
\]
For `m<n≤N−1`, the difference is `A(n−m)/2`. For `m≤N−2,n=N`, with `t=N−m`,
`u_m−u_N=A(t−1)/2−E_*=At/2−2E` (lower equality). For `(N−1,N)`, `u_{N−1}−u_N=−E_*=A/2−2E`. All are in (B), and `u_j≥G`. At `(N−1,N)`,
`g_{N−1}^2/g_N^2=u_N/u_{N−1}=1+E_*/G>1+R_1(β)=(1+β)^2`, violating **(F)** at `t=1`. ∎

**Remark (comparison with Smith's two conditions).** Theorem 1 reproduces the sharp single-condition criterion for both comparisons: Smith's second inequality `2Eγ^2≤R_2(β)` is not needed, and `D'γ^2≤R_1(β)` is necessary and sufficient on `B`. The second condition is implied since `E_*≤D'`; equivalently `R_1(β)` is the sharp falling threshold on `B`, not `R_2(β)` at `2E`.

---

## 3. Theorem 2 - the per-step interval relaxation `I` (`PROVED`; new)

**Theorem 2.** Let `u∈I(A,E,γ,N)`.
1. **(G)** holds for every `u∈I` if and only if `D'γ^2≤R_1(β)`.
2. **(F)** holds for every `u∈I` if and only if `E_*Nγ^2≤R_1(β)` (the condition is vacuous when `E_*=0`).
3. Both **(G)** and **(F)** hold for every `u∈I` if and only if
   \[
   D'\gamma^2\le R_1(\beta)\qquad\text{and}\qquad E_*N\gamma^2\le R_1(\beta). \tag{4}
   \]
   When `E_*>0` and `D'γ^2≤R_1(β)`, the maximal horizon for which both hold is
   \[
   N_{\max}=\left\lfloor\frac{R_1(\beta)}{E_*\gamma^2}\right\rfloor
   =\left\lfloor\frac{R_1(\beta)G}{E_*}\right\rfloor\qquad(\ge1). \tag{5}
   \]
4. **Strict inclusion:** `B⊊I` whenever `E>0` and `N≥2`; for `E=0` or `N=1`, `B=I`.

**Proof.** *(1) Sufficiency.* Summing (I) over `t=n−m` steps gives `u_m−u_n≤D't`; the proof of Theorem 1(1) now uses only `u_n≥G`, so **(G)** follows from (1). *Necessity.* If `D'/G>R_1(β)`, put `s:=\max(A/2−2E,0)` and define
\[
u_k:=G+D'+(N-1-k)s\quad(0\le k\le N-1),\qquad u_N:=G. \tag{6}
\]
Every intermediate increment equals `s`; `s≥A/2−2E` by definition and `s≤D'` since `D'−(A/2−2E)=A+4E≥0`, so `s∈[A/2−2E,D']`. The last increment is `D'`, also in that interval. All `u_j≥G`, so `u∈I`, and `g_N^2/g_{N−1}^2=1+D'/G>1+R_1(β)`, violating **(G)** at `t=1`.

*(2) Sufficiency.* From (I), `u_m−u_n≥(A/2−2E)t`. If `2E≤A/2` then `A/2−2E≥0` and `E_*=0`, so `u_m−u_n≥0=−E_*t`; if `2E>A/2` then `A/2−2E=−E_*`. Hence in both cases `u_m−u_n≥−E_*t`, i.e. `u_n−u_m≤E_*t≤E_*N`. Therefore, using `u_m≥G`,
\[
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}=1+\frac{u_n-u_m}{u_m}\le1+\frac{E_*N}{u_m}\le1+E_*N G\le1+R_1(\beta)=(1+\beta)^2,
\]
which is **(F)**. *Necessity.* If `E_*>0` and `E_*N/G>R_1(β)`, set
\[
u_k:=G+kE_*\qquad(0\le k\le N). \tag{7}
\]
Then `u_k−u_{k+1}=−E_*=A/2−2E`, so `u∈I` and all `u_k≥G`. At `(0,N)`,
\[
\frac{g_0^2}{g_N^2}=\frac{u_N}{u_0}=1+\frac{NE_*}{G}>1+R_1(\beta)=(1+\beta)^2,
\]
violating **(F)**.

*(3)* Combine (1)-(2). Since `N≥1`, `E_*≤D'`, and `D'γ^2≤R_1(β)` implies `E_*γ^2≤R_1(β)`, the horizon bound is `N≤R_1(β)/(E_*γ^2)`; the largest integer is (5).

*(4)* `B⊆I` by taking `t=1` in (B). For `E=0`, summing (I) gives `A(n−m)/2≤u_m−u_n≤3A(n−m)/2`, exactly (B); for `N=1` there is only one increment. For `E>0,N≥2`, take `A=E=1`, `G=10^{12}` (so `γ=10^{-6}<e^{-10}` and `4Eγ^2=4·10^{-12}≤1`), and `u=(G,G+3/2,G+3)`. Its increments are `−3/2=A/2−2E`, so `u∈I`, but for `t=2` the band lower bound is `A·2/2−2E=−1` while `u_0−u_2=−3<−1`, so `u∉B`. ∎

### 3.1 Scaled separation witness satisfying all smallness checks

To exhibit the failure of the band-only criterion on `I` inside Smith's admissible range, take
\[
A=E=10^9,\qquad \beta=\frac17,\qquad
\gamma^2=\frac{30}{343\cdot10^9}\quad\left(G=\frac{343\cdot10^9}{30}\right).
\]
Then:
- `D'γ^2=(7·10^9/2)·(30/(343·10^9))=105/343=15/49=R_1(1/7)`;
- `E_*γ^2=(3·10^9/2)·(30/(343·10^9))=45/343`;
- `4Eγ^2=120/343≤1`;
- `γ≤e^{-10}`: indeed `e^{20}<3^{20}=3\,486\,784\,401<G=11\,433\,333\,333.33…`, so `γ^2=G^{-1}<e^{-20}`.

For `N=3`, the interval history `u_k=G+kE_*` (`k=0,1,2,3`) of (7) satisfies (I) and admissibility, hence **(G)** holds globally because `D'γ^2=R_1`; but at `(0,3)`
\[
\frac{g_0^2}{g_3^2}=\frac{u_3}{u_0}=1+3\cdot\frac{45}{343}
=1+\frac{135}{343}=\frac{478}{343}
>\frac{64}{49}=(1+\tfrac17)^2,
\]
so **(F)** fails. The exact horizon is `N_max=⌊(15/49)/(45/343)⌋=⌊7/3⌋=2`: at `N=2` the ratio is `1+90/343=433/343<64/49`, so both comparisons hold; at `N=3` falling fails. The same ratios occur in the normalized rational witness `A=E=1`, `G=343/30`. The witness violates the cumulative band at `t=3`: `u_0−u_3=−4.5·10^9` is below the band lower bound `A·3/2−2E=1.5·10^9−2·10^9=−0.5·10^9`, confirming strictness of `B⊊I`.

**Interpretation (no-go for the interval relaxation).** The cumulative band's `±2E` error is an `O(1)` telescoping cancellation; replacing it by per-step intervals allows the error to accumulate linearly (`2Et`) and changes the falling threshold from the uniform `E_*γ^2≤R_1` to the horizon-dependent `E_*Nγ^2≤R_1`. Thus no proof of the uniform falling comparison from per-step interval data alone can exist when `2E>A/2` and the horizon is unbounded.

---

## 4. Theorem 3 - one-sided band separators (`PROVED`; new sharp separation)

**Theorem 3.**
1. **Upper-only `B_+`:** **(G)** holds for every `u∈B_+` iff `D'γ^2≤R_1(β)`. **(F)** fails for some `u∈B_+` for every `β,γ>0`, even when `D'γ^2≤R_1(β)`.
2. **Lower-only `B_-`:** **(F)** holds for every `u∈B_-` iff `E_*γ^2≤R_1(β)`. **(G)** fails for some `u∈B_-` for every `β,γ>0`, even when `E_*γ^2≤R_1(β)`.
3. **Full band `B=B_+\cap B_-`:** both comparisons hold for every `u∈B` iff `D'γ^2≤R_1(β)`.

**Proof.** (1) Sufficiency of **(G)** on `B_+` is the first proof in Theorem 1; its necessity witness (2) lies in `B`, hence in `B_+`. For **(F)** take `N=1`, `u_0=G`, `u_1=G+K` with `K>R_1(β)G`. The only upper-band inequality is `u_0−u_1=−K≤D'`, so `u∈B_+`, while `g_0^2/g_1^2=1+K/G>1+R_1(β)=(1+β)^2`, violating **(F)**. (2) Sufficiency of **(F)** on `B_-` is the second proof in Theorem 1, and its necessity witness (3) lies in `B⊆B_-`. For **(G)** take `N=1`, `u_0=G+K`, `u_1=G` with `K>R_1(β)G` and `K≥A/2−2E`. The only lower-band inequality holds, so `u∈B_-`, while `g_1^2/g_0^2=u_0/u_1=1+K/G>1+R_1(β)`, violating **(G)**. (3) Combine (1)-(2); (1) gives **(G)** and (2) gives **(F)**, and `E_*≤D'` makes the second condition redundant on `B`. ∎

**Separator reading.** Each half of the band is load-bearing for a different comparison: `B_+` alone can prove only **(G)**, `B_-` alone only **(F)**. The redundancy of Smith's second condition `2Eγ^2≤R_2` holds only for the full band `B`, where both halves are present. This sharpens the model-separator ledger: the upper-only relaxation is not a substitute for the full band in the falling direction, and the lower-only relaxation is not a substitute in the growth direction.

---

## 5. Theorem 4 - extensive-only two-sided bound (`PROVED`; sharp threshold and arithmetic errata)

Let `S>0`, `E_+,E_-≥0`, and let `X=\log Z_N(S)`, `Y=\log Z_N(2S)` range over the two-sided box
\[
-E_-S^4\le X\le E_+S^4,\qquad -16E_-S^4\le Y\le 16E_+S^4,
\]
and let `D_N(S):=16X−Y`.

**Theorem 4.**
1. The exact image of the box under `D_N` is the interval
   \[
   -16(E_++E_-)S^4\le D_N(S)\le16(E_++E_-)S^4. \tag{8}
   \]
   Both endpoints are attained: the upper at `(X,Y)=(E_+S^4,−16E_-S^4)`, the lower at `(X,Y)=(−E_-S^4,16E_+S^4)`.
2. Consequently `|D_N(S)|≤2/137` for every pair in the box if and only if
   \[
   16(E_++E_-)S^4\le\frac{2}{137}
   \quad\Longleftrightarrow\quad
   E_++E_-\le\frac{1}{1096S^4}. \tag{9}
   \]
3. Exact defect ratio:
   \[
   \frac{16(E_++E_-)S^4}{2/137}=1096(E_++E_-)S^4=\frac{E_++E_-}{1/(1096S^4)}. \tag{10}
   \]
   Hence no fixed `E_±>0` can force the seed uniformly in `S`: the right side grows like `S^4` while the allowed budget decays like `S^{-4}`.
4. At `S=2`, `E_+=E_-=1`: the defect radius is `512`, and `512/(2/137)=35072`; the allowed budget is `E_++E_-≤1/17536`, exceeded by factor `35072`.
5. **Two-point density separator (repaired arithmetic).** On the two-point space `{0,1}` with `|T|=N`, `E_+=E_-=\log 2`, take the unnormalized densities `ρ_0=(2^N,1)` and `ρ_1=(2^{-N},1)`. Every weight lies in `[2^{-N},2^N]`, so the pointwise two-sided bound holds. With partition sums over the two states,
   \[
   Z(\rho_0)=2^N+1,\qquad Z(\rho_1)=2^{-N}+1=\frac{2^N+1}{2^N},
   \]
   hence
   \[
   \frac{Z(\rho_0)}{Z(\rho_1)}=2^N\quad\text{exactly},\qquad
   |\log(Z(\rho_0)/Z(\rho_1))|=N\log 2\ge\log 2>\frac23>\frac{2}{137}.
   \]
   **Erratum to the seed write-up:** the displayed `Z_0/Z_1=2^N/2^{-N}=4^N` and defect `2N\log 2` divide only the first weights rather than summing the two-point densities; the exact partition-sum ratio is `2^N` and the defect is `N\log 2`. The conclusion (`>2/137`, growing linearly) survives and is cleaner. For the alternate pair `(2^N,1)` and `(1,1)` the exact ratio is `(2^N+1)/2`, not `2^N` (still `>2/137` for every `N≥1`).

**Proof.** (1) is immediate from `16X∈[−16E_-S^4,16E_+S^4]` and `−Y∈[−16E_+S^4,16E_-S^4]`; the displayed pairs lie in the box and attain the endpoints. (2)-(4) are exact algebra from (8). (5) is the displayed sum computation and the positive series bound `\log 2=2\sum_{k\ge0}1/((2k+1)3^{2k+1})>2/3`. ∎

**Second erratum (seed wording).** The seed statement “the endpoint difference bound is `≈1.70×10^{13}` times `1/(1096S^4)`” misplaces the factor. Under the seed's displayed convention (`S=2`, `h=e^{20}`, `c_A=1`, `E_p=E_m=1`), one has `E_++E_-=2(1+e^{20})` and
\[
\frac{E_++E_-}{1/(1096S^4)}=16\cdot1096\,S^4(E_++E_-)=35072(1+e^{20})\approx1.7016\times10^{13}.
\]
This is the **ratio** `(E_++E_-)/(1/(1096S^4))` (equivalently the defect bound `512(1+e^{20})` divided by `2/137`), not the endpoint bound multiplied by `1/(1096S^4)`. The latter product equals `2(1+e^{20})≈9.70×10^8`, off from the defect bound by the factor `256`. See `checks.log` §5 (`factor/(1096·16)=9.703304e8` vs `Dbound=2.484046e11`).

---

## 6. Relaxation separation summary

| Relaxation | Class / data | Growth `(G)` criterion | Falling `(F)` criterion | Band-only verdict |
|---|---|---|---|---|
| Full band | (B), all pairs, error `±2E` | `D'γ^2≤R1` | `E_*γ^2≤R1` | Sharp; joint iff `D'γ^2≤R1` |
| Per-step interval | (I), all increments | `D'γ^2≤R1` (unchanged) | `E_*Nγ^2≤R1` (horizon-dependent) | **No-go:** `B⊊I`; failure at `N=3` for `D'γ^2=R1`; `N_max=⌊R1(β)/(E_*γ^2)⌋=⌊R1(β)G/E_*⌋` |
| Upper-only band | (B_+) | `D'γ^2≤R1` | none (fails for every `β,γ`) | **(F) not derivable**; explicit `u=(G,G+K)` |
| Lower-only band | (B_-) | none (fails for every `β,γ`) | `E_*γ^2≤R1` | **(G) not derivable**; explicit `u=(G+K,G)` |
| Extensive-only | box on `(log Z(S),log Z(2S))` | - | - | defect exact `±16(E_++E_-)S^4`; seed iff `E_++E_-≤1/(1096S^4)`; no uniform `E_±>0` |

All entries are exact finite-dimensional statements about the named classes. None asserts that an actual 4D SU(2) Wilson history attains an extremal sequence; the actual-Wilson inputs `(I1)`, `(I2)`, `E` and the existence/mass-gap conclusions remain **OPEN**.

---

## 7. Reproduction and checks

`checks.py` is pure Python 3 stdlib (deterministic `Fraction` arithmetic; `Decimal` only for two printed ratios), no network, no seed-code imports. It verifies:

1. Constants and identities: `R1,R2,E_*,D'`, the exact identity `1+R1 t=(1+β)^2 t−(t−1)`, `β_B` values (`R1(1/7)=15/49`, `R2(1/7)=15/64`), and the corrected inherited `R2(1/1000)=2001/1002001`.
2. Theorem 1: the witnesses (2), (3) satisfy all band inequalities and admissibility for five parameter tuples and `N∈{1,2,3,5}`; their ratios equal `1+D'/G` and `1+E_*/G`; boundary tests at `G=D'/R1` and `G=E_*/R1` show equality/just-violation.
3. Theorem 2: the strict-inclusion witness is in `I` and violates `B`; the interval growth witness and the falling witnesses (7) are in `I`; the scaled parameter checks (`D'γ^2=15/49`, `E_*γ^2=45/343`, `4Eγ^2=120/343≤1`, `3^{20}<G`); `N=1,2` satisfy falling while `N=3` violates it (`478/343>64/49`) and violates `B`; horizon `N_max=2`; the `E_*=0` and `A>4E` cases; and 30 deterministic pseudo-random interval histories confirm both criteria.
4. Theorem 3: upper-only and lower-only witnesses, boundary equality for `B_-` falling, and explicit failure of the opposite comparison for each one-sided class.
5. Theorem 4: exact defect interval over four `(S,E_+,E_-)` tuples; endpoint attainment; exact iff threshold and identity (10); `512`, `35072`, `1/17536`; `35072(1+e^{20})≈1.7016e13`; the factor-`256` wording erratum; and the repaired two-point partition-sum ratios `2^N` and `(2^N+1)/2`.
6. Read-only Smith TeX locator checks: `sec03.tex` SHA-256 `513bc045…5142`; lines 49, 60, 118, 188, 1339 (band/Gaussian/`b_j` definitions), 2498-2501 (window band and `D'`), 2673-2674 (`β_B∈(0,1/7]`, `κ_*>6`), 2682 (`D'γ^2` UV-stability condition), 2713 (`u_m−u_n≥−2E`).

Result: **303 PASS / 0 FAIL** (`checks.log`).

---

## 8. Credits and scope

- T. Bałaban, Comm. Math. Phys. 85, 86, 99, 102, 109, 116, 119, 122 I-II (publisher-OCR text inherited from the audited source snapshot; no new page-image claim here).
- A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0, unrefereed), `sec03.tex` snapshot for the band/Gaussian/UV-stability statements used in locators; no external code copied.
- Seed artifacts exploited: the sharp-band UV-transfer criterion and last-window/extensive-bound separators of the preceding UV-OS transfer dossier; this report records the new interval-relaxation horizon theorem, one-sided band separators, exact extensive-only threshold, and two arithmetic errata.

**Final labels.** **PROVED:** Theorems 1-4 (exact history-class/box algebra, sharp witnesses, horizon `N_max`, exact threshold `1/(1096S^4)`, repaired partition-sum ratios, wording errata). **COUNTEREXAMPLE:** the explicit admissible `I`-history at `N=3` violating the band-only falling criterion; the `B_+`/`B_-` opposite-comparison witnesses; the two-point extensive-bound model (abstract model class). **OPEN:** actual 4D SU(2) Wilson existence/continuum, mass gap, `E`, `(I1)`, `(I2)`, all-field E1/E4/Wightman/sharp-time fields/contacts, and Clay Yang-Mills.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
