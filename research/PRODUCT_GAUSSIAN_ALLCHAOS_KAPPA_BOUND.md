# report - All-chaos compressed-SDPI theorem in the product-Gaussian block model: sharp `κ ≤ 1/(2n'^2)`

**Slot:** report (Exploitation Reserve; Campaign C14/C15) · **Wave:** report · **Date:** 2026-12-23

**Labels used strictly:** `PROVED` = complete proof / exact finite rational statement inside the stated testbed; `COUNTEREXAMPLE` none; `OPEN` = actual 4D SU(2) Wilson and any statement outside the testbed. No actual 4D SU(2) Wilson theorem and no Clay claim is made.

---

## 0. Verdict

**Theorem 1 (`PROVED`, all-chaos product-Gaussian 1D block testbed).** For every legal 1D torus (`M=2L`, blocks `{2y,2y+1}`, coarse cube side `n≥1`, fine cube side `n'=2n`, `L≥2n+4`), every chaos degree `m`, and every rank-one block-degree sector `β` of the product-Gaussian model with `Σβ_y=m`, the compressed-SDPI leakage constant satisfies

\[
\boxed{\ \kappa_\beta \le \frac{1}{2(n')^2}=\frac{1}{8n^2}\ }
\]

and in fact `κ_β < 1/(2n'^2)` for every sector. The constant `1/2` is asymptotically sharp: the adjacent two-block sector `β=(1,1)` on blocks `{0,1}` has the exact value

\[
\kappa_{11}(n')=\frac{1}{2(n')^2+8n'+7}\qquad(n'\ge4),
\qquad (n')^2\kappa_{11}\nearrow \frac12 ,
\]

attaining equality only in the `n'→∞` limit. This closes the C14 dossier OPEN item “all-`m` proof of `κ≤K/n'^2` for product-Gaussian sectors” with the sharp constant `K=1/2`. It is a testbed theorem only; actual 4D SU(2) Wilson compressed SDPI/M2 and the Clay mass gap remain `OPEN`.

**Supporting exact results (`PROVED`):**
1. **Block-replacement Lipschitz lemma:** resampling one block changes the cube count `C` by at most `1`.
2. **Influence/variance theorem:** with `K=#{gaps d≥n'}` and `I` the total resampling influence, `E[I] ≤ E[K] ≤ E[C]/n'` and `Var(C) ≤ E[C]/(2n')`. The per-gap local inequality `E[W_g]≤P(d_g≥n')` is proved by a three-case finite analysis (`q≤n−1`, `q=n`, `q≥n+1`).
3. **Exact single-block formula:** the one-block sector `β=2` has `κ=1/(2n'+1)^2`.
4. **Certified exact arithmetic:** `checks.py` → `checks.log` has **10489 PASS / 0 FAIL**, covering 1025 rotation-representative sectors over `(L,n,m)` including legal `n=1,2,3,4`, all `m≤4`, exact anchors of earlier working reports, and all local/global inequalities as exact `Fraction`s.

---

## 1. Setup and exact sector formulas

Fine torus sites `Z_M`, `M=2L`; blocks `B_y={2y,2y+1}`, `y∈Z_L`; coarse cube side `n`, fine cube side `n'=2n`; legal torus `L≥2n+4`, so `M≥2n'+8` and `n'≥2`.

Fix a chaos degree `m` and a weak composition `β=(β_y)_{y∈Z_L}` of `m` into `L` blocks. Let `A={y:β_y>0}` be the active blocks and `a=|A|`. For `y∈A`, the occupation `k_y` runs over `{0,…,β_y}` with probability `p_y(k_y)=C(β_y,k_y)/2^{β_y}` independently across blocks (total state weight `∏ C(β_y,k_y)/2^m`; equivalently `k_y~Binomial(β_y,1/2)` - this is the rank-one product-Hermite sector formulation of report §0(1)/§1). The fine support is

\[
S(k)=\{2y: k_y>0\}\cup\{2y+1: k_y<β_y\},
\]

and `C(k)=#\{length-n' cyclic arcs meeting S(k)\}`. Let `gaps(S)` be the cyclic gaps `d_1,…,d_r` between consecutive occupied sites (`r=|S|`; for `r=1`, the single gap is `M`). Then:

**Lemma 0 (gap formula).** `C(k)=Σ_i min(d_i,n')`.

*Proof.* There are `M` cyclic length-`n'` arcs. An arc misses `S` iff it lies strictly inside a gap of length `d_i`; gap `i` contains `max(0,d_i−n'+1)` such arcs. Hence `C=M−Σ_i(d_i−n')_+=Σ_i d_i−Σ_i(d_i−n')_+=Σ_i min(d_i,n')`. ∎

Consequently `C(k)≥min(M,n')=n'` for every nonempty support (and `S≠∅` because every active block contributes at least one site). The rank-one sector constants of report §0(1) are `F(k)=C(k)/M`, `v(k)^2=∏_y C(β_y,k_y)/2^{β_y}`, and

\[
\kappa_\beta = 1-\frac{1}{(v^T F v)(v^T F^{-1}v)}
=1-\frac{1}{E[C]\,E[1/C]}, \tag{1}
\]

where `E` is expectation under the block-binomial law (the `M` factors cancel). Equation (1) is what `checks.py` evaluates exactly with `Fraction`.

---

## 2. Proof of Theorem 1

### 2.1 Block-replacement Lipschitz lemma

For an active block `y`, its local pattern is one of three subsets of `{2y,2y+1}`:

- `L={2y}` (site left only; `k_y=β_y`), probability `p_y=2^{-β_y}`;
- `R={2y+1}` (right only; `k_y=0`), probability `p_y`;
- `D={2y,2y+1}` (both; `0<k_y<β_y`), probability `q_y=1−2p_y`.

**Lemma 1.** With all other blocks fixed, changing block `y` from any of `L,R,D` to any other changes `C` by at most `1` in absolute value.

*Proof.* `L↔D` adds/removes the adjacent site `2y+1` separated by a gap of length `1` from `2y`: it splits one gap `d` into `1,d−1`, and
`ΔC=1+min(d−1,n')−min(d,n')∈{0,1}`.
`R↔D` is the mirror image. `L↔R` moves one site by one lattice step: the two adjacent gaps `(L_g,R_g)` become `(L_g+1,R_g−1)` (or opposite orientation), and
`ΔC = 1[L_g<n']−1[R_g≤n']∈{−1,0,1}` (a single-site support has `C=n'` in both `L` and `R`, so `Δ=0`). ∎

### 2.2 Influence identities and Efron-Stein

For a configuration `S`, let `Δ_y=C(S^{y})−C(S)` where `S^{y}` is obtained by resampling block `y` from its marginal law given the other blocks. By Lemma 1, `Δ_y∈{−1,0,1}`. Define

\[
I(S)=\sum_{y∈A} P(\Delta_y\ne0\mid\text{other blocks}).
\]

Then `E[Δ_y²]=E[P(Δ_y≠0\mid\text{other blocks})]`, so `E[I]=Σ_y E[Δ_y²]`. The product-measure Efron-Stein inequality gives

\[
\operatorname{Var}(C)\le \frac12\sum_{y∈A}E[Δ_y²]=\frac12\,E[I]. \tag{2}
\]

### 2.3 Influence decomposition across block gaps

Order the active blocks cyclically `y_1,…,y_a`. For `a≥2` define the block gap `G_i` as the cyclic distance from the rightmost occupied site in block `y_i` to the leftmost occupied site in block `y_{i+1}` (indices mod `a`). For `a=1`, let `G_1` be the cyclic gap from the block's rightmost to leftmost occupied site (`M` if a single site, `M−1` if both). All remaining gaps between consecutive occupied sites are internal gaps inside a `D`-block; they have length `1<n'`. Therefore

\[
K:=\#\{\text{gaps }d\ge n'\}=\sum_{i=1}^{a}\mathbf 1[G_i\ge n']. \tag{3}
\]

For each active block `i`, write `w_i^{in}` and `w_i^{out}` for the part of its resampling influence `P(Δ_y≠0\mid\cdot)` charged to the incoming gap `l_i` (before its leftmost site) and outgoing gap `r_i` (after its rightmost site). Explicitly, for `p=p_y`, `q=q_y`:

\[
\begin{array}{c|c|c}
\text{state} & w^{in} & w^{out}\\ \hline
L & p\,\mathbf 1[l\ge n',\,r\le n'] & q\,\mathbf 1[r>n']+p\,\mathbf 1[l<n',\,r>n']\\[2pt]
R & q\,\mathbf 1[l>n']+p\,\mathbf 1[r<n',\,l>n'] & p\,\mathbf 1[r\ge n',\,l\le n']\\[2pt]
D & p\,\mathbf 1[l\ge n'] & p\,\mathbf 1[r\ge n'] .
\end{array} \tag{4}
\]

These are exactly the nonzero cases of Lemma 1: moving a single site by one changes `C` only when one of the two adjacent gaps is `<n'` and the other is `≥n'` (or the boundary cases `=n'` handled by the indicators), and adding/removing an adjacent site changes `C` only when the split/merged gap is `>n'` (for additions) or `≥n'` (for removals). Every term is attached to a large gap (`≥n'` or `>n'`). Set

\[
W_i=w_i^{out}+w_{i+1}^{in}\quad(a\ge2),\qquad W_1=w_1^{in}+w_1^{out}\quad(a=1).
\]

Then `I(S)=Σ_{i=1}^a W_i` identically (verified exactly in `checks.py` for all 1025 sectors).

**Lemma 2 (local gap inequality).** For every block gap `G_i`, `E[W_i] ≤ P(G_i≥n')`.

*Proof.* Write a block gap as the gap between active block `A` (block position `0` after rotation) and the next active block `B` at cyclic block distance `q≥1`. The rightmost site of `A` is at `ε_A∈{0,1}` (`ε_A=1` iff state `R` or `D`, `ε_A=0` iff `L`); the leftmost site of `B` is at `2q+ε_B` (`ε_B=1` iff state `R`, else `0`). Hence

\[
G=2q+\varepsilon_B-\varepsilon_A\in\{2q-1,2q,2q+1\}.
\]

Three cases:

1. **`q≤n−1`.** Then `G≤2q+1≤2n−1<n'`, and every term of `w_A^{out}` and `w_B^{in}` in (4) vanishes. Thus `W=0=P(G≥n')`.

2. **`q≥n+1`.** Then `G≥2q−1≥2n+1>n'`, so `P(G≥n')=1`. Conditional on the outside blocks, the incoming gap `l_A=D_A` or `D_A+1` and outgoing gap `r_B=D_B` or `D_B+1` vary with the endpoint states, but the two indicators in each block's contribution never coexist in the same state. Using (4) and state probabilities `P(L)=P(R)=p`, `P(D)=q`:
   \[
   E[w_A^{out}]=2p_Aq_A+p_A^2(x_L+x'_R)\le 2p_Aq_A+2p_A^2=2p_A(1-p_A)\le\frac12,
   \]
   and symmetrically `E[w_B^{in}]≤1/2`. Hence `E[W]≤1=P(G≥n')`.

3. **`q=n` (critical).** Then `G=n'−1,n',n'+1`. Only pairs with `G≥n'` can contribute: `G=n'−1` occurs iff `A≠L,B≠R`, and (4) gives `W=0` there. Enumerating the five contributing pairs `(A,B)=(L,R),(L,L),(L,D),(R,R),(D,R)` and using (4), with `x_L,x'_R∈{0,1}` the two `A`-incoming indicators and `y_R,y'_L∈{0,1}` the two `B`-outgoing indicators (each pair sums to `≤2`),
   \[
   \begin{aligned}
   E[W]&=p_Ap_B\bigl[2q_A+2q_B+p_A(x_L+x'_R)+p_B(y_R+y'_L)\bigr]\\
       &\le p_Ap_B\bigl[2q_A+2q_B+2p_A+2p_B\bigr]
        =p_Ap_B(4-2p_A-2p_B).
   \end{aligned}
   \]
   Meanwhile `P(G≥n')=P(A=L)+P(A≠L)P(B=R)=p_A+(1-p_A)p_B=p_A+p_B-p_Ap_B`. For `s=p_A+p_B≤1`, `p_Ap_B(4-2s)≤(s²/4)(4-2s)≤s` is elementary (equivalently `5s−2s²≤4` for `s∈[0,1]`, and the remaining `p_Ap_B` term gives strict slack); hence `E[W]≤P(G≥n')`.

4. **`a=1`.** `G` is the external gap `M` or `M−1`, and `M≥2n'+8` gives `G>n'`, so `P(G≥n')=1`. From (4) and `p≤1/2,q=1−2p`, `w^{in}+w^{out}≤1` pointwise in every state, so `E[W]≤1`.

This proves the lemma. ∎

Summing Lemma 2 over the `a` block gaps and using (3),

\[
E[I]=\sum_i E[W_i]\le \sum_i P(G_i\ge n')=E[K]. \tag{5}
\]

### 2.4 Variance bound and sharp `κ` bound

Every gap `d≥n'` contributes exactly `n'` to `C=Σ min(d,n')` and every gap contributes nonnegatively, so `C≥n'K` pointwise; hence

\[
E[K]\le \frac{E[C]}{n'}. \tag{6}
\]

Combining (2), (5), (6):

\[
\operatorname{Var}(C)\le \frac12 E[I]\le \frac12 E[K]\le \frac{E[C]}{2n'}. \tag{7}
\]

Let `μ=E[C]≥n'` and `δ=(C−μ)/μ`. Since `Eδ=0`,

\[
E[C]\,E[1/C]=E\!\left[\frac{1}{1+\delta}\right]
=1+E\!\left[\frac{\delta^2}{1+\delta}\right].
\]

Because `1+δ=C/μ≥n'/μ`, we have `1/(1+δ)≤μ/n'`, so

\[
E[C]E[1/C]-1
\le \frac{\operatorname{Var}(C)}{\mu\,n'}
\le \frac{1}{2(n')^2} \tag{8}
\]

by (7). Finally, `E[C]E[1/C]≥1` (Cauchy-Schwarz) and (1) give

\[
\kappa_\beta=\frac{E[C]E[1/C]-1}{E[C]E[1/C]}
\le E[C]E[1/C]-1
\le\frac{1}{2(n')^2}. \tag{9}
\]

If `C` is constant then `κ=0<1/(2n'^2)`; otherwise `δ²>0` on `{C>n'}` where `1/(1+δ)<μ/n'`, so the first inequality in (8) is strict, hence `κ<1/(2n'^2)`. ∎

### 2.5 Exact sharpness and single-block formula

**Adjacent `(1,1)` sector (`n'≥4`).** Two adjacent active blocks with `β=(1,1)`, each with a uniformly chosen one of its two sites. The cyclic gaps between the two occupied sites are `(r,M−r)` with `r=1,2,3` having probabilities `(1/4,1/2,1/4)` (choice pairs `(1,2),(0,2)/(1,3),(0,3)`). Since `r≤3≤n'` and `M−r≥n'`, `C=n'+r`. Thus

\[
E[C]=n'+2,\qquad
E[1/C]=\frac14\frac1{n'+1}+\frac12\frac1{n'+2}+\frac14\frac1{n'+3},
\]

giving

\[
E[C]E[1/C]=\frac{2(n')^2+8n'+7}{2(n'+1)(n'+3)},\qquad
\kappa_{11}(n')=\frac{1}{2(n')^2+8n'+7}. \tag{10}
\]

Hence `(n')^2κ_{11}(n')→1/2`, so the constant in Theorem 1 cannot be improved. For `n'=2` (`n=1`) the third gap is capped; direct exact evaluation gives `κ_{11}(1)=1/65` and the bound `1/8` still holds.

**Single-block `β=2` sector.** One active block, `C=n'` w.p. `1/2` (single site) and `n'+1` w.p. `1/2` (both sites). Then `E[C]=n'+1/2`, `E[1/C]=(1/2)(1/n'+1/(n'+1))`, and

\[
\kappa=\frac{1}{(2n'+1)^2}. \tag{11}
\]

Both formulas are checked exactly for `n=1..50` / `n=1..24` in `checks.py`.

---

## 3. Certified exact computation

`python3 working archive/report/checks.py` (pure Python 3 stdlib, exact `Fraction`, no file reads/network) produced `checks.log`: **10489 PASS / 0 FAIL**. Contents:

- **T1:** `|Δ_y C|≤1` for every block resampling in every state of every enumerated sector.
- **T2:** exact identity `I(S)=Σ_g W_g` and per-gap inequality `E[W_g]≤P(g≥n')` for every enumerates sector/gap.
- **T3:** exact `E[I]≤E[K]≤E[C]/n'` and `Var(C)≤E[C]/(2n')`; observed maxima: `max E[I]/E[K]=1` (232 equality sectors), `max Var/(E[C]/(2n'))=4/5`.
- **T4:** exact `κ<1/(2n'^2)` for all sectors; the largest observed ratio `κ/(1/(2n'^2))` is `128/199` at the adjacent `(1,1)` sector `(L,n)=(12,4)`.
- **T5/T6:** exact sharpness formulas (10),(11).
- **T7:** exact finite tables (rotation representatives with `comp[0]>0`; all nonempty sectors covered by rotation):

| `(L,n)` | `m=1` | `m=2` | `m=3` | `m=4` |
|---|---:|---:|---:|---:|
| `(4,2)` (sublegal, report anchor) | `0` | `1/71` | `1/85` | `11/1131` |
| `(6,1)` (legal `n=1`) | `0` | `1/25` | `1/33` | `331/15691` |
| `(8,2)` (legal) | `0` | `1/71` | `1/85` | `11/1131` |
| `(10,3)` (legal) | `0` | `1/127` | `3/451` | `5/901` |
| `(12,4)` (legal) | `0` | `1/199` | `17/3977` | `19/5299` |

The `(8,2)` and `(12,4)` rows reproduce report and report anchors exactly; special `L=8,n=2,m=5,6` sectors reproduce `κ=1/127`. Total: 1025 sectors; PASS count 10489.

**Errata/audit:** none found in report or report finite `κ` anchors; the `L=4,n=2` sublegal table and the `L=8` table agree. The bound in Theorem 1 is new and does not conflict with any prior constant.

---

## 4. Consumer bridge, scope, and remaining OPEN

- **C14:** closes the “all-`m` proof of `κ≤K/n'^2` for every product-Gaussian sector” item with the sharp constant `K=1/2` and asymptotic sharpness, in 1D product-Gaussian. It does **not** close: all-`m` upper bounds for `β_SDPI, δ², ε_D, ℓ`; dimensions `d≥2` (same rank-one structure but the present gap proof is 1D); non-product/non-Gaussian laws; or actual 4D SU(2) Wilson.
- **C15 / block-averaging route:** the result is on the product-Gaussian testbed only. It shows that, within this local product class, compressed SDPI/M2 leakage decays with exactly the sharp asymptotic rate `1/(2n'^2)`; it gives no actual Wilson `(H2)`, `(BL)`, `(X_avg)`, fibre margin `α_D`, or mass-gap bound. Full-space vs gauge-invariant `||S||`, `ε_X` equality remains `OPEN`.
- **C14 dossier update:** replace the OPEN qualifier on the product-Gaussian all-`m` `κ≤K/n'^2` item by this `PROVED` theorem with `K=1/2`; adjacent `(1,1)` achieves `κ=1/(2n'^2+8n'+7)` and `(n')^2κ→1/2`.

**Canonical labels:** `PROVED` (Theorem 1, Lemmas 0-2, exact formulas, exact finite certificates, all inside the 1D product-Gaussian block testbed). `OPEN` (actual 4D SU(2) Wilson SDPI/H2/κ/M2, all-`m` other SDPI channels, `d≥2`, non-Gaussian laws, Clay).

---

## 5. Files and credits

- `working archive/report/REPORT.md` (this report), `checks.py`, `checks.log` (**10489 PASS / 0 FAIL**), plus exploratory scripts `explore_kappa.py`, `test_influence.py`, `test_var.py`, `test_EI_EK.py`, `test_pergap.py`.
- Internal sources used as data/anchors (read-only): report (`Higher-chaos SDPI exact blocks`), report/222 C14 synthesis, report (independent C14 reproducibility package), report (C14 chief report), `campaigns/report/C14/DOSSIER.md`, `campaigns/report/C15/DOSSIER.md`, report. External credits unchanged from those reports; no external code or data was copied or used as a mathematical input here.
- Public candidate submitted only via `release-process/submit_public.py --wave report --slot report`; the integrator owns review/commit/push. `public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
