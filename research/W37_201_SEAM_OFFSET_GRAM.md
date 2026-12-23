# report REPORT - S Scout, Opening 22 (Seam/offset weighted Gram and boundary layers)

**Slot:** report (S Scout, Opening 22) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.
**External credit:** report external survey read; no external claim is used as a mathematical input. Relevant external comparators (not inputs, not replayed): Shoal issues #8/#11, an external public claim Oct package commit `319ecd5`, Alpoge-Sussman (cite only), Piazza-Shen arXiv:2610.35286, rStation #2/#4/#10/#11, Francescato 3D SU(2), Yi Yu Zenodo 25530047; all fixed-spacing/lower-dimensional only.

Status: COMPLETE (exact enumeration + structural theorem + Gaussian scan + L-aspect audit; no actual 4D Wilson `(BL)`/`(X_avg)` claim).

## 0. Verdict card

1. **`PROVED` exact 16-offset / seam-count audit, with a convention split that invalidates cross-convention statements.** Two pinned v7 cube conventions coexist in the corpus: **SITE** (`V'_x` = links with both endpoints in `{x,...,x+n'-1}^4`; SEAM_TERMS report and report §1) and **BASE** (`V'_x` = links with base in `x+[0,n'-1]^4`; BL_BCK/report, BL_COVARIANCE, report §2.5). They have the same fixed-path total cut count `2n'^3` but **different offset distributions and per-cube seam counts** (Theorem 1.1). report's active-face-parity statement is true in SITE, false in BASE; its §1.2 `D_{e0}` set is SITE. Fixed-path `T,I` in report §1.1 (`n'^4`, `n'^3(n'-2)`) are SITE, while BL_BCK's quoted `(n'+1)n'^3`, `(n'-1)n'^3` are BASE. Both can be used, but a single theorem must pin one.
2. **`PROVED` exact SITE 16×16 cut-overlap matrix and closed forms; correction to report (0.2).** On any torus with `2L>2n'-2` (all legal v7 tori), for a fixed cube `x` of offset `w` and `W_{ww'}(n')=#{x' of offset w': C(x)∩C(x')≠∅}`, `W_{ww'}` depends only on Hamming distance `d=|w⊕w'|` with exact cubics
   `a_0=4n'^3-18n'^2+28n'-15`, `a_1=4n'^3-15n'^2+19n'-8`, `a_2=4n'^3-13n'^2+14n'-5`, `a_3=a_4=4(n'-1)^3`.
   Row sum `D(n')=Σ_d C(4,d)a_d=64n'^3-216n'^2+248n'-97`; diagonal (same-offset `S_w`) `a_0(n')`. Verified by slow path/cube enumeration at `n'=4,6,8` and exact box-union at `n'=4,6,8,10,12`. report's `W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` counts unpinned differences between arbitrary cubes cutting one fixed path, not the fixed-cube row sum (`n'=4: 2145 vs 1535; 6: 10545 vs 7439; 8: 29889 vs 20831`). Its `O(n'^3)` inequality survives as a non-sharp bound; the exact leading constant is 64, and per-offset `S_w` is 4 (not 96).
3. **`PROVED` boundary-only structural bounds and `NUMERICAL` local-Gaussian audit.**
   - For **product coarse laws**, any seam family whose coarse projection `Qh_x` is measurable w.r.t. `σ(c_{C(x)})` (strict cut paths, any nonlinear dependence) satisfies `||S_w||≤a_0(n')` and `||S||≤D(n')=64n'^3-216n'^2+248n'-97` by orthogonality on disjoint supports + exact row sum. No aspect-ratio restriction beyond no-wrap `2L>2n'-2`.
   - For **any Gaussian coarse law with covariance condition number `κ` on the mean-zero link space**, any seam family whose coarse projection is **linear** and supported on `C(x)` satisfies `||S||≤2κ n'^3` (`PROVED`, Cauchy-Schwarz per path using multiplicity `2n'^3` cubes per cut path). Product/additive linear exact `||S_lin||=n'^3` (report correction `||S_lin||=n'^3, C_∂=1` re-used).
   - Natural **nearest-neighbour local finite-range Gaussian** on the straight-path factor (`Q` diag `a=2+m^2`, off `-1`) gives `||S||_lin=n'^3 λ_1D` with `λ_1D` bounded `≈1.77-3.07` across `n'=4,6,8`, `m^2∈[0.01,1]`, `L≤16` (`NUMERICAL`; exact `Fraction` certificate at `L=4,n'=4,a=3`: `λ_max=1.766917...<n'` → `4D ||S||=113.08<256=n'^4`). No evidence for boundary-only `O(n'^4)` from local finite-range Gaussians.
   - **`OPEN` strict boundary-only `O(n'^4)` counterexample.** No construction supported only on `C(x)` (or linear bounded-κ) achieved `Θ(n'^4)`; the known `Θ(n'^4)` counterexamples of `XAVG_CLASSIFY` §5 (constrained hidden-fibre `||S||≥(N-V)V/(N+V)~(15/272)n'^4`; RP Gaussian `~(15/45632)n'^4`) are **nonlocal** and their leakage vector uses all `|T|=N/16~n'^4/4` bulk blocks, not only cut paths. Constructing/refuting a strict boundary-only `O(n'^4)` example remains OPEN; our results show it must use non-product correlations + nonlinear seam functions (or unbounded covariance condition number / bulk support).
4. **`PROVED` L-aspect quantifier settlement (three regimes, §3).** Exact overlap matrix and product/linear bounds are **uniform in `L`** at fixed `n'` whenever `2L>2n'-2`; translation+support-only ceiling is `O(L^4)` (`Θ(n'^4)` only when `L=Θ(n')` and requires `L≤Λ_0n'` to be `O(n'^4)` with explicit `Λ_0^4`); BL_BCK's actual-Wilson sparse-bundle `(BC_K)` lower bound `K≥(c_1/2)(L/D_0)^4` forbids `L`-independent unweighted boundary-layer constants as `L→∞` at fixed `n'` (`β_W≤1/300`), so any weighted-Gram route via unweighted boundary support must state a bounded-aspect-ratio quantifier `L≤Λ_0n'` (or an `L`-dependent constant). The target `||S||≤C_∂n'^3` for actual Wilson remains `OPEN` in all regimes; `C_∂` must be `L`-uniform (or aspect-ratio controlled) and along towers uniform in scale.
5. **No a breakthrough.** All new results are exact finite geometry/algebra and a local Gaussian scan; actual 4D SU(2) Wilson `(BL)/(X_avg)` at `β_W>0` stays `OPEN`. report (sibling R2) may independently replicate; no shared files edited.

## 1. Exact 16 offset classes and seam counts

### 1.1 Conventions and exact theorem (`PROVED`; `src/offset_seam_enum.py`, `src/offset_degrees.py`)

Fine torus side `2L`, coarse side `L`, cube side `n'=2n`. Coarse path `e=(y,μ)` has fine link bases `p=2y` and `p+hat μ`. For cube start `x`, `T(x)={e:π(e)∩V'_x≠∅}`, `C(x)` exactly one link inside, `I(x)` both. Offset `w∈{0,1}^4` is `x mod2` (covering all `x=2y-w`).

**Theorem 1.1 (fixed path, per offset; exact enumeration all `w`, `n'=4..8`, formulas derived).**
- **SITE (`V'_x` both endpoints in site cube `x+[0,n'-1]^4`):** for every path `e` (base `p` even) and every offset `w`, `#\{x of class w cutting e\}=n^3` (total `16n^3=2n'^3`). Cut cubes: `x_μ∈{p_μ-n'+2, p_μ+1}` (opposite parity, so both longitudinal parities occur across offsets), `x_ν∈[p_ν-n'+1,p_ν]` (`n'` values, `n` per parity each axis). Summed per cube: `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n-1)` for **every** offset (uniform); one active face per axis selected by `w_μ` (`w_μ=0` one face, `w_μ=1` opposite), matching SEAM_TERMS (0.2)-(0.3) and report §1.1.
- **BASE (`V'_x` base in `x+[0,n'-1]^4`):** cut cubes of path `e` satisfy `x_μ∈{p_μ-n'+1, p_μ+1}` (same parity), `x_ν∈[p_ν-n'+1,p_ν]` (`n'` values). Hence only the **8** offsets with `w_μ≡p_μ+1 (mod2)` have cut cubes (each `2n^3`); the other **8** have zero! `#` total still `16n^3=2n'^3`, but per-cube `|C(x)|=2n^3|w|_1` (Hamming weight), `|T(x)|=n^3(4n+|w|_1)`, `|I|=|T|-|C|`. Example `n'=4` (n=2): `w=0000: T=64,C=0,I=64`; `1000: T=72,C=16,I=56`; `1100: T=80,C=32,I=48`; `1111: T=96,C=64,I=32`. Global averages: `|T|=(n'+1)n'^3/4`, `|I|=(n'-1)n'^3/4`, `|C|=n'^3/2=4n^3`, i.e. BL_BCK/report base-in-cube counts `T=(n'+1)n'^3`, `I=(n'-1)n'^3` per fixed path, differing from SITE (`T=n'^4`, `I=n'^3(n'-2)`) by `n'^3`.
- **Consequence (`COUNTEREXAMPLE` to mixed use):** report §1.1 ("for every cube x and every offset w, |C|=4n^3 and each axis cuts n^3 paths on one parity-selected active face") is true in SITE only; under BASE, `w=0000` cuts zero paths and `w_μ=1` cuts two faces. report §1.2 `D_{e0}` longitudinal `{2-n',1}` and transverse `{-(n'-1),..,0}` is SITE; BL_BCK's quoted per-path `T,I` are BASE. Any public statement must name the convention; total cut counts are convention-independent.

### 1.2 Exact SITE overlap matrix (`PROVED`)

For reference cube `x0` of offset `w`, define `W_{ww'}(n')=#{x' of offset w': C(x0)∩C(x')≠∅}` on the infinite lattice (equals torus count if `2L>2n'-2`; legal v7 tori satisfy `2L≥2n'+4`). Exact candidate shift set (`src/offset_degrees.py`):
`S_μ(w)={Δ: Δ_μ∈{0,s_μ(n'-1)}, Δ_ν∈[-n'+1,n'-2] if w_ν=0 else [-n'+2,n'-1] (ν≠μ)}`, `s_μ=+1` for `w_μ=0`, `-1` for `w_μ=1`; `W` counts `Δ∈∪_μS_μ(w)` by parity `w⊕w'`. Verified equal to slow path/cube enumeration at `n'=4,6,8` (`data/offsets_raw.json`).

| `d=|w⊕w'|` | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| `a_d(n')` | `4n'^3-18n'^2+28n'-15` | `4n'^3-15n'^2+19n'-8` | `4n'^3-13n'^2+14n'-5` | `4(n'-1)^3` | `4(n'-1)^3` |
| n'=4 | 65 | 84 | 99 | 108 | 108 |
| n'=6 | 369 | 430 | 475 | 500 | 500 |
| n'=8 | 1105 | 1232 | 1323 | 1372 | 1372 |
| n'=10 | 2465 | 2682 | 2835 | 2916 | 2916 |
| n'=12 | 4641 | 4972 | 5203 | 5324 | 5324 |

Row sum `D(n')=a_0+4a_1+6a_2+4a_3+a_4=64n'^3-216n'^2+248n'-97` (`n'=4:1535, 6:7439, 8:20831, 10:44783, 12:82367`). Per-offset diagonal `a_0(n')` (`65,369,1105,2465,4641`). All entries depend only on Hamming distance: `W` is a `Z_2^4`-convolution (Krawtchouk-diagonalisable), not a generic 16×16 matrix.
**Erratum to report (0.2):** their `W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` is the size of unpinned `∪_μ(D-D)` (differences of two arbitrary cubes both cutting one fixed path), larger than the fixed-cube row sum `D(n')`; an earlier working report's conditional Schur bound `||S_w||≤W(n')=O(n'^3)` remains valid but is non-sharp. Our exact `D(n')=O(n'^3)` (leading 64 vs 96) and per-offset `a_0(n')` (leading 4) supersede its row-sum interpretation.

## 2. Weighted Gram: what is proved, and boundary-only vs bulk

### 2.1 `PROVED` boundary-only bounds

Let `S=Σ_x D_x=Σ_w S_w`, `S_w=Σ_y D_{2y-w}`, with synthesis identity `D_x=A_xA_x^*`, `UA_xh=Qh` for `h∈\dot H_x` (`QUOTE` SEAM_TERMS (0.6),(4.14); verified report).
- **(P1) Product coarse law, arbitrary nonlinear cut-path seam functions.** Suppose `Qh_x` (the coarse projection of any `h_x∈\dot H_x`) is measurable w.r.t. `σ(c_e:e∈C(x))`. Under a product coarse law, mean-zero functions on disjoint link sets are orthogonal, so `⟨A_xh_x,A_{x'}h_{x'}⟩=0` if `C(x)∩C(x')=∅`. The weighted overlap graph has row sums `D(n')` globally and `a_0(n')` within each offset `S_w`, giving `||S||≤D(n')=64n'^3-216n'^2+248n'-97` and `||S_w||≤a_0(n')=4n'^3-18n'^2+28n'-15` (`PROVED` for product coarse laws; independent of `L` for `2L>2n'-2`). This is the sharp unconditional weighted `O(n'^3)` in the product class at the level of cut-path-supported seam projections.
- **(P2) Gaussian coarse law of bounded condition number, linear cut-path seam functions.** Let coarse linear covariance `C_c` satisfy `λ_min I≤C_c≤λ_max I` on mean-zero link vectors and `κ=λ_max/λ_min`. If `Qh_x=Σ_{e∈C(x)}a_{x,e}c_e` (linear, supported on cut paths), then `Σ_xQh_x=Σ_e(Σ_{x:e∈C(x)}a_{x,e})c_e`. Each fixed path `e` is cut by exactly `M=2n'^3` cubes, so per-coordinate Cauchy-Schwarz gives `||Σ_xQh_x||_2^2≤2n'^3 Σ_{x,e∈C(x)}a_{x,e}^2`. Using `λmin||a||_2≤||v||_{L²}≤...`:
  `||Σ_xQh_x||_{L²}²≤2κ n'^3 Σ_x||Qh_x||_{L²}²≤2κ n'^3 Σ_x||h_x||²`, hence `||S||≤2κ n'^3` (`PROVED`; linear boundary-only, any Gaussian covariance including long-range/rank-one with bounded condition number!). For product/additive normalized Gaussian (`κ=1`) the sharper exact value is `||S_lin||=n'^3` (`PROVED`/`QUOTE` report correction `C_∂=1`).
- **(P3) Nearest-neighbour local Gaussian scan (`NUMERICAL`; `src/gaussian_linear.py`).** Fine covariance `Σ=Q^{-1}` on each straight-path 1D chain (`Q` diag `a=2+m^2`, off `-1`), coarse `c_y=(φ_{2y}+φ_{2y+1})/2`. Exact factorisation: `||S||_lin=n'^3 λ_1D`, where `λ_1D` is the largest Fourier eigenvalue of `Σ_{x∈Z_{2L}}D_x^{1D}` (`L` coarse side). Results (`logs/gaussian_linear.log`):
  `n'=4,L=4`: `m^2=1: λ=1.766917` (`||S||=113.08<256`), `m^2=0.2: 2.0108`, `m^2=0.01: 2.6133`;
  `n'=6,L=6`: `1.8409, 2.4566, 3.0696`; `n'=8,L=8`: `1.8352, 2.2955, 2.6426`; varying `L=4..16` at fixed `n'=4,m^2=1e-4` gives `λ=2.666,2.939,2.779,2.937,2.933` (no `L` growth). Thus `λ_1D` stays `O(1)` (`≤3.1` in scan), so `||S||_lin=O(n'^3)`, never `Θ(n'^4)`, in this natural local finite-range Gaussian. Exact `Fraction` certificate at `L=4,n'=4,a=3,b=1` (`python3 src/gaussian_linear.py exact`): `K` row `(239/168, -523/2926, -463/35112, -523/2926)`, eigenvalues `(1.051948...,1.435805...,1.766917...,1.435805...)`, max `1.766917<n'=4`.

### 2.2 `OPEN` strict boundary-only `O(n'^4)`; known `O(n'^4)` counterexamples need bulk/nonlocality

- **Existing `O(n'^4)` examples (`QUOTE`/`PROVED` algebra, `XAVG_CLASSIFY` §5):** RP all-to-all Gaussian `||S||~(15/45632)n'^4`, `ε_X≥15/1472`; coarse-product hidden-fibre `~(15/4336)n'^4`; constrained hidden-fibre Gaussian (`u~N(0,I-J/N)`, `v` free, `c=u+v`, `C_c=2I-J/N`, `N=4L^4` paths) gives `||S||≥(N-V)V/(N+V)~(15/272)n'^4`, `ε_X≥15/32`. None is a Wilson counterexample; all use a global hidden constraint/all-to-all covariance, and their rank-one leakage vector has support `T(x)` of size `|T|=n'^4/4` (bulk blocks), not just `C(x)` (`2n'^3`).
- **Why strict boundary-only `O(n'^4)` is not obtained here:** by (P1)-(P2), product arbitrary nonlinear and bounded-κ linear boundary seam functions are `O(n'^3)` (even `≤2κn'^3` uniformly in `L`), and the natural local Gaussian (P3) is `O(n'^3)`. Any strict `C(x)`-supported `O(n'^4)` example must violate both P1 (non-product coarse law) and P2 (nonlinear seam function or unbounded covariance condition number / singular scaling). Whether one exists for a *local finite-range* Gibbs measure (where `P'_x` correlations decay) is `OPEN`; our data predict no (weighted Gram should decay if correlation length `<n'`), but this is not proved here.
- **Boundary collar B(x):** `B(x)` ("cut paths plus one-interior-layer", `|B(x)|=O(n'^3)`) is not the same as strict `C(x)`; its overlap row sum is `Θ(n'^3)` under product laws by the same Schur argument once the exact weighted overlap count is used (`PROOF SKETCH`; we did not recompute the full 16×16 `B`-overlap matrix beyond `C`).

## 3. L-aspect quantifiers (settled)

Three quantifier regimes must be separated (`PROVED` statements and `QUOTE` BL_BCK):

| Regime | Translation+support ceiling | Product/linear boundary bounds | Unweighted `(BC_K)` / sparse-bundle actual Wilson |
|---|---|---|---|
| **(Q1) Bounded aspect `L≤Λ_0 n'`** (incl. minimal `L=Θ(n')`) | `||S||≤16L^4` (per `S_w`: `L^4`) = `O(Λ_0^4 n'^4)`, one power above target; `Θ(n'^4)` at `L=Θ(n')` | `||S||≤D(n')=O(n'^3)`, `||S||≤2κn'^3`, constants independent of `Λ_0` | `(BC_K)` requires `K≥(c_1/2)(L/D_0)^4≤ const·Λ_0^4`; finite but not `Λ_0`-uniform if `Λ_0→∞`; `(Loc)` false in finite-range Gibbs (`COUNTEREXAMPLE`, BL_BCK/report) |
| **(Q2) `L→∞` at fixed `n'`** | `16L^4→∞`, not `O(n'^4)` | **still `L`-uniform `O(n'^3)`** (`D(n')`, `2κn'^3`; exact for `2L>2n'-2`) | `(BC_K)` fails for every actual Wilson `0≤β_W≤1/300`: `K≥(c_1/2)(L/D_0)^4→∞` (`QUOTE` BL_BCK §2); `(WLE)_ξ` requires `C_E≥2k→∞` |
| **(Q3) simultaneous `n'→∞`, `L=Λ(n')n'`, `Λ→∞`** | no `n'^4` bound without `Λ(n')^4` factor | product/linear still `O(n'^3)` independent of `Λ`; non-product unknown | unweighted route constants grow at least `Λ(n')^4`; weighted Gram for Wilson `OPEN` |

**Consumer consequence (`PROVED-CONDITIONAL`/audit):** the dyadic consumer `(X_avg)` via `(BL)` needs `C_∂` **uniform in `L` at fixed `n'`** (or `L≤Λ_0n'` with explicit `Λ_0`-dependence tracked through the tower). A proof that only gives `||S_w||≤L^4` cannot yield `O(n'^3)` unless it fixes bounded aspect ratio, and unweighted boundary support `(BC_K)` cannot be `L`-uniform for Wilson even at `β_W=0` (product Haar; though `D_x=0` there so `(BL)` itself holds trivially-the sufficient `(BC_K)` route fails, not `(BL)`). Our exact overlap `D(n')` removes accidental `L`-dependence from the product/linear boundary route (it is valid uniformly for all legal `L`), but does **not** settle non-product Wilson correlations.

## 4. Top three concrete attacks / handoff

1. **Weighted decay Gram for actual Wilson (highest-value, `OPEN`).** Combine the exact `Z_2^4`-convolution overlap matrix `a_d(n')` with a Wilson-specific decay bound on off-diagonal coarse Gram `|⟨Qh_x,Qh_{x'}⟩|≤ρ^{dist}` (`BL_WILSON` Lemma 116/117 exponential sensitivity `ξ=9|β_W|/2<1`; `ξ` finite so correlation length `<n'` at fixed strong coupling). Attack: prove weighted row sum `Σ_{x'}ρ^{(|x-x'|/n')?}≤C n'^3` and propagate to `(BL)` with `L`-uniform `C_∂`; the unresolved step is all-order layer/deep-variable dependence (`(LD)` gap report §4; hidden-fibre failure `(LD)` in report), not raw seam geometry. Test at small `β_W` with exact Gaussian as calibration.
2. **Strict boundary-only `O(n'^4)`: prove impossibility or build nonlinear correlated counterexample.** Our P1/P2 give easy `O(n'^3)` proofs; the only route to boundary-only `O(n'^4)` is a non-product coarse Gibbs law with nonlinear seam functions or singular covariance. Attack: either (a) construct an explicit nonlocal Gaussian or finite-group constraint whose D_x acts only on `σ(c_{C(x)})` and yields `Θ(n'^4)` (test the `C_c` bounded-κ linear obstruction by adding a degree-2 monomial on cut paths), or (b) prove a clustering-to-weighted-Gram theorem: if coarse law has exponential clustering at scale `<n'` (or finite-range Gibbs with `|β_W|<` threshold), then any cut-support seam functions (including nonlinear) give `||S||=O(n'^3)`. This would decide whether the boundary-only target is a theorem or requires bulk leakage.
3. **Quantifier/tower audit and degree-weighted `(BC_K)` replacement.** Formalize in the consumer chain that `C_∂` in `(BL)` is `L`-uniform and tower-uniform; check whether a **degree-weighted** coherence bound can bypass the actual-Wilson `(BC_K)` `L`-divergence (BL_BCK sparse bundle has degree `k=(L/D_0)^4`, while linear cut-path bound P2 has row multiplicity `2n'^3`): target `Σ_x||Q_xF||²≤K n'^3 Σ_{deg-weighted}...` or restrict to bounded degree/seam class. Any tower proof must specify (Q1) vs (Q2) vs (Q3) explicitly; do not import report's uncorrected single-link constants (use earlier working reports: `C_sec^prod,1→2(1+3ρ)/(1-ρ)=10` at `ρ=1/2`, not report's `8/(1-ρ)`).

## 5. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib (no numpy), all writes in this slot.

- `src/offset_seam_enum.py` - brute exact enumeration of both conventions (fixed-path cut offset distributions, per-cube T/C/I, slow 16×16 overlap matrices n'=4,6,8); writes `data/offsets_raw.json`, `logs/offset_seam_enum.log` (~10 min due to n'=8 slow path scan; results match fast).
- `src/offset_degrees.py` - fast exact SITE box-union 16×16 overlap matrix for n'=4,6,8,10,12, orbit table, closed-form cubic fits and verification; writes `data/offset_W_site_fast.json`, `logs/offset_degrees.log`.
- `src/fit_entries.py` - fits closed forms `a_d(n')` by Hamming distance from `offset_W_site_fast.json` (reproducible; output matches §1.2).
- `src/gaussian_linear.py` - local nearest-neighbour Gaussian straight-path linear model: exact Fraction mode (`python3 src/gaussian_linear.py exact`) and float scan (`python3 src/gaussian_linear.py`); writes `logs/gaussian_linear.log`.
- `REPORT.md` - this report.
- Verify quick: `python3 src/offset_degrees.py` (seconds); exact Gaussian certificate: `python3 src/gaussian_linear.py exact`.
- Not edited: shared files, other slots, `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
