# earlier report - Red-Team 3 (X3), Campaign C15: boundary cases and counterexamples for the (CB0)/(CB1)/(UCA) bridges

## Integrator card

- **Exact claims / labels:** (1) **PROVED (abstract positive-transfer class):** sharp `ψ`-form CB1 bridge `CB1-ψ*`: terminal `ψ_c≤θ` and summed box budget `C` imply the fine one-box bound `X_f≤x=1/8192` **iff** `θ+C≤g(x)=2x−ε_c`; this strictly sharpens the valid non-sharp repair `ψ_c≤1/4097−C` by the exact slack `g(x)−1/4097=1/(4096·4097)−ε_c=4.4687…×10⁻⁸`. (2) **PROVED (same class):** exact X-form feasibility region: terminal `X_c≤x−δ` plus budget `C` implies `X_f≤x` iff `δ>x` (vacuous) or `0≤δ≤x` and `2δ−C≥ε_c`; equality is sharp, `δ=x` gives `C≤g(x)`, `δ=ε_c/2` gives `C≤0`, `δ=0` fails even at `C=0`. (3) **COUNTEREXAMPLE (abstract positive-transfer class) / QUALIFICATION:** the parenthetical `(or gap ≥b)` alternative of `(CB0)/(CB1)` is not a standalone bridge: with `M` excited weights and normalized gap `≥b`, the sharp worst case is `X(T)≤log(1+M e^{−bT})`, and a gap-`1` family with `M_T=⌊(e^x−1)e^T⌋+1` has `X(T)>x` for every `T`; a spectral-tail/multiplicity bound is required. (4) **PROVED (abstract positive-partition class):** the finite-box `(CB0)` no-go extends from finite box lists to every box-side set `B` with infinitely many doubling orbits outside `B∪2B`; cofinite `B` marks the exact limit of the disjoint-orbit mechanism. (5) **ERRATUM/QUALIFICATION:** seed statements that the displayed X-form CB1 with summed budget `<1/4097` alone gives the fine one-box bound/E are false for symmetric `ε_*<ε_c`; earlier report's `ε_c` threshold is confirmed and its `ψ` repair sharpened. (6) `(UCA)` literal counterexample re-certified; actual 4D SU(2) Wilson `(CB0)/(CB1)/(UCA)/(UPT)/(R_p)/E` remain **`OPEN`**.
- **Scope:** exact positive-transfer/positive-partition-function algebra and countermodels; **not** actual 4D SU(2) Wilson proofs or counterexamples.
- **Constants:** `x=1/8192`, `ε_c=log(1+(e^x−1)²)=1.4902980201734588…×10⁻⁸`, `g(x)=2/8192−ε_c=2.4412572201979827×10⁻⁴`, `1/4097=2.440810349035880×10⁻⁴`, `g(x)−1/4097=1/(4096·4097)−ε_c=4.46871162×10⁻⁸`, `a_*=log(1/(e^x−1))=9.010852311502157…`.
- **Files:** `the working archive report/REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log`.
- **One-line public summary:** sharp feasibility boundaries and counterexamples for the (CB0)/(CB1)/(UCA) bridges: the exact ψ-form CB1 threshold, a gap-without-multiplicity counterexample, and the sharp finite-box (CB0) support criterion.
- **Opening / seed exploited:** earlier report §1-§2 positive-transfer envelope and `ε_c` threshold; RG_CROSSOVER_ATTACK §5 `(CB0)/(CB1)` definitions and Theorems 1-2; earlier report D1-D7 `(UCA*)`; earlier report §5; earlier report Thm 4; earlier report Prop. 4; earlier report §5.3.
- **Ledger item moved:** `C15-L5` (`(CB0)/(CB1)/(UCA)` exact bridges and background-seed requirements) - new sharp boundary theorems, gap-alternative counterexample, finite-box support criterion, and seed errata/qualification; all actual-Wilson leaves stay `OPEN`.

---

## 1. Setting and exact positive-transfer identities

Consider a positive trace-class (or finite-rank) transfer operator `R` on a spatial torus, normalized so its top eigenvalue is `1` with simple top state, and excited eigenvalues `r_i∈[0,1]` (if the top has multiplicity, count additional `1`s among `r_i`; in the small-`X` regime below multiplicity is 1). For integer `T≥1` put
\[
s:=\sum_{i\ge1}r_i^T=e^{X(T)}-1,\qquad q:=\sum_{i\ge1}r_i^{2T}=e^{X(2T)}-1,\qquad \psi:=2X(T)-X(2T).
\]
Positivity gives `0≤q≤s²`, hence
\[
g(X):=2X-\log\!\bigl(1+(e^X-1)^2\bigr)\ \le\ \psi\ \le\ 2X, \tag{1.1}
\]
with `g` strictly increasing on `[0,\log 2]` (earlier report §1). Also `q≤s` termwise, so `X(2T)≤X(T)` and
\[
X\ \le\ \psi. \tag{1.2}
\]
The one-box CB1/Theorem-2 telescope (RG_CROSSOVER §2, earlier report §2.1) gives for any reference sequence `Ã_r` with `Ã_0=A_f` and residuals `W_r`, and box comparison errors `ε_{r,1},ε_{r,2}`,
\[
|\psi_f-\psi_c|\le C:=\sum_r(2\varepsilon_{r,1}+\varepsilon_{r,2}). \tag{1.3}
\]
Here `ψ_c=ψ_T(Ã_K)`, `ψ_f=ψ_T(A_f)`, and the target one-box bound is `X_f:=X(T;A_f)≤x:=1/8192`. Put
\[
\varepsilon_c:=2x-g(x)=\log(1+(e^x-1)^2)=1.4902980201734588\ldots\times10^{-8}, \tag{1.4}
\]
so `g(x)=1/4096−ε_c=2.4412572201979827×10^{-4}`. Exact rational Taylor/alternating brackets in `checks.py` give `1.4902980201730×10⁻⁸<ε_c<1.4902980201740×10⁻⁸` and `g(x)>1/4097`, with exact slack
\[
g(x)-\tfrac1{4097}=\tfrac1{4096\cdot4097}-\varepsilon_c=4.46871162\ldots\times10^{-8}. \tag{1.5}
\]
(Indeed `1/4096−1/4097=1/16,781,312`.)

---

## 2. Theorem 1 - exact sharp `ψ`-form CB1 bridge (`PROVED`, abstract positive-transfer class)

> **Theorem 1.** Fix `T≥1`, `x=1/8192`, `θ≥0`, `C≥0`. Suppose terminal coarse data satisfies `ψ_c≤θ` and the telescope budget is `C`. Then every compatible final positive transfer operator with `|ψ_f−ψ_c|≤C` satisfies `X_f≤x` **if and only if**
> \[
> \theta+C\le g(x)=2x-\varepsilon_c. \tag{2.1}
> \]
> In particular, if the terminal datum is the coarse trace `X_c`, then `ψ_c≤2X_c` and the sufficient symmetric condition is the sharp X-form region of Theorem 2 below.

**Proof of sufficiency.** If `θ+C≤g(x)`, then `ψ_f≤ψ_c+C≤g(x)`. If `X_f>x` and `X_f≤\log2`, monotonicity of `g` on `[0,\log2]` gives `g(X_f)>g(x)`, contradicting `g(X_f)≤ψ_f`. If `X_f>\log2`, then (1.2) gives `ψ_f≥X_f>\log2>g(x)`, again a contradiction. Hence `X_f≤x`. ∎

**Proof of necessity (sharpness).** Assume `θ+C>g(x)`. Choose `ψ_f∈(g(x), θ+C]`. Set `ψ_c:=max(0,ψ_f−C)≤θ`; then `|ψ_f−ψ_c|≤C`. Every value `ψ_c≥0` is realizable as `2X−X(2T)` of a positive normalized spectrum (for `ψ_c` small use a rank-one excited weight `y>0` with `ψ_c=g(\log(1+y))`; for larger values use `N` equal tiny excited weights `y_i` with `s=e^{X}-1` and `q=s²/N`, spanning `[g(X),2X)` as `N` varies, and take `X=ψ_c/2`). For the final spectrum, since `ψ_f>g(x)`, choose `X_f>x` with `g(X_f)≤ψ_f` (for `ψ_f≤\log2`, take the rank-one weight with exact `g(X_f)=ψ_f`; for larger `ψ_f`, any `X_f>x` with small enough `X_f` works). The box free-energy errors realizing `Δψ=ψ_f−ψ_c` have minimal cost `|Δψ|`: indeed `Δψ=2Δ\log Z_{Λ_1}−Δ\log Z_{Λ_2}`, so choosing `Δ\log Z_{Λ_2}=0`, `Δ\log Z_{Λ_1}=Δψ/2` gives `2ε_1+ε_2=|Δψ|≤C` (with the top-eigenvalue shift `a=TΔ\log λ_1` absorbing the rest). Thus the budget holds while `X_f>x`. ∎

**Comparison with earlier report.** earlier report's repaired `(CB1-ψ)` requires `ψ_c≤1/4097−C` (and `C<1/4097`). Since `1/4097<g(x)` by (1.5), that condition is valid but **strictly non-sharp**: it wastes the entire `4.4687×10⁻⁸` gap in `ψ`. The exact repair is
\[
\boxed{\ \psi_c+C\le g(x)=1/4096-\varepsilon_c\ }\tag{2.2}
\]
with no separate `1/4097` ceiling. In a symmetric parameterization `ψ_c≤g(x)−ε_*`, `C≤ε_*`, (2.2) holds for every `ε_*≥0` (including the boundary `ε_*=0`); unlike the X-form, there is no positive lower threshold once the observable is `ψ`.

**Certified witness at the boundary:** in `checks.py`, the rank-one rational spectrum `y=1/8190` has `X=\log(1+y)∈(1.22092668×10^{-4},1.22092669×10^{-4})>x` and `ψ=g(X)∈(2.44170428×10^{-4},2.44170429×10^{-4})<1/4000`. For `θ=0` (trivial terminal) and `C=1/4000`, `θ+C>g(x)`, so this is an exact rational counterexample to the claimed bound under `θ+C>g(x)`. ∎

---

## 3. Theorem 2 - exact X-form feasibility boundary (`PROVED`, abstract positive-transfer class)

> **Theorem 2.** Fix `x=1/8192`, `δ∈R`, `C≥0`. Consider the hypothesis `X_c≤x−δ` and telescope budget `C`. The implication "for every compatible final spectrum, `X_f≤x`" holds **iff**
> \[
> \delta>x\quad\text{(hypothesis vacuous, since }X_c\ge0\text{),}\qquad\text{or}\qquad 0\le\delta\le x\ \text{ and }\ 2\delta-C\ge\varepsilon_c. \tag{3.1}
> \]
> For `δ<0` it always fails; for `0≤δ≤x` it fails iff `2δ−C<ε_c`. At equality `2δ−C=ε_c` it holds (non-strict); the boundary is sharp.

**Proof.** If `δ>x`, then `x−δ<0`, impossible for `X_c≥0`, so the implication is vacuous. For `δ≤x`, the worst terminal spectrum for the one-box bound is the many-tiny limit `q→0`, giving `sup ψ_c=2X_c=2(x−δ)` (approachable with `N` equal excited weights, `N→∞`). Thus a guarantee for all final spectra with `|Δψ|≤C` requires `2(x−δ)+C≤g(x)=2x−ε_c`, i.e. `2δ−C≥ε_c`. Sufficiency follows from `g(X_f)≤ψ_f≤ψ_c+C≤2(x−δ)+C≤g(x)` plus the `X_f>\log2` exclusion as in Theorem 1. Necessity for `2δ−C<ε_c` is the many-tiny terminal / rank-one final construction of earlier report §2.3 (with `Δψ` chosen so `|Δψ|≤C`), which works for any `C≥0` and `δ≤x`; for `δ<0` choose `X_c=x−δ+small` and `X_f>x`. ∎

**Boundary table (exact brackets in `checks.py`):**

| terminal margin δ | `C_max(δ)=2δ−ε_c` | verdict / witness |
|---|---:|---|
| `δ<0` | `<0` | always fails |
| `δ=0` | `−ε_c<0` | fails even at `C=0` (terminal `X_c=x`, zero box-log counterexample) |
| `δ=ε_c/2=7.45149010…×10⁻⁹` | `0` | holds at `C=0` (equality), fails for every `C>0` |
| `δ=x=1/8192` | `g(x)=2.4412572202×10⁻⁴` | `C=1/4097` holds; `C=2.4413×10⁻⁴` fails |
| `δ>x` | vacuous | no terminal spectrum satisfies `X_c≤x−δ<0` |

The rational tests `2δ−ε_c` at `δ=7.451491×10⁻⁹` (positive) and `δ=7.45149×10⁻⁹` (negative), plus `C=1/4097<g(x)<2.4413×10⁻⁴`, are certified as exact `Fraction` inequalities. This confirms and completes earlier report's threshold `2δ−C≥ε_c` by adding the `δ>x` vacuity branch and the exact equality/boundary signs. ∎

---

## 4. Gap alternative: sharp gap-multiplicity-trace counterexample (`COUNTEREXAMPLE`, abstract positive-transfer class)

Both `(CB0)` and `(CB1)` in earlier report/RG_CROSSOVER are written with the parenthetical "(or has gap `≥b>0`)". The following sharp statements show that **gap alone is not a substitute for the one-box trace bound**.

> **Proposition 3.** Let `T≥1`, `b>0`, and suppose the normalized transfer operator has at most `M` excited eigenvalues and normalized gap `≥b` (all `r_i≤e^{−b}`). Then
> \[
> X(T)=\log\!\Bigl(1+\sum_{i=1}^{M}r_i^T\Bigr)\le\log(1+M e^{-bT}), \tag{4.1}
> \]
> with equality for `r_1=\dots=r_M=e^{−b}` (simple top eigenvalue, gap exactly `b`). Hence `X(T)≤x=1/8192` iff
> \[
> bT\ \ge\ a_*+\log M,\qquad a_*:=\log\frac1{e^x-1}=9.010852311502157\ldots \tag{4.2}
> \]
> Equivalently, a violation `X(T)>x` is possible at gap `b` iff `M>(e^x−1)e^{bT}`. In particular, with no multiplicity/tail bound, for every `b>0,T≥1` and every `ε>0` there is a finite-rank positive transfer operator with simple top `1`, normalized gap `≥b`, and `X(T)>ε`.

**Proof.** Each `r_i^T≤e^{−bT}`, so the sum is at most `Me^{−bT}`; equal excited weights attain it. Solving `log(1+Me^{−bT})≤x` gives (4.2). Taking `M` arbitrary finite proves the last assertion. ∎

**Uniform gap counterexample.** Fix `b=1` and for each integer `T≥1` take `M_T:=⌊(e^x−1)e^T⌋+1` equal excited weights `e^{−1}` (simple top `1`, gap exactly `1`). Then `X(T)=\log(1+M_T e^{−T})>x` for every `T`: exact rational bounds in `checks.py` verify `T=1,2,5,10`, e.g. at `T=10`, `M_{10}=3` and `X(10)=1.361905149383×10^{-4}>1.220703125×10^{-4}=x`. Consequently no `t0` satisfies `(B_tun)` for this family: for every box time `T` the one-box trace exceeds `1/8192`. The `(B_tun)⇒E` route can therefore not consume a bare uniform gap; the bridge must include an explicit spectral-tail/multiplicity hypothesis (as a controlled strong-coupling class does, or the bound `M(T)≤M_0e^{bT}` with `M_0≤e^x−1`).

**Scope.** This is a counterexample to the implication `gap≥b ⇒ X≤1/8192` in the abstract positive-transfer class, not to actual 4D SU(2) Wilson strong-coupling estimates (where a controlled class supplies the missing tail). It flags that the parenthetical wording of `(CB0)/(CB1)` is incomplete if read as a standalone alternative. ∎

---

## 5. Sharpened finite-box `(CB0)` separation criterion (`PROVED`, abstract positive-partition class)

earlier report Theorem 4 shows: for every finite set of box sides `B` there is a prime `q` avoiding `B∪2B`, and the profile `log I_N(q^K)=1/16·1_{N≥K+1}` satisfies all `(CB0)` box data (`D=0`, `X=0`) while violating `(R_0)`. We record the exact support criterion behind the construction.

> **Proposition 4.** Let `B` be any set of positive integer box sides (for example all cube sides in a `(CB0)`-type list, with all other fixed-box logs set to zero). If the complement of `B∪2B` contains infinitely many doubling-orbit classes `{2^j S}_{j≥0}`, choose recursively `S_K∉B∪2B` with distinct doubling orbits and set `log Z_N(S)=v_N S^4+\log I_N(S)` with `F_N=v_N`,
> \[
> \log I_N(S)=\tfrac1{16}\,\mathbf 1_{S=S_K,\ N\ge K+1}\quad(S_K\text{ chosen}),\qquad 0\ \text{otherwise}. \tag{5.1}
> \]
> Then:
> 1. `D_N(S)=0` for every `S∈B` (all fixed-box `(CB0)` data hold with zero action, `X=0≤1/8192`);
> 2. at `S=S_K`, `D_{K+1}(S_K)−D_K(S_K)=16\cdot(1/16)=1` (since `2S_K` lies on a different side/orbit and has `I=0`);
> 3. `(R_0)` fails for every finite `C_0` once `3^K>17C_0` (with rate `x_K=3^{-K}`): `(R_0)` at `S_K,2S_K` would give `1=|D_N(S_K)−D_K(S_K)|≤17C_0 3^{-K}`.

In particular the separation holds for **every finite `B`** (recovering earlier report) and every infinite `B` with zero density/avoiding some prime-power orbit (e.g. `B={2^j:j≥0}`, using `S_K=3^K`). The mechanism is sharp in the following sense: if `B` is cofinite (`B={n≥N_0}`), then `B∪2B` contains every `n≥N_0`, so only finitely many positive integers lie outside `B∪2B`; no infinite hidden defect orbit of the disjoint-side type exists. (This does not contradict `(CB0)⇒E`; it identifies the exact limit of the finite-box separation.)

Certified checks: for `B={1,2,3,4,6,12,1012,2024}`, `5^K∉B∪2B` for `K=1..20`, `D` jump `=1` at `K=1,2,3,5`, all `D(S)=0` on `B`, and `(R_0)` contradiction for `C_0=1,10,100,10^6`; for infinite dyadic `B={2^j:0≤j≤40}`, `3^K∉B∪2B` for `K=1..20`; cofinite `B` complement is confined below `100`. ∎

---

## 6. `(UCA)`/`(UCA*)` audit and seed errata

### 6.1 Literal `(UCA)` counterexample and fixed-reference requirement (`PROVED`/`COUNTEREXAMPLE`, inherited)

Re-certified exactly in `checks.py`: `n_0=2`, `a=1`, `θ_*=0.1≤a/4`; single-site activity `u=0.01` on the `n_0` torus and `0` on the `2n_0` torus satisfies both separate KP bounds (`u e^a≤0.0272<0.1`) yet
\[
D=16\,n_0^4\log(1+u)=256\log(1.01)=2.547284698\ldots>2/137=0.0145985\ldots
\]
(exact rational lower bound `256·(1/100−1/20000)=2.5472>2/137`). With one common single-site activity on both tori, `Z_n=(1+u)^{n^4}` gives `D=(16n_0^4−(2n_0)^4)\log(1+u)=0` identically. Thus the common-specification/fixed-reference clause of `(UCA*)` (earlier report D2) is load-bearing and unchanged; literal `(UCA)` remains refuted. The admissible `u`-window for the counterexample is nonempty (`u<1/(4e)=0.09197…` at `a=1`). No new `(UCA*)` counterexample is found; its actual-Wilson status remains `OPEN`.

### 6.2 Seed errata / qualifications on `(CB1)` and `(CB0)` (`ERRATUM`/`QUALIFICATION`)

1. **Stale sufficient-budget wording in the seed corpus.** earlier report §5.3 edge B9 states `(CB1)` with "fixed-box summed free-energy comparison budget `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*<1/4097`. Implies `E` by the telescope"; earlier report D5 says the same; earlier report Prop. 4 item 3 summarizes `(CB1)` as requiring "summed budget `<1/4097`". For the displayed X-form terminal bound `X_c≤1/8192−ε_*` these statements are **false as written** for symmetric `0≤ε_*<ε_c` in the abstract positive-transfer class: earlier report's counterexample (confirmed by Theorem 2) has `X_f>x` while the budget is `≤ε_*<ε_c<1/4097`. The correct statement requires either the sharp X-form condition `2δ−C≥ε_c` or the exact `ψ`-form condition `ψ_c+C≤g(x)` (Theorem 1), not the bare budget `<1/4097`. This does not show `E` itself fails in the counterexample (only the one-box intermediate `(B°)` fails); it corrects the stated bridge route.
2. **Non-sharp `ψ` repair in earlier report.** earlier report `(CB1-ψ)` with `ψ_c≤1/4097−C` is valid, but Theorem 1 shows the sharp threshold is `ψ_c+C≤g(x)=2x−ε_c`; the exact slack is `4.46871162×10⁻⁸` in `ψ`. The sharp repair is `(CB1-ψ*)` in (2.2).
3. **Gap parenthetical.** The `(CB0)/(CB1)` parenthetical "(or gap `≥b>0`)" is not valid as a standalone alternative without a spectral-tail/multiplicity hypothesis (Proposition 3); the controlled strong-coupling class or an explicit tail bound should be named.
4. **earlier report Theorem 4 and earlier report §2.3 threshold survive audit** and are extended/supplemented by Proposition 4 and Theorem 2 respectively.

---

## 7. Reproducibility and checks

All files are in `the working archive report/`. Run from that directory:
```sh
python3 checks.py > checks.log
```
Pure Python 3 stdlib (`fractions`, `decimal`, `sys`), deterministic, reads no files. Exact rational `Fraction` Taylor/alternating bounds certify every inequality; `Decimal` (90-digit) values are display only. `checks.log` records **SUMMARY: PASS=73 FAIL=0** (after the bracket fix; all sections S0-S4), covering:
- S0: rational brackets for `ε_c`, `g(x)`, `1/4097`, exact slack identity `g(x)−1/4097=1/(4096·4097)−ε_c`, `a_*` display;
- S1: exact rational `ψ`-threshold witness (`y=1/8190`), `C_max(δ)` boundary signs at `δ=0`, `ε_c/2`, `x`, `δ>x` vacuity;
- S2: gap multiplicities `M_min` at `bT=10`, rank-one threshold `M=1`/`M=2` around `a_*`, gap-`1` uniform family `M_T` at `T=1,2,5,10`;
- S3: finite/infinite/cofinite box-set support criterion and `(R_0)` contradictions for `C_0=1,10,100,10^6`;
- S4: literal `(UCA)` counterexample, KP bound, common-activity `D=0`.

**Limits.** Every new positive theorem is exact algebra/analysis in the abstract positive-transfer or positive-partition class; every counterexample is in that abstract class. No actual 4D SU(2) Wilson `(CB0)/(CB1)/(UCA)/(UPT)/(R_p)/E`, mass gap, or Clay statement is proved or refuted. No external source was used; no shared/public files edited.

*End of earlier report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
