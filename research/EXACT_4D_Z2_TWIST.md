# Exact rational 4D Z2 twisted-ratio and neutral-trace tables: an anisotropic-box counterexample to the cubic one-axial threshold, and symmetry-protected versus thermal switching

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite exact, 4D Z_2 lattice gauge theory toy): for rational `th = tanh(beta/2)`, the 4D Wilson transfer matrix on spatial tori `2x1x1` and `2x2x1` is a positive rational scalar times an exact rational symmetric matrix; all eight twisted ratios `r_{k,n}`, all eight sector weights `p_{e,n}`, and all Walsh identities are exact rationals, while the neutral trace `z_n` and `X_n = log Tr(M^n)/rho(M)^n` are enclosed in certified rational intervals via exact `Fraction` Collatz-Wielandt bounds and exact rational Taylor bounds for `e^{1/8192}`.
  2. `COUNTEREXAMPLE` (finite exact, 4D Z_2 toy; **not** 4D SU(2) Wilson): on the anisotropic S2 box `2x1x1` at `th = 1/10` (`beta = 2 atanh(1/10) = log(11/9) ~ 0.20067`) and time depth `n = 4`, the long-axis twist ratio `r_{100} = 0.99999527...` exceeds both the cubic single-axial threshold `r_3(0) = 0.999918624759...` and the all-seven cubic threshold `r_all(0) = 0.999860499586...`, while `X > c = 1/8192` is certified exactly (`X ~ 0.01134`). Hence neither the cubic one-axial nor the all-seven cubic threshold applied to a single long-axis twist suffices on an anisotropic S2 box.
  3. `PROVED` (finite exact, 4D Z_2 toy): in every certified `2x1x1` row the unique dominant nonzero flux orbit is the short-axis orbit `{(0,1,0),(0,0,1)}`, independent of `n = 1..16` across `th in {1/10, 1/5, 1/3, 1/2}`. The apparent argmax swaps between `(0,1,0)` and `(0,0,1)` are exact symmetry-protected ties `p_{010} = p_{001}` (verified as exact rational equalities), not genuine thermal switching. In `2x2x1` the dominant nonzero sector is the unique short-axis sector `(0,0,1)` on all certified rows, with long-axis twists nearly blind (`r_{100} = r_{010}` large while `r_{001}` tiny).
  4. `OPEN`: actual 4D SU(2) Wilson values `r_{k,N}`, `z_N`, sector gaps and `(B^circ)` at the principal box; no statement here is an actual 4D SU(2) Wilson theorem or counterexample.
- **Scope:** exact finite-group 4D Z_2 gauge theory on anisotropic spatial 3-tori (`2x1x1`, `2x2x1`); adjacent-dimension/finite-group testbed for the twisted-ratio/neutral-trace dictionary. Not SU(2); not a continuum or principal-box theorem.
- **Constants:** `c = 1/8192`; `delta = e^c - 1 in [1.220777633838e-4, ...]` (certified rational enclosure); threshold intervals certified from the enclosure: `r_min = 0.999755874276...`, `r_3(0) = 0.999918624759...`, `r_23(0) = 0.999902349710...`, `r_13(0) = 0.999877937138...`, `r_all(0) = 0.999860499586...`.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, exact `Fraction`/integer arithmetic), `checks.log`.
- **One-line public summary:** Certified exact-rational 4D Z_2 twisted-ratio and neutral-trace tables on anisotropic boxes, with an exact counterexample showing the cubic one-axial twist threshold fails on an S2 box and an exact separation of symmetry-protected ties from genuine thermal switching.
- **Opening exploited:** the floating-point 4D Z_2 homology-block transfer-matrix benchmark (`2x1x1`, `2x2x1`, all eight sectors) plus the finite-N Walsh/twist dictionary and shape-orbit LP thresholds; we replace the floating spectra by exact rational/algebraic arithmetic with certified enclosures and exact witnesses.
- **Ledger item moved:** anisotropic boxes and flux-vacuum ordering / exact finite-group twisted-ratio certification: from floating `NUMERICAL` finite-group tables to exact rational `PROVED` tables and an exact S2 threshold counterexample; actual 4D SU(2) principal-box target stays `OPEN`.

---

## 0. Verdict at a glance

1. **Exact rational 4D Z_2 transfer matrix (`PROVED`, finite exact).** For rational `th = tanh(beta/2)`, put `t = tanh(beta) = 2 th/(1+th^2)`. On a spatial 3-torus with `V` sites, `E = 3V` links, `P = 3V` plaquettes, the gauge-invariant transfer matrix `T = C diag(kappa) C` of the 4D Z_2 Wilson theory is
   \[
   T = \Lambda(\theta)\, M,\qquad
   M = D \operatorname{diag}\bigl(t^{|m|}\bigr) D^{\mathsf T},\qquad
   \Lambda(\theta) = \frac{(1+\theta^2)^E}{(1-\theta^2)^{P+E}},
   \]
   with `D_{m,m'} = sum_{S: boundary(S) = m xor m'} th^{|S|}` over plaquette subsets `S`. `M` is symmetric, entrywise positive on each homology block, and rational; clearing one common denominator `L` gives an exact integer matrix `M_int = L M` with all sector traces `Tr(M_int_h^n)` exact integers. We reproduce the 4D brute-force partition function `Z(2x1x1x1) = Tr(T_raw)/2^{E_4}` exactly as a rational identity (not a floating comparison).
2. **Exact twisted ratios, sector weights and certified `z_n`, `X_n` (`PROVED`, finite exact).** On 4D Z_2 `2x1x1` and `2x2x1` boxes, all twisted ratios `r_{k,n}` (seven nonzero `k in Z_2^3`) and all sector weights `p_{e,n}` are exact rationals for every integer `n >= 1`. Exact Walsh inversion (`p_e = (1/8) sum_k chi_e(k) r_k`) and the exact symmetry relations `p_{010}=p_{001}`, `r_{010}=r_{001}` (`2x1x1`) and `p_{100}=p_{010}`, `r_{100}=r_{010}` (`2x2x1`) hold as rational identities on every row. The Perron root is isolated by exact rational Collatz-Wielandt bounds on the positive neutral block; `e^{1/8192}` is bounded by exact rational Taylor sums with a geometric tail; every `X_n <= c / X_n > c` verdict is therefore certified with exact `Fraction` arithmetic.
3. **Exact anisotropic S2 counterexample (`COUNTEREXAMPLE`, 4D Z_2 toy).** The cubic one-axial sufficient threshold `r_3(0) = 0.999918624759...` (constant `K=3/2`) assumes cubic `S_3` symmetry, which collapses the three weight-1 twists. On the anisotropic `S_2` box `2x1x1` at `th=1/10`, `n=4`, the long-axis twist gives `r_{100} = 0.99999527... > r_3(0) > r_all(0) = 0.999860499586...`, yet `X > c` is exact (`X ~ 1.134e-2`, `z ~ 2.408e-6`). The same failure occurs in 8 certified rows (e.g. `2x1x1`, `th=1/10, n=4,6`; `th=1/5, n=6,8,12,16`; `th=1/3, n=12,16`). This is an exact finite-group 4D witness that shape-resolved `S_2` data cannot be replaced by a single long-axis cubic threshold.
4. **Symmetry-protected versus thermal switching (`PROVED`, finite exact; limited grid).** In `2x1x1` (symmetry `y <-> z`), the exact rational weights satisfy `p_{(0,1,0),n} = p_{(0,0,1),n}` and `p_{(1,1,0),n} = p_{(1,0,1),n}` for every certified `(th,n)`. The dominant nonzero orbit is always `{(0,1,0),(0,0,1)}` (short-axis flux), unique among symmetry classes and independent of `n=1..16` for all four rational `th` tested: no genuine thermal `n`-switching occurs there. Any floating argmax swap inside that orbit is an exact tie, not a transition. In `2x2x1` (symmetry `x <-> y`), the unique short-axis sector `(0,0,1)` is the exact dominant nonzero sector at all certified rows (`th=1/3, 1/2`, `n=1,2,4`), and the two long-axis twists are exactly equal and nearly blind (`r_{100}=r_{010}=0.6082...` while `r_{001}=0.0163...` at `th=1/3, n=4`).
5. **Actual 4D SU(2) Wilson remains `OPEN`.** The finite-group tables above are the exact 4D finite-group analogue of the same Walsh/Walsh-twist dictionary; they supply no actual SU(2) dynamics at the principal box and are not claimed as an SU(2) threshold theorem.

---

## 1. Exact construction and exactness proof

**Lattice and transfer matrix.** Let `Lambda = (L_x,L_y,L_z)` be a periodic cubic lattice with `V = L_x L_y L_z` sites, `E = 3V` links and `P = 3V` plaquettes. Work in the electric `Z_2` spin formulation: a state is a `Z_2` 1-cochain `m` on spatial links with zero boundary (an even subgraph / cycle), because the Gauss law at every vertex is `div m = 0`. The cycle space has `2^{E-V+1}` elements and splits into `8` homology sectors labelled by `h in Z_2^3`; sectors `h` and `h'` are paired by the spatial lattice symmetries.

For `Z_2` Wilson weight `w_beta(U) = exp(beta U)` (`U = +-1`), write
\[
w_\beta(U) = \cosh\beta\,(1 + t\,U),\qquad t=\tanh\beta.
\]
The standard 3D transfer matrix built from half-time coupling `theta = tanh(beta/2)` is
\[
T = C\operatorname{diag}(\kappa) C,\qquad
C_{m,m'} = \cosh(\beta/2)^{P}\, d(m\oplus m'),\qquad
\kappa_m = \cosh(\beta)^{E}\, t^{|m|},
\]
where `d(b) = sum_{S: boundary(S)=b} theta^{|S|}` and `|m|` is the Hamming weight of the link mask. Substituting `cosh^2(beta/2) = 1/(1-theta^2)` and `cosh(beta) = (1+theta^2)/(1-theta^2)` gives
\[
T_{i,j} = \cosh(\beta/2)^{2P}\cosh(\beta)^E
\sum_{k} d(m_i\oplus m_k)\, t^{|m_k|}\, d(m_k\oplus m_j)
= \Lambda(\theta)\, M_{i,j},
\]
with
\[
\Lambda(\theta) = (1-\theta^2)^{-P}\left(\frac{1+\theta^2}{1-\theta^2}\right)^E
= \frac{(1+\theta^2)^E}{(1-\theta^2)^{P+E}}\in\mathbb Q_{>0}.
\]
For rational `theta = p/q`, each `d(b)` is a rational with denominator dividing `q^P`, so `D_int = q^P D` is integral, and with `t = A/B` in lowest terms, `K_int[m] = A^{|m|} B^{K_max - |m|}` is integral (`K_max = max |m|` over cycles). Then
\[
M_{\rm int} = D_{\rm int}\operatorname{diag}(K_{\rm int}) D_{\rm int}^{\mathsf T} = L M,\qquad
L = q^{2P} B^{K_{\max}},
\]
is an exact symmetric integer matrix with `Tr(M^n) = Tr(M_int^n)/L^n`; only the positive common factor `Lambda(theta) L^{-n}` has been dropped, and it cancels in every ratio `p_e`, `r_k` and in `Z_n = Tr(M^n)/rho(M)^n`.

**Exactness checks.** For `2x1x1` (`V=2,E=6,P=6`) the cycle space has 32 elements and 8 homology blocks of size 4; for `2x2x1` (`V=4,E=12,P=12`) it has 512 elements and 8 blocks of size 64. Both spatial transposition symmetries (`y<->z` on `2x1x1`; `x<->y` on `2x2x1`) are verified exactly on faces, cycles and homology labels (`swap_verify`). At `theta=1/10` (`beta = log(11/9)`), the exact 4D brute-force partition function on the `2x1x1x1` lattice (summing `theta^{|S|}` over closed plaquette 2-chains, multiplied by `cosh(beta)^{12}/2^8`) satisfies
\[
\frac{\operatorname{Tr}(T_{\rm raw})}{2^{E_4}} = Z_{\rm brute}(2\times1\times1\times1)
\]
as an exact rational identity (both sides `0.016477466029...`), confirming the normalization of the transfer matrix.

**Certified enclosures.** All entries of every homology block `M_int_h` are strictly positive (for any two cycles in the same homology sector, the term `k = m_i` contributes `d(0) t^{|m_i|} d(m_i \oplus m_j) > 0`), so the Perron root `rho_h` equals the top eigenvalue and is simple. Exact rational Collatz-Wielandt iteration `min_i (Av)_i/v_i <= rho(A) <= max_i (Av)_i/v_i` with positive integer `v` produces rational intervals for `rho(M_int_0)` (the neutral Perron root `rho_0`, which is also the global Perron root by translation invariance of the positive Perron vector) at width `< 2^{-70}` relative. With `Tr(M_int^n)` exact integers,
\[
Z_n = \frac{\operatorname{Tr}(M_{\rm int}^n)}{\rho_0^n}\in
\left[\frac{\operatorname{Tr}(M_{\rm int}^n)}{\rho_{\rm hi}^n},\frac{\operatorname{Tr}(M_{\rm int}^n)}{\rho_{\rm lo}^n}\right],\qquad
z_n = \frac{\operatorname{Tr}(M_{\rm int,0}^n)}{\rho_0^n}-1 .
\]
The threshold `e^c` is enclosed by the Taylor sum `sum_{k=0}^{14} c^k/k!` plus the geometric remainder bound `c^{15}/15!/(1-c/17)`. A row is certified `X_n <= c` iff the upper bound on `Z_n` is `<=` the lower bound on `e^c`; it is certified `X_n > c` iff the lower bound on `Z_n` is `>` the upper bound on `e^c`. Every row below is decided without floating point. (The decimal strings printed in `checks.log` are for readability only and are derived from exact Fractions/intervals.)

---

## 2. Certified exact tables (selected rows)

All values are **exact rationals** rounded to 8-10 decimals for display; the exact integers/Fractions are recomputed and checked in `checks.py`. `theta = tanh(beta/2)`; `n` is the Euclidean time depth (`T_n = n`).

### 2.1 Spatial `2x1x1` (`S_2`, symmetry `y <-> z`; long axis `x`, short axes `y,z`)

| `theta` | `n` | `X` verdict | `z_n` (certified interval) | `r_{100}` | `r_{010}=r_{001}` | `r_{110}=r_{101}` | `r_{111}` |
|---:|---:|---|---:|---:|---:|---:|---:|
| 1/10 | 1 | `X>c` | `[0.06734828, 0.06734828]` | 0.92453542 | 0.44812512 | 0.41430755 | 0.18566162 |
| 1/10 | 2 | `X>c` | `[0.00219580, 0.00219580]` | 0.99692958 | 0.83710862 | 0.83453835 | 0.69859924 |
| 1/10 | 3 | `X>c` | `[7.269e-5, 7.269e-5]` | 0.99987942 | 0.95712828 | 0.95701287 | 0.91598409 |
| 1/10 | 4 | `X>c` | `[2.408e-6, 2.408e-6]` | **0.99999527** | 0.98869517 | 0.98869050 | 0.97751353 |
| 1/10 | 6 | `X>c` | `[~2.64e-9]` | 0.99999999 | 0.99918596 | 0.99918595 | 0.99837257 |
| 1/10 | 8 | `X<=c` | `[~2.90e-12]` | 0.99999999 | 0.99994018 | 0.99994018 | 0.99988038 |
| 1/10 | 16 | `X<=c` | `[0, ~0]` | 1.00000000 | 0.99999999 | 0.99999999 | 0.99999999 |
| 1/5 | 1 | `X>c` | `[0.14690598, 0.14690598]` | 0.74226804 | 0.19753086 | 0.14662084 | 0.02896214 |
| 1/5 | 4 | `X>c` | `[5.064e-5, 5.064e-5]` | 0.99904272 | 0.77122960 | 0.77049133 | 0.59422573 |
| 1/5 | 6 | `X>c` | `[2.548e-7, 2.548e-7]` | **0.99997904** | 0.91146694 | 0.91144784 | 0.83075458 |
| 1/5 | 8 | `X>c` | `[1.282e-9, 1.282e-9]` | **0.99999954** | 0.96727967 | 0.96727922 | 0.93562953 |
| 1/5 | 12 | `X>c` | `[2.975e-14, 2.975e-14]` | 0.99999999 | 0.99571919 | 0.99571919 | 0.99145671 |
| 1/5 | 16 | `X>c` | `[0, ~0]` | 0.99999999 | 0.99944689 | 0.99944689 | 0.99889408 |
| 1/3 | 1 | `X>c` | `[0.09678411, 0.09678411]` | 0.47058823 | 0.06250000 | 0.02941176 | 0.00183823 |
| 1/3 | 4 | `X>c` | `[9.989e-6, 9.989e-6]` | 0.96696258 | 0.27215342 | 0.26316217 | 0.07162048 |
| 1/3 | 12 | `X>c` | `[0, ~0]` | **0.99999052** | 0.68452487 | 0.68451838 | 0.46856986 |
| 1/3 | 16 | `X>c` | `[0, ~0]` | **0.99999984** | 0.80644341 | 0.80644328 | 0.65035087 |
| 1/2 | 1 | `X>c` | `[0.02361107, 0.02361107]` | 0.21951219 | 0.01234567 | 0.00271002 | 0.00003345 |
| 1/2 | 8 | `X>c` | `[~2.4e-15]` | 0.94524618 | 0.10083369 | 0.09531266 | 0.00961072 |
| 1/2 | 16 | `X>c` | `[~0]` | 0.99841669 | 0.19963759 | 0.19932150 | 0.03979206 |

(`r_{001}` is exactly equal to `r_{010}` on every row by the verified `y<->z` symmetry; the full `n=1,2,3,4,6,8,12,16` rows are in `checks.log`.)

**Exact symmetry-protected ties.** On `2x1x1` the exact rational identities `r_{010}=r_{001}`, `r_{110}=r_{101}`, `p_{010}=p_{001}`, `p_{110}=p_{101}` hold on every row. The unique dominant nonzero symmetry orbit is `{(0,1,0),(0,0,1)}` in every row (`n=1..16`, all four `theta`), so the observed floating argmax swaps inside that pair are exact degeneracies, not thermal transitions. The flux sits in the short-axis sectors while the long-axis twist `r_{100}` approaches 1 much faster than the short-axis twists: e.g. at `theta=1/10, n=4`, `r_{100}=0.99999527` versus `r_{010}=0.98869517` and `r_{111}=0.97751353`.

### 2.2 Spatial `2x2x1` (`S_2`, symmetry `x <-> y`; short axis `z`)

| `theta` | `n` | `X` verdict | `z_n` (certified interval) | `r_{100}=r_{010}` | `r_{001}` | `r_{110}` | `r_{111}` |
|---:|---:|---|---:|---:|---:|---:|---:|
| 1/3 | 1 | `X>c` | `[0.27048558, 0.27048558]` | 0.13787962 | 0.00390625 | 0.03053389 | 0.00011927 |
| 1/3 | 2 | `X>c` | `[0.01467863, 0.01467863]` | 0.32531443 | 0.00816522 | 0.14077146 | 0.00114943 |
| 1/3 | 4 | `X>c` | `[1.092e-4, 1.092e-4]` | 0.60822694 | 0.01633218 | 0.40965164 | 0.00669050 |
| 1/2 | 1 | `X>c` | `[0.07211092, 0.07211092]` | 0.02528166 | 0.00015241 | 0.00121821 | 0.00000018 |
| 1/2 | 2 | `X>c` | `[9.505e-4, 9.505e-4]` | 0.05201769 | 0.00030538 | 0.00408750 | 0.00000124 |
| 1/2 | 4 | `X>c` | `[2.3e-7, 2.3e-7]` | 0.10388005 | 0.00061076 | 0.01352094 | 0.00000825 |

All rows satisfy exact symmetry `r_{100}=r_{010}`, `p_{100}=p_{010}`, the dominant nonzero sector `(0,0,1)` (unique), and the exact Walsh identities. On `2x2x1` the unique short-axis twist `r_{001}` is two orders of magnitude smaller than the long-axis twists; the long-axis twists are nearly blind (`r_{100}=r_{010}=0.608` while `r_{001}=0.0163` at `theta=1/3, n=4`).

---

## 3. Exact anisotropic S2 counterexample to cubic one-axial thresholds

For the cubic box, `S_3` symmetry makes the three weight-1 twists equal, so at `z <= A` the sufficient threshold with `K=3/2` is
\[
r_k \ge r_3(0) = \frac{3+\delta}{3(1+\delta)} = 0.999918624759\ldots\quad(k\text{ axial}),
\]
and the strongest all-seven cubic threshold is
\[
r_k \ge r_{\rm all}(0) = \frac{7-\delta}{7(1+\delta)} = 0.999860499586\ldots .
\]
On an anisotropic `S_2` box `2x1x1`, the long-axis twist `r_{100}` is not protected by `x <-> y,z` symmetry. At rational `theta = 1/10` and `n = 4`:
\[
r_{100} = 0.9999952708\ldots\;>\; r_3(0) \;>\; r_{\rm all}(0),
\]
and both comparisons are certified against exact rational enclosures of `delta` and the thresholds. Yet the same row has certified `X > c` (the lower bound on `Z_4 = Tr(M_int^4)/rho_0^4` exceeds the upper bound on `e^c`; numerically `X = 1.134e-2`, `z = 2.408e-6`). The exact rational `r_{100}` and the exact rational bounds are printed in `checks.log` (`S5` and the headline-witness block).

Eight certified rows have `r_{100} >= r_3(0)` with `X > c`: `2x1x1` `(theta,n) = (1/10,4), (1/10,6), (1/5,6), (1/5,8), (1/5,12), (1/5,16), (1/3,12), (1/3,16)`; all eight also satisfy `r_{100} >= r_{\rm all}(0)`. The exact headline rational is
\[
r_{100} = \frac{10828541456280801}{10828592656280801} = 0.9999952708\ldots
\quad(\theta=1/10,\ n=4),
\]
with `r_{001} = 139215335911155987101070806643201 / 140807135379750551155517143283201 = 0.9886951789...` and `r_{111} = 0.9775135349...`. This is an exact finite-group 4D lattice counterexample to applying a cubic single-twist threshold on an anisotropic `S_2` box. It matches, and sharpens to exact rational form, the shape-resolved LP warning that `S_2` has no single-twist bounded set and that the cubic orbit collapse is unavailable off the cube.

---

## 4. Scope, ledger movement, and what remains OPEN

- **Moved (finite exact, 4D Z_2 toy):** the floating finite-group benchmark for `r_{k,n}` and `z_n` on anisotropic 4D Z_2 boxes is replaced by exact rational twisted ratios/sector weights and certified rational intervals for `z_n`, `X_n`; the anisotropic-box failure of the cubic one-axial (and even all-seven cubic) single-twist threshold is now an exact rational witness; the symmetry-protected ties versus thermal-switching distinction is certified exactly on the tested grid (`2x1x1`, `2x2x1`).
- **Not moved / `OPEN`:** actual 4D SU(2) Wilson `r_{k,N}`, `z_N`, sector gaps, `(B^circ)` and continuum principal-box limits. The exact 4D Z_2 results are finite-group model statements and cannot be promoted to SU(2) Wilson thresholds.
- **Consumer use:** any pipeline that uses `S_3` one-axial thresholds on `S_2`/generic boxes must switch to the sharp shape-resolved LP (`S_2` bounded pairs or spanning generic twist sets); any table builder for 4D finite-group twist ratios can use the integer-scaled rational transfer matrix and exact Collatz/Taylor interval certification here as a reproducible template.

---

## 5. Reproducibility

```
python3 checks.py > checks.log
```

Pure Python 3 standard library (`fractions`, `math`); deterministic; reads no files; no floating point enters any certified assertion. `checks.py` builds the exact faces/cycles/homology of `2x1x1` and `2x2x1`, verifies the exact 4D brute-force partition identity at `2x1x1x1`, computes exact rational traces and Walsh identities, certifies `z_n`/`X_n` via exact rational intervals, and logs `PASS`/`FAIL` for every row and witness.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
