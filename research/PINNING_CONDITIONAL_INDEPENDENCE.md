# Hidden-holonomy pinning: conditional-independence bound and thresholds

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing here is a proof or refutation for the actual 4D SU(2) Wilson tower; the actual-Wilson question remains `OPEN`.

---

## 0. Verdict at a glance

1. **`PROVED` (Theorem 1, exact conditional-independence pinning bound).** In the row/torus model, if the hidden variables `H` are *site-wise conditionally independent given the visible variables* `V`, then for any cube family `{I_x}` and any `f` with `E[f|V]=0`,
   \[
   \sum_x E\,\mathrm{Var}\big(f\mid \sigma(V,H_{I_x^c})\big)\ \ge\ N_{\min}\,\|f\|^2,\qquad N_{\min}=\min_{\emptyset\ne A\subseteq H}\#\{x:I_x\cap A\ne\emptyset\}.
   \]
   On a `d`-dimensional torus with cube side `n'`, every hidden coordinate lies in at least `n'^d` cubes, so `N_min ≥ n'^d` and hence **`C_A^min ≤ 1`** in the standard normalization `E'_{n'}(f)=n'^{-d}\sum_x E\,\mathrm{Var}(f\mid\text{outside cube }x)`. In the report row toy (`M=2L` fine row holonomies, cube side `n'`, `E'=(M/n'^2)\sum_{x=0}^{M-1} E\,\mathrm{Var}(\cdot\mid\text{outside interval})`) this gives
   \[
   \boxed{\ C_A^{min}\le \frac{n'}{M},\qquad R:=\frac{M}{n'}C_A^{min}\le 1\ }
   \]
   uniformly in `M≥n'`, `n'`, and in **all** visible-visible and hidden-visible couplings (no ferromagnetic/`β>0` restriction is needed - only conditional independence of hidden coordinates given visible).

2. **`PROVED` Corollary (report pinned alternating Ising toy).** With even rows visible and odd rows hidden and arbitrary couplings between neighbouring rows, the hidden rows are conditionally independent given the visible rows. Hence `R ≤ 1` for all `M,n',J`. Exact finite-volume Lanczos computations (`pin_scan.log`, 142 points: `M=6,8,10,12`, all `n'=1..M-1`, `J∈[-1,4]`, plus asymmetric edge couplings) confirm `max R = 1.000000000`; equality occurs at `J=0` (product law), at the trivial endpoint `n'=M`, and (numerically) at `n'=1`. report's pinned trial function at `M=12,n'=4,J=3` is the exact minimizer to `4×10^{-10}`: exact `C_A^min=0.277780053`, proving their `J`-uniform pinning observation extends to **all `M,n',J`**, not just their table.

3. **Exact hidden-only (Counterexample B) scaling and tower threshold (partly `PROVED`, full-space `NUMERICAL`).** For the full-support hidden-only cyclic Ising family (`J_v=J_p=0`, hidden coupling `J_h`), with `n'=2` the exact full-space Lanczos eigenvalue is
   \[
   \lambda_{\min}=M\,\frac{1-\tanh(2J_h)}{2},\qquad
   C_A^{min}=\frac{e^{4J_h}+1}{M}=\frac{e^{4J_h}+1}{2L},\qquad
   R=\frac{M}{2}C_A^{min}=\frac{e^{4J_h}+1}{2},
   \]
   independent of `M` (matches to `1e-13` at `M=8,12`, `J_h=0.5,1,2,3`; `R` independent of `M=8,10,12` to `1e-6` also at `n'=4`). For general `n'`, leading large-`J_h` behaviour is `R ~ e^{4J_h}/n'`, hence `C_A^min ~ e^{4J_h}/M`. **Uniformity threshold along a tower** with growing `L_j` (`M_j=2L_j`) and fixed `n'=2`:
   - fixed `J_h`: `C_A^min → 0` like `1/L_j`;
   - `J_h=c\log L_j` (natural log): `C_A^min ≈ 0.5 L_j^{4c-1}` - bounded at `c=1/4`, diverges for `c>1/4`, vanishes for `c<1/4`.
   Thus Counterexample B survives all `L` only with `J_h ≳ (1/4)\log L`; it is **not** a counterexample to uniform pinning at fixed `J_h` as `L→∞`.

4. **Exact finite-volume `C_A^min` with path-line coupling (two-coupling family, `NUMERICAL`).** For the alternating `M=2L` row model with hidden coupling `J_h`, hidden-visible coupling `J_v` and visible-visible coupling `J_p` (`J_h=J_p=0` is the pinned toy; `J_v=J_p=0` is Counterexample B):
   - With `J_p=0`, any `J_v>0` suppresses the `J_h`-divergence in the computed range `M=8,10,12`, `J_h∈[2,4]`; but the constant blows up as `J_v→0`: for `J_h=4,n'=2,J_v≤0.02`, `R≈1/(2 M J_v^2)` (`R/(1/(2MJ_v^2)) = 1.001-1.009`), e.g. `M=12,J_v=0.01` gives `R=417.57`, `C_A=69.60`. Moderate/large `J_v` saturates to `O(1-8)` in the computed range.
   - Turning on coherent visible coupling `J_p` can destroy pinning when `J_v<J_h`: at `M=12,n'=2,J_h=4,J_v=0.1`, `R=4.94 (J_p=0) → 30.4 (J_p=1) → 1378 (J_p=2) → 5.67×10^4 (J_p=3) → 1.52×10^6 (J_p=4)`; at `J_p=4,J_h=4`, `R` drops from `1.52×10^6 (J_v=0.1)` to `2.06×10^4 (J_v=1)` and returns to `R≈1` once `J_v≳J_h` (crossover between `J_v=3.5` and `3.8` for `J_p=8`). **Sharp empirical sufficient condition in this toy: `J_v ≳ J_h` keeps `R=O(1)` even for arbitrarily strong visible coherence `J_p`; `J_v<J_h` with large `J_p` gives exponential growth in `J_p`.**

5. **Site-wise independence is sharp; block factorization is not enough (`NUMERICAL`, partial `COUNTEREXAMPLE` in toy class).** Hidden conditional blocks of size `q>1` break `R≤1`: at `M=12,n'=2,J=4`, periodic visible patterns with hidden block sizes `q=2,3,5` give `R=1.20,1.68,3.91`, and one visible spin (`q=11`) gives `R=7.42`. With a single visible spin, `C_A^min` grows with `M` (`0.844, 1.039, 1.237, 1.437` at `M=8,10,12,14`, `n'=2,J=4`), i.e. no uniform `C_A` over `L`. For `q=2`, increasing `n'` to `3,4,6` restores `R<1` (`0.95,0.91,0.91` at `J=4`). Thus a naive "independent hidden blocks" extension of Theorem 1 fails unless blocks are single-site/fully resolvable by the cube.

6. **Actual 4D SU(2) Wilson: `OPEN`.** In the report path geometry, every plaquette has one horizontal path link, one horizontal hidden link, one vertical path link and one vertical hidden link. Hence the hidden non-path links (horizontal odd-`y` lines and vertical odd-`x` lines crossing at vertices) are coupled and percolate; path links do **not** make hidden variables conditionally independent or split them into independent finite blocks. Theorem 1 therefore does **not** apply to actual Wilson. No actual-Wilson proof of `(NC1)/(NC3)` and no actual-Wilson full-support counterexample with curvature coupling is produced here; both remain `OPEN`. The thresholds below are explicit toy targets for what a Dobrushin/weak-dependence pinning proof must establish uniformly across tower levels.

---

## 1. Exact criterion and notation

For a fine measure `μ'`, coarse map `c`, fine cube side `n'=bn`, let `Q=E[·|c]`, `V=ker Q`, and `P_x=E[·|\text{outside cube }V_x]`. Recall from `H2_FLUX_KILL` §1 (quoting v7 Def. 99 / H2_REDTEAM):

- `C_A^min = sup_{0≠f∈V} ||f||² / E'_{n'}(f)` with `E'_{n'}(f)=n'^{-d}\sum_x ||f-P_x f||² = n'^{-d}\sum_x E\,\mathrm{Var}(f\mid\text{outside cube }x)`.
- In the **row toy** of report (`M=2L` fine row holonomies, visible rows `=c`, hidden rows `=fibre`):
  \[
  E'_{n'}(f)=\frac{M}{n'^2}\sum_{x=0}^{M-1} E\,\mathrm{Var}\big(f\mid \text{outside the }n'\text{ consecutive rows }x,\ldots,x+n'-1\big),
  \]
  matching report `checks.py` (`Eprime = (2L)*sum_x2/n'^2`). For any row-only function `f`, `||f||²=E Var(f|visible)` when `f∈V`.

---

## 2. Main theorem: exact conditional-independence pinning bound - `PROVED`

**Theorem 1.** Let `V` and `H=(H_1,\ldots,H_m)` be random variables with `H_1,\ldots,H_m` conditionally independent given `V`. Let `{I_x}` be any finite family of subsets of hidden coordinates (the hidden coordinates inside cube `x`) and let
\[
N_A:=\#\{x: I_x\cap A\ne\emptyset\},\qquad N_{\min}:=\min_{\emptyset\ne A\subseteq\{1,\ldots,m\}}N_A.
\]
Then for every `f` with `E[f|V]=0`,
\[
\sum_x E\,\mathrm{Var}\big(f\mid \sigma(V,H_{I_x^c})\big)\ \ge\ N_{\min}\,\|f\|^2.
\]
In particular, if every nonempty hidden subset meets at least `N_min` cubes, then `C_A^min ≤ (n'^d/N_min)` in the normalization `E'=n'^{-d}\sum_x E Var`; on a translation-invariant torus where each hidden coordinate is contained in `n'^d` cubes, `N_min≥n'^d` and **`C_A^min≤1`**. In the row toy where each hidden row is contained in `n'` row intervals and `E'=(M/n'^2)\sum_x E Var`, `N_min≥n'` gives **`C_A^min≤n'/M`, i.e. `R≤1`**.

**Proof.** Fix `V=v`. Under the conditional product law `μ_v` on `H_1,\ldots,H_m`, perform the orthogonal ANOVA decomposition
\[
f(v,H)=\sum_{A\subseteq[m]} g_A(v,H_A),\qquad E_{\mu_v}[g_A(v,H_A)\mid H_{A^c}]=0.
\]
Because `E[f|V=v]=0`, the empty component vanishes: `g_∅≡0`. Conditioning on `H_{I_x^c}` keeps precisely the components whose support lies in `I_x^c`, so
\[
\mathrm{Var}\big(f(v,H)\mid H_{I_x^c}\big)=\sum_{A:\,A\cap I_x\ne\emptyset}|g_A(v,H_A)|^2 .
\]
Summing over `x` and taking `E_v`:
\[
\sum_x E\,\mathrm{Var}(\cdots)=\sum_{A\ne\emptyset} N_A\,E_v\|g_A\|^2
\ge N_{\min}\sum_{A\ne\emptyset} E_v\|g_A\|^2=N_{\min}\,\|f\|^2 .
\]
(Using `‖f‖²=E_v Var(f|V=v)` because `E[f|V]=0`.) `∎`

The theorem is insensitive to the conditional marginal laws and to any coupling among the visible variables; the only hypothesis is conditional independence of the hidden coordinates given `V`. It is sharp at `J=0` in the toy: `f` a centred single hidden row has `N_A=n'` and gives equality.

**Corollary 2 (`PROVED`, pinned alternating Ising toy).** For the cyclic `M`-spin Ising model with visible even rows and hidden odd rows, arbitrary visible-visible couplings and arbitrary visible-hidden couplings (no hidden-hidden edge), `E[f|visible]=0` implies `C_A^min ≤ n'/M` and `R=(M/n')C_A^min ≤ 1` for all `M≥n'`, all `n'`, and all couplings (positive or negative). This includes report's pinned toy (`J_v=J` on every visible-hidden edge; `R≤1` for all `J,M,n'`).

---

## 3. Exact finite-volume `C_A^min` tables and checks

All computations use pure-stdlib matrix-free Lanczos with full reorthogonalization projected back to `V` (`exact_chain.py`, `pinned_family.py`). Convergence was checked at `k=15,25,35,50`: eigenvalues agree to `<1e-6` by `k=20-25` in the reported cases; larger `M` cases checked to `k=35`.

### 3.1 Pinned alternating toy: `C_A^min` vs `J`, `M`, `n'` (`pin_scan.log`, 142 points)

Selected exact values at `M=12` (`J_v=J`, `J_h=J_p=0`):

| `n'` | `J=0`: `C_A` | `J=1`: `C_A` | `R` | `J=4`: `C_A` | `R` |
|---:|---:|---:|---:|---:|---:|
| 2 | 0.166667 | 0.127943 | 0.767660 | 0.124997 | 0.749980 |
| 4 | 0.333333 | 0.283878 | 0.851635 | 0.277778 | 0.833333 |
| 6 | 0.500000 | 0.446283 | 0.892566 | 0.437500 | 0.875000 |
| 8 | 0.666667 | 0.610905 | 0.916357 | 0.600000 | 0.900000 |
| 10 | 0.833333 | 0.776431 | 0.931718 | 0.763889 | 0.916667 |

- `R=1` exactly at `J=0` for every `(M,n')` tested (`λ_min(B)=M/n'`); `R<1` for every `J≠0` tested; `max R=1.0` over all 142 rows.
- report pinned trial (`M=12,n'=4,J=3`): exact `C_A^min=0.277780053`; their trial function gives `0.277780053` (difference `3.8e-10`), i.e. their trial was the exact eigenvector.
- At `J=4` and even `n'`, `M=12` values follow `R=(n'+1)/(n'+2)` to displayed digits (`0.75, 0.8333, 0.875, 0.9, 0.9167`), `NUMERICAL`.

### 3.2 Hidden-only cyclic Ising (full-support Counterexample B class) (`hidden_only_scan.log`, `thresholds.log` §1)

`J_v=J_p=0`, energy `J_h\sum_j \sigma_j\sigma_{j+1}` on hidden rows:

| `M` | `n'` | `J_h` | `C_A^min` | `R=(M/n')C_A` |
|---:|---:|---:|---:|---:|
| 8 | 2 | 0.5 | 1.0486 | 4.195 |
| 8 | 2 | 1.0 | 6.9498 | 27.799 |
| 8 | 2 | 2.0 | 372.7447 | 1490.979 |
| 12 | 2 | 1.0 | 4.6328 | 27.797 |
| 12 | 4 | 1.0 | 4.7998 | 14.400 |
| 12 | 4 | 2.0 | 248.6632 | 745.989 |
| 12 | 4 | 3.0 | 13563.1493 | 40689.448 |

Exact `n'=2` formula and full-space check (`thresholds.log` §1):
`λ_min = M(1−tanh 2J_h)/2`, `R=1/(1−tanh 2J_h)=(e^{4J_h}+1)/2`; differences `≤2×10^{-13}` at `M=8,12`, `J_h=0.5,1,2,3`. For `n'=4`, `R` is the same at `M=8,10,12` to `<2×10^{-3}` (`verify.log`: `R=14.399538` for `J_h=1` at all three `M`), and leading `R~e^{4J_h}/n'`. Thus `C_A^min ≈ e^{4J_h}/M` for large `J_h` (independent of `n'` at leading order), giving the tower threshold `J_h > (1/4)\log M + O(1)` stated in §0.

### 3.3 Two-coupling family with path-line coupling (`family_scan.py/.log`, `thresholds.log`, `jp_threshold.log`)

Energy on `M=2L` alternating rows `(τ_j)` visible even, `(σ_j)` hidden odd:
\[
E=\sum_{j=0}^{L-1}\big[J_v\sigma_j(\tau_j+\tau_{j+1})+J_h\sigma_j\sigma_{j+1}+J_p\tau_j\tau_{j+1}\big].
\]
`J_h=J_p=0,J_v=J` equals the pinned alternating toy; `J_v=J_p=0` equals the hidden-only family. Exact finite-volume `C_A^min` values include:

- **`J_p=0`, `J_h=4`, `n'=2`, `M=12`:** `J_v=0.01: R=417.57`, `0.02: 105.10`, `0.05: 17.55`, `0.1: 4.935`, `0.2: 3.813`, `0.5: 4.174`, `1.0: 4.690`. Across `M=8,10,12` at `J_v=0.01`, `R·J_v²·M/(1/2) = 1.001,1.002,1.002`; i.e. small-`J_v` pinning law `R≈1/(2 M J_v^2)` (threshold `M J_v^2 ≳ 1/(2R_max)` for a target constant `R_max`). `J_h=2` gives the same pattern (`thresholds.log` §2 / `family_scan_1.log`).
- **`J_h=2,4`, `M=8,10,12`, `J_v=0.1,0.5,1`, `J_p=0`:** no `J_h`-divergence at fixed `J_v>0` in the computed range; e.g. `M=12,n'=2,J_v=0.1`: `R=4.936 (J_h=2), 4.935 (J_h=4)`; `J_v=0.5`: `3.763, 4.174`; `J_v=1`: `1.487, 4.690` (`family_scan_1.log`).
- **Visible coherence `J_p` (`M=12,n'=2,J_h=4`, `jp_threshold.log`):**

| `J_v \ J_p` | 0 | 1 | 2 | 3 | 4 |
|---:|---:|---:|---:|---:|---:|
| 0.1 | 4.935 | 30.41 | 1378.0 | 56712.6 | 1.521×10^6 |
| 0.5 | 4.174 | 2.539 | 111.26 | 5950.7 | 1.657×10^5 |
| 1.0 | 4.690 | 3.796 | 14.077 | 741.16 | 2.060×10^4 |

At `J_p=4` or `8`, increasing `J_v` restores `R≈1` near `J_v≈J_h=4`: at `J_p=8`, `J_v=3.0,3.5,3.8,4.0` give `R=13.91, 2.046, 1.000, 1.000`; at `J_p=4`, `J_v=3.5,3.8,4.0,4.2` give `R=1.000, 1.000, 1.000, 1.000`. **Threshold (NUMERICAL): `J_v≳J_h` pins the relative visible/hidden sector even under arbitrary visible coherence `J_p`; `J_v<J_h` with large `J_p` is an exponential hidden relative-order mode.**

### 3.4 Block-size / visible-density tests (`thresholds.log` §4)

Arbitrary visible masks on a nearest-neighbour cyclic Ising chain, `M=12,n'=2,J=4`:

| visible pattern | hidden block size `q` | `R` (`J=4`) | `C_A` |
|---|---:|---:|---:|
| alternating (even rows) | 1 | 0.75 | 0.125 |
| period 3 (`0,3,6,9`) | 2 | 1.200 | 0.200 |
| period 4 (`0,4,8`) | 3 | 1.680 | 0.280 |
| period 6 (`0,6`) | 5 | 3.907 | 0.651 |
| single visible (`0`) | 11 | 7.423 | 1.237 |

For period-3 (`q=2`), `n'=3,4,6` gives `R=0.923, 0.909, 0.913` at `J=4` (cube resolves the block, restoring `R<1`). For a single visible spin, `M`-scaling at `n'=2,J=4`:

| `M` | 8 | 10 | 12 | 14 |
|---|---:|---:|---:|---:|
| `C_A^min` | 0.8437 | 1.0390 | 1.2371 | 1.4366 |
| `R` | 3.375 | 5.195 | 7.423 | 10.056 |

`C_A^min` grows approximately linearly (`+0.10M`), so even though conditional hidden blocks are independent given the visible spin, the pinning constant is **not uniform in `M`** when the visible density vanishes. `NUMERICAL`.

---

## 4. Uniformity thresholds summary (toy → actual-Wilson requirements)

| Model/regime | Observed/proved behaviour | Uniformity threshold | Status |
|---|---|---|---|
| Hidden site-wise independent given visible (`J_h=0` toy) | `C_A^min≤n'/M`, `R≤1` all `M,n',J` | unconditional uniform constant (`≤1`) | `PROVED` Thm 1 / Cor 2 |
| Hidden-only full-support family (`J_v=0`) | `C_A≈e^{4J_h}/M` (`n'=2` exact formula; leading all `n'`) | `J_h ≤ (1/4)\log M + O(1)`; grows if `J_h=c\log M`, `c>1/4` | `PROVED` formula hidden sector + `NUMERICAL` full-space |
| Path coupling `J_v>0`, `J_p=0` | saturates in `J_h`; `R≈1/(2MJ_v^2)` small `J_v` | `M J_v^2 ≳ 1/R_max` for uniform target `R_max` | `NUMERICAL` (`M≤12/14`) |
| Coherent visible `J_p` large, `J_v<J_h` | `R` exponential in `J_p` (`1.5×10^6` at `J_p=4`) | `J_v ≳ J_h` restores `R≈1` in scanned range | `NUMERICAL` (`M=12,n'=2`) |
| Hidden blocks `q>1` at `n'=2` | `R>1` (`1.20,1.68,3.91` for `q=2,3,5`) | cube must resolve block (`q=2,n'≥3` restores `R<1`) | `NUMERICAL` |
| One visible spin (vanishing visible density) | `C_A≈0.10M` grows linearly `M=8..14` | positive visible density / bounded block length needed | `NUMERICAL` |
| Actual 4D SU(2) Wilson | hidden link network percolates, path links do not separate it | needs a genuine `β,L,n',j`-uniform pinning/Dobrushin bound at every intermediate law | `OPEN` (NC1/NC3/NC6) |

**Structural reason actual Wilson is not covered.** On the fine torus with report path lines (horizontal even `y`, vertical even `x`), every plaquette contains one horizontal path link, one horizontal hidden (odd `y`) link, one vertical path link and one vertical hidden (odd `x`) link. The hidden horizontal winding lines and hidden vertical winding lines intersect at `(odd x, odd y)` vertices and are coupled through the same plaquette action; thus the hidden network is connected/percolating and `μ'(H|path links)` is not a product over site-wise independent hidden variables or finite blocks. A proof for actual Wilson therefore needs a quantitative weak-dependence replacement for Theorem 1 (a Dobrushin/decay estimate on the conditional hidden law uniform at all intermediate non-Wilson laws), or an explicit full-support curvature-coupled construction exhibiting a slow relative visible/hidden mode as in the `J_p`-large/`J_v<J_h` toy regime. The toy thresholds here show exactly which non-uniformities a purported proof must exclude: hidden correlation/block length larger than the cube, visible coherence outrunning the hidden-visible coupling, and coupling strengths scaling with system size or tower level.

---

## 5. Files and reproducibility

All in the working archive; pure Python 3 stdlib (Python 3.9), deterministic.

- `REPORT.md` - this report.
- `exact_chain.py` - exact finite-volume Lanczos `C_A^min` for cyclic nearest-neighbour Ising with arbitrary couplings and arbitrary visible mask (`Chain`), including block/visible-density checks.
- `pinned_family.py` - exact `C_A^min` for the two-layer alternating family `(J_v,J_h,J_p)` (`Model`).
- `pin_scan.py` / `pin_scan.log` - pinned alternating toy scans (`M=6,8,10,12`, `n'`, `J∈[-1,4]`, asymmetric edges); 142 rows, `max R=1`.
- `hidden_only_scan.py` / `hidden_only_scan.log` - hidden-only full-support family table.
- `family_scan.py` / `family_scan_1.log` - two-coupling family table (`Jh=2,4`, `Jv=0.1,0.5,1`, `Jp=0`).
- `thresholds.py` / `thresholds.log` - exact `n'=2` hidden-only formula check, small-`Jv` scaling, `Jp` effect, visible-block/visible-density scans.
- `jp_threshold.py` / `jp_threshold.log` - detailed `J_p` and `J_v≈J_h` threshold scan at `M=12,n'=2,J_h=4`.
- `verify.py` / `verify.log` - quick deterministic assertions (trial-vs-exact, formula, M-independence, theorem max `R`); outputs `ALL CHECKS PASS`.

Reproduce (each command from the work directory; times approximate):
```sh
python3 verify.py > verify.log                 # ~25 s
python3 pin_scan.py > pin_scan.log             # ~3 min
python3 thresholds.py > thresholds.log         # ~3 min
python3 jp_threshold.py > jp_threshold.log     # ~1.3 min
python3 hidden_only_scan.py > hidden_only_scan.log   # ~1.5 min
python3 family_scan.py > family_scan_1.log     # ~1.3 min
```

**Honesty note.** `NUMERICAL` tables are exact floating-point finite-dimensional Lanczos solves (not interval-certified) on tori up to `M=14` (`2^{14}` states) and are not statements about the actual 4D SU(2) Wilson measure. Theorem 1 is a rigorous finite-dimensional Hilbert-space proof for site-wise conditionally independent hidden variables; it is not a proof of `(H2)` for Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
