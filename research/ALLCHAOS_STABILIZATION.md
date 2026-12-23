# Campaign C14 P3: All-chaos product-Gaussian stabilization proved via Bernstein certificate

**Role:** C14 Proof/Breach 3 · **Date:** 2026-12-23
pure Python 3 stdlib (`Fraction`), no external code copied.
**Labels:** `PROVED` (exact theorem + exact rational certificate), `NUMERICAL` (random legal-torus search and addendum table), `OPEN` (actual 4D SU(2) Wilson target and unrestricted-L all-chaos stabilization).

---

## 0. Result at a glance

1. **All-m stabilization theorem on the prior report product-Gaussian torus (`PROVED`).**
   For the 1D product Gaussian on `M=8` fine sites (`L=4` blocks of 2 sites, coarse cube `n=2`, fine cube `n'=4`, wrap-periodic cubes), for **every** chaos order `m≥1` and every block-degree sector `β=(β_0,…,β_3)` (`Σβ_y=m`), the exact block constants of the product-Hermite rank-one reduction satisfy
   \[
   \beta_{\rm SDPI}\le \frac{15}{14},\qquad
   \delta^2\le \frac{1}{100},\qquad
   \epsilon_D\le \frac{1}{16},\qquad
   \ell\le \frac{1}{48},\qquad
   \kappa\le \frac{1}{71},
   \]
   and `α=1` for every sector/chaos order (a prior report all-chaos theorem).
   All bounds are attained at `m=2` (exact rational corners listed below), so the **cumulative maxima over all chaos orders m stabilise exactly at the D=2 values `(15/14, 1/100, 1/16, 1/48)`**. This proves the all-m assertion left `OPEN` after a prior report's exact enumeration through `m=12`. First-chaos truncation fails for every SDPI channel (`β,δ²,ε_D,ℓ,κ` all zero at `m=1` in product Gaussian).
2. **Exact rational certificate (`PROVED`).**
   The proof relaxes each block degree `b≥2` to a scalar parameter `ε_y=2^{1-b}∈(0,1/2]` and closes to `[0,1/2]`. Every relevant expectation is a polynomial of degree ≤2 in each `ε_y`; on each of the `3^4−1=80` occupied-block/degree-type boxes, tensor-product Bernstein coefficients of the five nonnegative polynomials `(threshold − expression)` on `[0,1]^k` are computed **exactly in `Fraction` arithmetic** and are all `≥0` (minimum exactly `0`, 0 failures; see §2-§3). No floating eigenvalues or numerical tolerances are used.
3. **Exact corner table (m=2 equality sectors; `L=4,n=2`).**

   | constant | all-m upper bound | equality sector (block states) | exact value |
   |---|---:|---|---:|
   | `β_SDPI` | `15/14` | opposite blocks, each degree 1: `(0,1,0,1)` | `15/14` |
   | `δ²` | `1/100` | single block degree 2: `(0,0,0,2)` (or any translate) | `1/100` |
   | `ε_D` | `1/16` | opposite blocks, each degree 1: `(0,1,0,1)` | `1/16` |
   | `ℓ` | `1/48` | adjacent blocks, each degree 1: `(0,0,1,1)` | `1/48` |
   | `κ` | `1/71` | adjacent blocks, each degree 1: `(0,0,1,1)` | `1/71` |

4. **Exact addendum beyond the prior report `L=16,n=6` table (`PROVED`/`NUMERICAL`).** The `m=4` sector `((0,6,10),(1,2,1))` on the legal torus `L=16,n=6` has exact
   `β=251/248`, `δ²=45/492032`, `ε_D=3/256`, `ℓ=5/8192`, `κ=15/63503`,
   exceeding the previously tabulated `m≤3` maxima at `L=16,n=6` (`β=93/92`, `ε_D=1/96`); this shows per-torus cumulative maxima can still rise at `m=4` even though universal D=2 constants are not beaten.
5. **Legal-torus exploratory search (`NUMERICAL`).** 4,000 random sectors over legal tori `n∈[2,8]`, `L∈[2n+4,2n+16]` found **no** violation of the universal D=2 constants or of the proposed `κ≤1/(2n'^2)` bound; largest observed values were `β≈1.04715`, `δ²=1/100`, `ε_D≈0.04375`, `ℓ=1/48`, `κ=1/71`. The general-L all-m proof of universal D=2 bounds and `κ≤1/(2n'^2)` remains `OPEN`.
6. **No actual 4D claim.** Everything here is finite-torus product-Gaussian SDPI bookkeeping; actual 4D SU(2) Wilson `(H2)`, SDPI constants and mass gap remain `OPEN`.

---

## 1. Setup and exact sector formulas (quoted, re-checked)

Use the prior reports product-Hermite model: `M=2L` iid `N(0,1)` fine sites grouped into `L` blocks `{2y,2y+1}`; coarse variable is the block average `c_y=(φ_{2y}+φ_{2y+1})/2`; cubes have side `n'=2n` fine sites / `n` coarse blocks (`a=L/n`); wrap-periodic.

On the `m`-th Wiener chaos, block-degree sector `β=(β_y)`, `Σβ_y=m`. Put for fine occupation `k=(k_y)`, `0≤k_y≤β_y`:
- `v(k)^2 = ∏_y C(β_y,k_y)/2^{β_y}` (a probability distribution over `k`; `Σ v²=1`);
- support `supp(k)` contains fine site `2y` iff `k_y>0` and site `2y+1` iff `β_y−k_y>0`;
- `C(k) = #\{x∈Z_M : [x,x+n'−1] meets supp(k)\}`, `F(k)=C(k)/M`;
- `B(β)=#\{y∈Z_L : [y,y+n−1] meets supp(β)\}`, `λ=B(β)/L`.

Then (a prior report §0-§1; re-derived by direct conditional-expectation algebra):
\[
\beta_{\rm SDPI}=\lambda\,E[1/F],\quad
\delta^2=\frac{\lambda}{a}\big(E[1/F^2]-E[1/F]^2\big),\quad
\epsilon_D=1-\frac{E[F]}{\lambda},\quad
\ell=\frac{a}{\lambda}\big(E[F^2]-E[F]^2\big),\quad
\kappa=1-\frac{1}{E[F]E[1/F]},
\]
where expectations are over `k~v²`. Also `α=1` all `m` (a prior report). For `L=4,n=2` the certificate reproduces the prior report exact anchors `m=2`: `β=15/14`, `δ²=1/100`, `ε_D=1/16`, `ℓ=1/48`, `κ=1/71`, and reproduces the prior report legal anchors (`L=8,n=2`: `κ=1/71` adjacent, `β=29/28, ε_D=1/32` spaced).

---

## 2. Polynomial reduction in the block parameter `ε_y`

For an occupied block `y` of degree `b`:
- `b=1`: support is `{2y}` or `{2y+1}`, each weight `1/2`. Set `ε_y:=1`.
- `b≥2`: put `ε_y:=2^{1-b}∈(0,1/2]`. Support is
  `{2y,2y+1}` with weight `1−ε_y`, `{2y}` with weight `ε_y/2`, `{2y+1}` with weight `ε_y/2`.
  (`k_y=b` gives `{2y}`, `k_y=0` gives `{2y+1}`, `0<k_y<b` gives both, total weight `1−2^{1-b}`.)

Fix the occupied block set `P` and fix which blocks in `P` have degree exactly 1 (`ε=1`) versus degree `≥2` (variable `ε∈[0,1/2]`; closing `[0,1/2]` includes the degree→`∞` full-support limit and can only enlarge the domain). For any test function `g(C)`:
\[
E[g(C)]=\sum_{\text{support outcomes }S}\Big(\prod_{y\in P} w_y(S_y;\varepsilon_y)\Big) g(C(S)),
\]
where each `w_y` is affine in `ε_y` and `C(S)` depends only on the outcome `S`, not on `ε`. Hence `E[g(C)]` is **multi-affine** (degree ≤1 in each `ε_y`). Consequently:
- `β_SDPI=λ E[1/F]` and `ε_D=1−E[F]/λ` are multi-affine;
- `δ²=(λ/a)(E[1/F²]−E[1/F]^2)` and `ℓ=a/λ(E[F²]−E[F]^2)` are degree ≤2 in each `ε_y`;
- `κ≤1/71 ⇔ E[F]E[1/F]≤71/70` (since `κ=1−1/(E[F]E[1/F])` and `E[F]E[1/F]≥1`), and `E[F]E[1/F]` is degree ≤2 in each `ε_y`.

There are `3^4−1=80` nonempty block-state boxes (each block empty, fixed `ε=1` degree 1, or variable `ε∈[0,1/2]`).

### Bernstein certificate

Rescale `x_y=2ε_y∈[0,1]`. For a box with `k≤4` variable blocks, each inequality is `h(x)≥0` for a polynomial `h` of degree ≤2 in each `x_j`. On `[0,1]` the quadratic Bernstein basis `B_0=(1−x)^2, B_1=2x(1−x), B_2=x^2` is nonnegative and sums to 1; the tensor-product Bernstein coefficients `c_i` satisfy `min_{[0,1]^k} h ≥ min_i c_i`. They are recovered exactly from the grid values `x∈{0,1/2,1}^k` by the exact 1D rule
\[
c_0=h(0),\qquad c_2=h(1),\qquad c_1=2h(1/2)-\tfrac{h(0)+h(1)}{2},
\]
applied sequentially along each axis (tensor product). Grid values are computed by exact `Fraction` enumeration of the support outcomes. **If every `c_i≥0`, the inequality holds on the entire box `[0,1/2]^k` in `ε`, hence for every finite degree assignment.** The script also verifies exact reconstruction of the interpolating polynomial at `x=(1/3,…,1/3)` against direct evaluation for all 325 box-polynomial instances with `k>0`.

**Result (`logs/checks.log`, `logs/certify_allm_L4.log`):** across all 80 boxes × 5 inequalities, all exact Bernstein coefficients are `≥0` (minimum `0`, `fails=0`; reconstruction `325/325` exact). This proves the theorem in §0(1) with no numerical tolerance.

---

## 3. Exact finite checks, addendum, and landscape search

- Anchors verified exactly in `public_check.py`/`logs/checks.log`: `L=4,n=2` D=2 values; `L=8,n=2` legal anchors `κ=1/71, β=71/70` (adjacent) and `β=29/28, ε_D=1/32` (spaced); `L=16,n=6` new sector below.
- **New exact sector (`m=4`)**: `L=16,n=6`, blocks `(0,6,10)` with degrees `(1,2,1)` (`ε=(1,1/2,1)`):
  `β=251/248=1.012096774…`, `δ²=45/492032≈9.146e−5`, `ε_D=3/256=0.01171875`, `ℓ=5/8192`, `κ=15/63503≈2.362e−4`.
  At `L=16,n=6`, a prior report's `m≤3` table had maxima `β=93/92≈1.01087`, `ε_D=1/96≈0.010417`; both are exceeded here (still below universal D=2 bounds).
- **Random landscape search (`logs/global_search.log`, seed 12345, 4000 sectors):** legal tori `n∈[2,8]`, `L∈[2n+4,2n+16]`, random occupied blocks/degrees (`k≤L`, composition or small-degree modes). Violations: 0 for each of `β>15/14`, `δ²>1/100`, `ε_D>1/16`, `ℓ>1/48`, `κ>1/(2n'^2)`. This is `NUMERICAL` evidence only for the general-L conjecture; the proved theorem covers `L=4,n=2` exactly.

---

## 4. What this does and does not settle

- **Settled (`PROVED`):** A prior report opening question for the prior report product-Gaussian torus (`L=4,n=2`): cumulative SDPI maxima over all chaos orders `m` stabilise at D=2 exactly; no higher-chaos counterexample exists on this torus; first-chaos truncation fails in every defect channel. This upgrades a prior report's exact `m≤12` enumeration to an all-`m` theorem.
- **Not settled (`OPEN`):** all-`m` stabilization for arbitrary legal tori `L≥2n+4` (random search supports but does not prove universal D=2 bounds); the exact all-m maximum-sector classification for `κ` and the bound `κ≤1/(2n'^2)` for all product-Gaussian sectors (verified here exactly at `L=4,n=2` via `κ≤1/71<1/32`, and numerically on random legal tori); SU(2) multi-plaquette character chaos; actual 4D SU(2) Wilson `(H2)`/SDPI/mass gap.
- **Consumers:** supplies a prior report an exact all-`m` closure on the primary rational testbed and a reusable Bernstein-box certificate pattern for any finite `L` product-Gaussian sector.

---

## 5. Files, reproducibility, labels, credits

- `REPORT.md` - this report.
- `public_check.py` - standalone pure-stdlib verifier; run `python3 public_check.py` → `logs/checks.log` (`anchor checks PASS`; 80 boxes, 400 exact polynomial inequalities, 0 fails; 325/325 exact reconstruction self-tests).
- `src/certify_allm_L4.py`, `src/certify_L4.py` - Bernstein certificate and corner sweep (`logs/certify_allm_L4.log`, `logs/certify_L4.log`).
- `src/sector_fast.py`, `src/explore.py`, `src/random_search.py`, `src/global_search.py`, `src/search_L4.py` - exact/float sector evaluators and landscape search (`logs/global_search.log`, `logs/search1.log`).
- **Labels:** theorem and exact certificate = `PROVED`; random legal-torus evidence and non-certified addendum context = `NUMERICAL`; general-L all-m bounds, SU(2) character chaos and actual 4D Wilson = `OPEN`.
- **Credits/internal inputs:** A prior report (product-Gaussian exact `m≤12` table, D=2 constants), a prior report (rank-one product-Hermite sector reduction and all-chaos `α=1` theorem; anchors `κ=1/71,1/199,1/391`), a prior report/the current campaign opening ledger (a prior report formulation). No external code copied; external literature status as in prior reports (Shoal issues #8/#11; the external public YM pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Alpöge-Sussman cite only, no licence; none supplies a 4D weak-coupling input; Clay OPEN).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
