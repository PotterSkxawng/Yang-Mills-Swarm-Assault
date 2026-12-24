# earlier report - X1 Red-Team: Product-Gaussian Coherence `C=1` Proof Gap and Certified Survival Tests

**Slot:** earlier report (Campaign C25, X1 Adversarial/Red-Team 1) · **Wave:** report
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **The headline "product-Gaussian sharp `C=1` (`R_coh ≤ n'^3`) is `PROVED`" is not supported by its published proof.** In the 4D product-Gaussian straight-path testbed, the load-bearing step of earlier report/117 (repeated in earlier report/360/376/432 and the report opening summary) - `A`-seam orthogonality `⟨W_{A,σ}(α), W_{A',σ'}(α)⟩ = 0` for `A ≠ A'` - is **false** (`COUNTEREXAMPLE`, exact). For `α=(1,1)` (`m_e=m_f=1`), `A={e}`, `A'={e,f}`:
   \[
   \langle W_{\{e\},+},\, W_{\{e,f\},+,+}\rangle = \tfrac18 \ne 0,
   \qquad
   \langle W_{\{e\},+},\, W_{\{e,f\},+,-}\rangle = \tfrac18 \ne 0 .
   \]
   earlier report §0.3/check F8 and earlier report H2 already found `1/8`; earlier report E360-01, earlier report §2, earlier report §3.2 and earlier report H2 nevertheless re-asserted `A≠A'` orthogonality and certified `C=1` as `PROVED`. Those certifications are **withdrawn**.
2. **What actually follows from the valid algebra:** `PROVED` product-Gaussian all-`g` upper bound `R_coh(g) ≤ 2 n'^3` (earlier report Theorem 2.1 monomial-support proof, independent of the false step); `PROVED` exact lower bound `R_coh(c_e c_f)=n'^3` at adjacent collinear paths, so `C_* := sup R_coh/n'^3` satisfies
   \[
   1 \le C_*^{(\text{prod.Gauss})} \le 2,
   \qquad C_*^{(\text{prod.Gauss})}=1 \text{ remains } \textbf{OPEN}.
   \]
   The only valid `PROVED` conclusion is the exact power/constant range, not sharpness at 1.
3. **Certified survival tests (exact Fraction arithmetic, no floating point):** the full cross-`A` Gram matrix (including nonzero `A⊂A'` couplings) was evaluated exactly for every nearby pair and triple geometry at `n'=4,6` (and full-torus pair sweeps at `n'=4,6,8`, plus multi-edge high-chaos clusters up to `m=10`). **No geometry produced `R_coh/n'^3 > 1`**; the maximum is exactly `1`, attained at adjacent collinear paths. Thus the inequality `R_coh ≤ n'^3` *survives* every exact test; only its proof is broken. A repair needs a genuine cross-`A` Gram estimate, not the false orthogonality.
4. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** All results here are exact finite product-Gaussian model-class statements; no actual-Wilson target, top-tier/a breakthrough claim, or Clay statement is touched.

---

## 1. Exact counterexample to the `A`-seam orthogonality step

### 1.1 Setup (as in earlier report §1.1)

Fine torus `Λ_{2L}`, straight-path block map `b=2`, cube side `n'=2n`. Per coarse path `e`, fine half variables `φ_{e,0},φ_{e,1} ~ N(0,1)` iid, and
\[
c_e=\frac{\phi_{e,0}+\phi_{e,1}}{\sqrt2},\qquad d_e=\frac{\phi_{e,1}-\phi_{e,0}}{\sqrt2},
\]
so `(c_e,d_e)` are iid standard normals across paths. For a coarse Hermite multi-index `α` (`He_α(c)=∏ He_{α_e}(c_e)`, `λ_e=2^{-α_e/2}`), a cube `x` with cut set `A=C(x)∩S` and outside-half signs `σ∈{±1}^A` has leakage
\[
W_{A,σ}(α)=\Big(\prod_{e∈A}\lambda_e He_{\alpha_e}(u_{e,σ_e})\Big)\prod_{f\notin A} He_{\alpha_f}(c_f)
-\Big(\prod_{e∈A}\lambda_e^2\Big)He_α(c),
\qquad u_{e,\pm}=\frac{c_e\pm d_e}{\sqrt2}.
\tag{1}
\]

### 1.2 The counterexample

Take two coarse paths `S={e,f}` and `α=(1,1)` (`m_e=m_f=1`, `λ_e=λ_f=1/\sqrt2`). Expanding (1):
- `A={e}`, `σ=+`: `W_{\{e\},+} = (+\tfrac12) d_e c_f`.
- `A={e,f}`, `σ=(+,+)`: `W_{\{e,f\},+,+} = \tfrac14(c_e d_f + d_e c_f + d_e d_f)`.
- `A={e,f}`, `σ=(+,-)`: `W_{\{e,f\},+,-} = \tfrac14(-c_e d_f + d_e c_f - d_e d_f)`.

Using Gaussian Wick moments (`E[d_e^2]=E[c_f^2]=1`, all other cross moments zero):
\[
\langle W_{\{e\},+}, W_{\{e,f\},+,+}\rangle
= \frac12\cdot\frac14\, E[d_e^2]E[c_f^2]=\frac18,
\qquad
\langle W_{\{e\},+}, W_{\{e,f\},+,-}\rangle=\frac18 .
\tag{2}
\]
These are exact rational numbers, verified independently in `checks.py` and symbolically in `coherence_redteam.py`. They are nonzero. Note `A={e} ⊂ A'={e,f}`: the error in earlier report §1.2 item 1 is that `W_{A,σ}` is a **difference of two products**, not a single product `∏_{e∈A}(T_{e,σ_e}-C_e)`; when `A∩A'≠∅`, cross terms between the `T`-product and the coarse subtraction survive the edge factor that vanishes for `e∈A△A'`.

### 1.3 The fixed-`A` sign Gram is correct (and is not enough)

For a **fixed** `A`, (1) does imply
\[
\|W_{A,σ}(α)\|^2=D_T-D_C,\qquad
\langle W_{A,σ}(α), W_{A,σ'}(α)\rangle=-D_C<0\quad(σ\ne σ'),
\]
with `D_T=(∏_{e∈A}λ_e²)α!`, `D_C=(∏_{e∈A}λ_e⁴)α!`. For `α=(1,1)`:
`||W_{\{e\},+}||²=1/4`, `<W_{\{e\},+},W_{\{e\},-}>=-1/4` (`A={e}`, `D_T=1/2, D_C=1/4`), and
`||W_{\{e,f\},+,+}||²=3/16`, `<W_{\{e,f\},+,+},W_{\{e,f\},+,-}>=-1/16` (`A={ef}`, `D_T=1/4, D_C=1/16`).
All six numbers are exact-checked. They justify the fixed-`A` bound only; the numerator of `||Σ_x w_x||²` also contains `A≠A'` blocks of size `1/8`, omitted in earlier report/117.

---

## 2. Full Gram decomposition and why the known repair attempts fail

For fixed `α`, the exact numerator is
\[
\Big\|\sum_x w_x(He_α)\Big\|^2
=\sum_{A,σ}\sum_{A',σ'} N(A,σ)N(A',σ')\,\langle W_{A,σ}(α),W_{A',σ'}(α)\rangle,
\tag{3}
\]
with `N(A,σ)` the exact cube-anchor count. earlier report's proof deletes all `A≠A'` terms in (3). The deleted sum is not zero and is **not sign-definite**:

| Geometry (`n'=4`, `α=(1,1)`) | true `N` | diagonal-only `N_diag` | cross `N−N_diag` | `R_true` | `R_diag` |
|---|---:|---:|---:|---:|---:|
| collinear adjacent `y=(-1,0,0,0), d=0` | `2048` | `2048` | `0` | `64 = n'^3` | `64` |
| transverse adjacent `y=(0,1,0,0), d=0` | `256` | `256` | `0` (cancels) | `64/11` | `64/11` |
| perpendicular shared base `y=0, d=1` | `1584` | `2096` | `−512` | `1584/35` (`R/n'^3=99/140`) | `2096/35` (`131/140`) |

The cross sum can also be **positive**: for `n'=4`, three parallel paths at `e0=(0,0,0,0)` dir 0, `e1=(0,1,0,0)` dir 0 (transverse adjacent), `e2=(1,0,0,0)` dir 0 (collinear adjacent), `α=(1,1,1)`:
`N_true=1728`, `N_diag=1472`, cross `=+256`, `D=46`, `R/n'^3 = 1728/(46·64)=27/46≈0.587<1`.
Among the 595 unit-displacement triple configurations at `n'=4`, cross contributions are positive in 90, negative in 459, zero in 46. Hence neither "drop cross terms" nor "cross terms are nonpositive" is valid; a correct proof of `R_coh≤n'^3` must control (3) with cancellations/slack between blocks.

---

## 3. Certified exact survival tests (no counterexample to the inequality)

All computations use exact `Fraction` arithmetic and exhaustive cube-anchor counts (union of cut faces; states: cut `±`, fully inside/outside) for the straight-path geometry on fine torus `Z_M^4`, `M=2L`, `L=n'+4`. Code: `coherence_redteam.py`, `search_triples.py`, `sweep_pairs.py`, `cross_decomp.py`, `checks.py` (all pure Python 3 stdlib).

### 3.1 Exhaustive/structured results

| Test | `n'` | `α` | coverage | max `R/n'^3` | witness |
|---|---:|---|---|---:|---|
| pairs | 4,6 | `(1,1),(2,1),(2,2),(3,1),(3,2),(4,4)` | nearby displacements (`|Δ_i|≤1` at 4; `≤2` at 6) | `1` exactly | collinear adjacent |
| full pair sweep | 4,6,8 | `m∈{1,2,4,8}` equal | all `y0,y1 mod L`, `y2,y3∈{0,1}`, dirs 0,1 (`m` values) | `1` exactly | collinear adjacent |
| transverse adjacent pair | 4,6,8,10 | `m=1..12` equal | exact formula `2(1−2/n')²/(3+10/n')` at `m=1`; other `m≤0.533` | `0.53333` (`n'=10,m=2`) | - |
| perpendicular shared base | 4,6 | `m=1,2,3,4,6,10` | two/three/four dirs at same base | `<1`, monotone to 1 | `m=10`: dirs01 `0.999908`, dirs012 `0.999999981`, dirs0123 `0.999999999996` (`n'=4`) |
| triples | 4 | `(1,1,1)` | 8515 configs (radius≤2); 595 unit configs | `1` exactly | config containing collinear adjacent pair |
| pairs/triples | 4,6 | `(1,1)` etc. | 3 perpendicular dirs cluster exact | `0.960564516…` (`n'=4`, `11911/12400`), `0.982244636…` (`n'=6`) | - |

Key exact values verified by `checks.py` (10/10 PASS):
- single-edge `He_m`: `R_coh/n'^3=(2^m−2)/(2^m−1)` (`2/3,6/7,14/15,…→1`), so `C_*≥1` and collinear adjacent pair attains `R_coh=n'^3` exactly (`n'=4`: `N=2048, D=32, R=64`; `n'=6`: `23328/108=216`; `n'=8`: `131072/256=512`).
- transverse adjacent `m=1`: `1/11, 4/21, 9/34, 8/25` at `n'=4,6,8,10` (confirms earlier report/356/368/432 arithmetic; refutes earlier report's `1/9,4/15,…→2`).
- perpendicular shared base `n'=4`: `R=1584/35`, `R/n'^3=99/140`, `N_diag=2096`, cross `=−512`.
- `n'=6` perpendicular shared base: `R/n'^3=27/34≈0.794118`, `R_diag/n'^3≈0.950980`, cross `=−3888`.
- `n'=4` dirs012 triple `m=1`: `R/n'^3=11911/12400≈0.9605645`.

### 3.2 What this certifies and what it does not

It certifies that the inequality `R_coh(He_α)≤n'^3` is not refuted by any exact configuration in these families, and that the claimed sharp constant `C_*=1` is numerically/arithmetically consistent. It is `NUMERICAL`/exact-finite evidence, **not** a proof; the universal statement `C_*=1` remains `OPEN`, with proven bracket `1 ≤ C_* ≤ 2`.

---

## 4. Red-team audit trail (explicit corrections)

| Target | Finding | Label / action |
|---|---|---|
| earlier report §1.2 item 1; earlier report §2.4; earlier report §3.2 | `⟨W_{A,σ},W_{A',σ'}⟩=0` for `A≠A'` is false: `α=(1,1)` gives `1/8` for `A={e}, A'={e,f}` | `COUNTEREXAMPLE`; retract the `C=1` proof |
| earlier report E360-01; earlier report §2/§5; earlier report H2; earlier report | Certify "`C=1` sharp `PROVED`" by repeating the false orthogonality; earlier report's referee enumeration (`adjudicate_coh.py`) tests only `R` values (all ≤1), not the Gram proof step; earlier report check B verifies only the fixed-`A` sign Gram | `ERRATUM`; downgrade product-Gaussian `C_*=1` to `OPEN` in `[1,2]` |
| earlier report §0.3 & check F8; earlier report H2 | Already computed the `1/8` cross-`A` product and declared scalar `C_*` `OPEN` in `[1,2]`; their status is the correct one | confirm `PROVED` counterexample / `OPEN` status |
| earlier report adjudication table (`1/11, 4/21, 9/34`, `13/37, 20/63, 95/282`) | Exact pair ratios confirmed here (and `R_coh=collinear n'^3`); these are valid computations but do not prove the all-`g` bound | keep as exact finite data |
| report opening summary line "product-Gaussian coherence adjudicated sharp C=1 … residual proof-gap audit still required" | This slot resolves the residual audit: the proof gap is real; `PROVED C=1` is not established; no counterexample to the inequality found | patch public status to `OPEN` in `[1,2]` |
| earlier report / earlier report | `C=2` and `10/9` claims remain refuted (exact values `2(1−2/n')²/(3+10/n')→2/3`; `H_2H_2→14/15`); no rehabilitation from this audit | unchanged |

**Consumer impact.** (i) Any product-Gaussian consumer citing `R_coh≤n'^3` as a proved theorem must use the valid `2n'^3` bound or relabel conditional on the open `[1,2]` gap. (ii) Actual-Wilson consumers (`R_coh≤C n'^3` all-`g`/all-order; `κ≤α_D C/n'`) are unaffected mathematically because both constants keep the `n'^3` power, and the actual-Wilson target remains `OPEN`; the Wilson `V_2` channel still only forces `C≥1`. (iii) No actual 4D SU(2) Wilson statement or Clay status changes.

**Repair target (explicit, falsifiable).** Prove or refute the cross-`A` Gram inequality for (3): either
\[
\sum_{A≠A'}\sum_{\sigma,\sigma'} N(A,\sigma)N(A',\sigma')\langle W_{A,\sigma},W_{A',\sigma'}\rangle
\;\le\; n'^3 D_{\rm coh} - N_{\rm diag},
\]
or construct an explicit multi-edge `α`/torus geometry with `R_coh(He_α)>n'^3` (a counterexample in `(1,2]`). Our exact search to date finds none; the sharp constant `C_*` is `OPEN` in `[1,2]`.

---

## 5. Files and reproducibility

- `the working archive report/coherence_redteam.py` - exact Gram/inner-product engine + pair scan (`python3 coherence_redteam.py`).
- `the working archive report/search_triples.py` - cached exact pair/triple scanners.
- `the working archive report/sweep_pairs.py` - full-torus pair sweep `n'=4,6,8`.
- `the working archive report/cross_decomp.py` - true vs diagonal-only vs cross numerator decomposition.
- `the working archive report/checks.py` - self-contained 10-check exact suite (`SUMMARY PASS=10 FAIL=0`).
- Logs: `pair_scan.log`, `pairs_alpha.log`, `triples_scan.log`.

**Final labels.** `COUNTEREXAMPLE` to earlier report/117/358/360/376/432 `A`-seam orthogonality and to the `PROVED C=1` certification; `PROVED` exact bracket `1 ≤ C_*^{prod.Gauss} ≤ 2` (upper via valid monomial support, lower via exact collinear pair `R=n'^3`); `OPEN` product-Gaussian sharp `C_*=1`; `NUMERICAL`/exact-finite survival tests (no ratio `>1` found); actual 4D SU(2) Wilson and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
