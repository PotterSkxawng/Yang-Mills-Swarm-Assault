# Seam/offset weighted Gram: cross-offset overlaps and product-Gaussian sharp aspect law

**Slot:** report (B1 Breach-Direct, Opening 22) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`, `ERRATUM`.

---

## 0. Verdict at a glance

1. **New exact theorem in the full product-Gaussian chaos (`PROVED`, all chaos sectors, all 16 offsets):** on the exact straight-path seam geometry (`n'=2n`, torus side `L`), in the additive iid-fibre product-Gaussian model (`c_e` iid `N(0,1/2)`, fine halves `c_e±r_e`), every product-Hermite monomial `A` (any multi-degree) satisfies
   \[
   0\le \lambda_A(S_w)\le \frac{4L^4}{n'},\qquad
   \|S_w\|\le \frac{4L^4}{n'}=4\Lambda^4 n'^3,\qquad
   \|S\|\le \frac{64L^4}{n'}=64\Lambda^4 n'^3,\qquad \Lambda:=\frac{L}{n'}.
   \tag{0.1}
   \]
   If `A` uses links of a single direction, the sharp per-offset bound is `L^4/n'`; a spaced grid monomial (spacing `n` in the link-base lattice, `k=⌊L/n⌋^4` links) attains `λ_w=k n^3/2` for **every** offset `w`, hence
   \[
   \|S\|\ge \frac{16k\,n^3}{2}=8k\,n^3\overset{L\equiv0\ (n)}{=}16\Lambda^4 n'^3.
   \tag{0.2}
   \]
   Thus in the product-Gaussian full `L^2` model the exact aspect law is `Θ(Λ^4 n'^3)` (constants bracketed `[16,64]` at saturation), **closing the analytic upper bound explicitly left `OPEN` in report** (`λ_A ≤ C_d Λ^d n'^{d-1}`; here `d=4`, explicit `C_4=4` per offset). At bounded aspect `Λ≤Λ_0` this is `Θ(n'^3)`, **not** `Θ(n'^4)`; `Θ(n'^4)` in this boundary-only product model occurs only once `Λ≳n'^{1/4}`.
2. **16 offset classes and cross-offset overlap table (`PROVED`, exact).** The known per-offset counts `|T|=4n^4`, `|C|=4n^3`, `|I|=4n^3(n-1)`, active-face parity, per-path `(n^4,n^3,n^3(n-1))`, and the report correction `||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16`, `ε_X=1/n'` all replicate independently. New exact cross-offset cut-overlap counts: for offsets `w,w'` with `s=4-d_H(w,w')`, `a=2n-1=n'-1`,
   \[
   R_{w,w'}=4a^3+\sum_{k=2}^{s}(-1)^{k+1}\binom{s}{k}a^{4-k},\qquad
   \sum_{w'}R_{w,w'}=64a^3-24a^2+8a-1,
   \tag{0.3}
   \]
   giving `R=(65,84,99,108,108)` at `n'=4` for `s=4,3,2,1,0` and row sum `1535`; `(369,430,475,500,500)`, row sum `7439` at `n'=6`; all 256 ordered pairs match brute-force difference-set enumeration. The per-offset same-offset value is `R_{w,w}=a^4-(a-1)^4` (`65,369`), and `Σ_w 16` per-offset bounds (`1040,5904`) are sharper at finite `n'` than the direct cross-offset row sum (`1535,7439`) because both have leading `64n'^3`.
3. **L-aspect quantifiers settled in the model classes (`PROVED` / `COUNTEREXAMPLE` / `OPEN` for Wilson):**
   - **No aspect-uniform `C_∂` in product Gaussian:** (0.2) gives `||S||/(n'^3)≥16Λ^4`; hence `C_∂` must grow at least as `Ω(Λ^4)` as `Λ→∞`. This is an explicit **boundary-supported** (sparse cut-link Hermite) counterexample to `O(n'^3)` with `L`-uniform constant, improving report's annealed `~L^4/(e n')` lower bound by a factor `e` per offset to the sharp single-direction value `L^4/n'`.
   - **No bounded-aspect `Θ(n'^4)` in product Gaussian:** (0.1) proves `||S||≤64Λ_0^4 n'^3` for `Λ≤Λ_0`; the `Θ(n'^4)` families require either growing aspect (`Λ≳n'^{1/4}`) or a non-product global/volume fibre correlation: report/157 asymmetric/global coarse-fibre Gaussian gives `Ray(s,n)=(2B(s)/3)n^4+O(n^3)` at minimal torus (`B(s)=960s^2/[23(46-15s)(46+15s)]>0` for `s>0`, replicated in exact Fractions), and the report RP volume-fibre model gives `δ_RP=(N-V)/[(3N-2V)(2N-V)]`, `||S||=Θ(n'^4)` only when the whole outside volume `~n'^4` is observed (boundary-size fibre `~n'^3` drops it to `Θ(n'^3)`).
   - **Wilson:** actual 4D SU(2) Wilson weighted `O(n'^3)` and `(BL)` at any `β_W>0` remain **`OPEN`**; no actual-Wilson counterexample or proof is claimed. The quantitative requirement is now explicit: on bounded-aspect tori `L≤Λ_0 n'`, a Wilson-specific degree-/decay-weighted cross-seam Gram/Schur bound with finite `K(β_W,Λ_0)` (and the coarse-fibre mode excluded by finite-range/strong-coupling decay).
4. **Integrated prior corrections:** report's `||S_lin||=n'^3`, `C_∂=1` (not `n'^3/2`, `1/2`) is independently re-derived; report's `(Loc)` Gaussian and `(BC_K)`/`WLE` refutations, report's geometry/constant reconciliations, and report/157/162 seam-derivation/counterexample scope are integrated below. report external survey supplies no new 4D Wilson boundary-locality/Gram input; all external 4D gap/full-claim items remain unrefereed or conditional and are credited only as context.

---

## 1. New theorem: exact full product-Gaussian chaos bound and sharp aspect law

### 1.1 Model and diagonalization (`QUOTE` report §3, rechecked)

Take the additive iid-fibre straight-path model: for every coarse path `e` (oriented link) let `X_{e,0},X_{e,1}` be iid `N(0,1)`, set
\[
c_e=\frac{X_{e,0}+X_{e,1}}2,\qquad r_e=\frac{X_{e,0}-X_{e,1}}2 ,
\tag{1.1}
\]
so `c_e,r_e` are iid `N(0,1/2)` and the coarse law is product Gaussian (independent coarse links). Let `Z_e=√2 c_e` iid `N(0,1)` and use the orthonormal product Hermite basis `∏_e He_{n_e}(Z_e)/√(n_e!)`. For a monomial indexed by `A` (links with `n_e≥1`) and any cube `x` offset `w`:

- `D_xF=0` if `A∩T(x)=∅` or `A∩I(x)≠∅` or `A∩C(x)=∅`;
- otherwise `D_xF=(∏_{e∈A∩C(x)}2^{-n_e})F`.

This follows from `E[He_n(Z_e)|`outside half`]` and product factorisation (report §3; independently verified in our code at `n'=4` for all 16 offsets and 11 sparse/dense test monomials plus grid/single-link cases). Hence `S_w=Σ_{y∈Λ_L}D_{2y-w}` is diagonal in this basis with
\[
\lambda_{A,n}(S_w)
=\sum_{y:\ A∩T_w(y)\subset C_w(y),\ A∩C_w(y)\neq\emptyset}
\prod_{e∈A∩C_w(y)}2^{-n_e}
\le \sum_{y:\ \text{good}}2^{-|A∩C_w(y)|}.
\tag{1.2}
\]

### 1.2 Line-packing proof of the upper bound (`PROVED`)

Fix an offset `w∈{0,1}^4` and a direction `μ`. For a path `e=(μ,z)` of direction `μ`, the cube translates `y` with `e∈T_w(y)` form a product box `T_w(e)=∏_j [z_j-n+1,z_j]` (for `w_μ=1` the longitudinal interval is shifted to `[z_μ-n+2,z_μ+1]`), of size `n^4`; the cut facet `C_w(e)` is a single longitudinal endpoint slice of size `n^3`, and `I_w(e)` is the remaining `n-1` longitudinal slices.

For a line `ℓ={y:y_ν fixed, ν≠μ}` parallel to `μ`, every `e∈A_μ` whose box meets `ℓ` contributes an interval `I_e⊂ℓ` of `n` consecutive sites, with the same marked endpoint (the cut facet, orientation fixed by `w_μ`), and its interior is the other `n-1` sites. A cube `y∈ℓ` is `μ`-good if it is a marked endpoint of at least one `e∈A_μ` and lies in no interior `I_e\setminus{endpoint}`. For a marked endpoint `y`, write `m_{μ,y}:=|A_μ∩C_μ(y)|≥1`.

**Lemma (clean-endpoint spacing, 1D).** On a cycle of length `L≥2n`, distinct clean marked endpoints are cyclically spaced `≥n`. Indeed if a marked endpoint `y'` lies at cyclic distance `1≤d≤n-1` after a clean endpoint `y`, then `y` is in the interior of the interval ending at `y'`, contradiction. Hence there are at most `⌊L/n⌋` clean endpoints per line.

For a good cube `y` for all directions, let `m_{μ,y}=|A_μ∩C_μ(y)|`, `m_y=Σ_μ m_{μ,y}≥1`. Since `2^{-(a+b)}≤2^{-a}+2^{-b}` for nonnegative integers (`a,b≥1`), and `2^{-m_y}≤Σ_{μ:m_{μ,y}>0}2^{-m_{μ,y}}`, summing over cubes gives
\[
\lambda_{A,n}(S_w)\le \sum_{\mu=0}^3\ \sum_{\text{clean }y\text{ on }\ell\parallel\mu}2^{-m_{\mu,y}}
\le \sum_{\mu=0}^3 L^3\cdot\frac12\Big\lfloor\frac{L}{n}\Big\rfloor
\le 4\cdot\frac{L^4}{2n}=\frac{4L^4}{n'}.
\]
If `A` is supported on one direction only, the same proof gives `λ≤L^4/n'`. Since the product-Hermite basis diagonalizes `S_w`, taking the supremum over monomials gives `||S_w||≤4L^4/n'`, and `||S||≤Σ_w||S_w||≤64L^4/n'`. ∎

### 1.3 Sharp single-direction lower bound (`PROVED`)

Let `A` consist of direction `0` links with bases `z` in the product grid `{0,n,2n,…,⌊L/n⌋n-n}^4` (`k=⌊L/n⌋^4` links when `L≥2n+4` no torus wrap ambiguity). Boxes `T_w(e)` for distinct grid links are disjoint: in some coordinate their intervals of length `n` are disjoint on the cycle (spacing `≥n`, total length `L≥2n+4`), and all grid boxes have the same orientation for fixed `w`. Hence for every offset `w` and every cube `y`, at most one `e∈A` meets `T_w(y)`; good cubes are precisely the cut facets `C_w(e)` (`n^3` cubes per `e`, weight `1/2`), so
\[
\lambda_A(S_w)= k\,\frac{n^3}{2}
=\frac{\lfloor L/n\rfloor^4 n^3}{2},\qquad
\lambda_A(S)=16\lambda_A(S_w)=8k\,n^3\quad(\text{all }w).
\tag{1.3}
\]
When `n|L`, `L=Λn'=2Λn`, `k=(2Λ)^4`, so `λ_A(S)=16Λ^4 n'^3` exactly. For fixed aspect `Λ` and `n'→∞`, `λ_A(S)=(16+o(1))Λ^4 n'^3`. At minimal standard tori `L=n'+4`, `Λ=1+4/n'→1`, `||S||∈[16,64](1+o(1))n'^3` in product Gaussian; full `L^2` norm is `Θ(n'^3)` there, improving the linear-chaos value `n'^3` to `[16,64]n'^3`. ∎

Verification: `src/w37_193_checks.py` §5. On `n'=4,L=8`, exact λ for all 16 offsets equals `L^4/n'=1024` for the single-direction grid (256 links), `4=n'^3/16` for a single-link monomial, `16` at every offset for the four-direction grid (interference kills it), and random sparse monomials all obey `≤4096=4L^4/n'`; `n'=6,L=10` grid gives `λ=2187/2` on tested offsets, matching `⌊L/n⌋^4 n^3/2`. Exhaustive 1D all-subsets tests (`L=8,10,12`) attain exactly `L/n'` (category `PROVED` finite).

### 1.4 Why this settles report's open item and the `Λ` exponent

report left the matching upper bound `λ_A≤C_d Λ^d n'^{d-1}` `OPEN` (numerically supported in `d=2`). Here it is proved in `d=4` with explicit `C_4=4` per offset and `C_{4,\mathrm{tot}}=64`, and the same proof generalizes to dimension `d`: per offset `λ_A≤d L^d/n'=dΛ^d n'^{d-1}`, single-direction grid attains `L^d/n'`. Thus the aspect exponent `d=4` is exact in the product-Gaussian chaos at the level of powers (lower `Λ^4`; upper `4Λ^4` per offset). The earlier annealed expectation lower bound `(1/e)L^4/n'` of report is superseded by the explicit grid lower bound `L^4/n'` (factor `e`).

---

## 2. 16 offsets and exact cross-offset overlaps (new exact combinatorics)

### 2.1 Per-offset seam geometry (`PROVED`, exhaustive `n'=4,6`)

Using `x=2y-w`, `y∈Λ_L`, `w∈{0,1}^4` bijection, and path `e=(μ,z)` with formula membership checked against raw fine-link-in-cube definition:
- per fixed path and fixed offset `w`: `#y` with `e∈T,C,I` equals `(n^4,n^3,n^3(n-1))`; cut orientation is fixed by `w_μ` (`w_μ=0`: upper face `z_μ=y_μ+n-1`; `w_μ=1`: lower face `z_μ=y_μ-1`);
- per cube `x` and every `w`: `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n-1)`, with `n^3` cut paths per direction on one active face; seam fraction `|C|/|T|=2/n'`;
- fixed path cut by `n^3` cubes per offset (`2n'^3=n'^3`? per offset `n^3=n'^3/8`; across all 16 offsets `16n^3=2n'^3`), matching report/161 and report's `R_w`.

### 2.2 Cross-offset cut-set overlaps (`PROVED`, formula + brute force)

For fixed `w,w'`, let `R_{w,w'}=#{z: C_w(0)∩C_{w'}(z)≠∅}` (equivalently pairs of cube translates whose cut path sets meet). With `a=2n-1` and `s=#{μ:w_μ=w'_μ}=4-d_H(w,w')`:

- Same matched direction `μ`: shared cut path requires `z_μ=0`, `|z_ν|≤n-1` (`ν≠μ`): slab `Δ_μ` size `a^3`.
- Mismatched direction `μ` (`w_μ≠w'_μ`): opposite active faces require longitudinal shift `z_μ=+n` (if `0→1`) or `-n` (if `1→0`), transverse `|z_ν|≤n-1`: slab size `a^3`.
- Intersections of `k≥2` slabs are empty if any slab in the intersection is mismatched, because `|z_μ|=n>n-1` fails the transverse constraint of any other slab. Intersections of `k≥2` matched slabs have size `a^{4-k}`. Inclusion-exclusion gives (0.3).

Exact table (`tables/cross_offset_overlaps.csv`; brute-force difference-set match for all 256 ordered pairs at `n'=4,6`):

| `n'` | `a` | `R(s=4)` | `R(s=3)` | `R(s=2)` | `R(s=1)` | `R(s=0)` | per-`w` row sum | `16×` total ordered pairs |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 3 | 65 | 84 | 99 | 108 | 108 | 1535 | 24560 |
| 6 | 5 | 369 | 430 | 475 | 500 | 500 | 7439 | 119024 |

`R(w=w')=a^4-(a-1)^4` matches report eq. (1.4). Summing per-offset Schur bounds `16R(w=w')` gives `1040,5904`, sharper than the direct all-offset indicator row sum `64a^3-24a^2+8a-1` (`1535,7439`); leading both `64n'^3`.

**Reconciliation with report's `W(n')` (`PROVED`):** report's `W(n')=(2n'-1)^4-(2n'-4)^4 = 96n'^3-360n'^2+504n'-255` is a different overlap graph: cube-start shifts relative to the cutting set `D` of a **single fixed path** (`|D|=2n'^3`, two offsets per direction merged, union over the 4 longitudinal rotations). Direct enumeration for `n'=2,3,4,5` reproduces `81,609,2145,5265` (`src/w37_193_checks.py` §2b). It is not the cube-cut-set cross-offset overlap `R_{w,w'}` sum; both are `O(n'^3)` and both are load-bearing only as algebraic weights for conditional Schur bounds.

---

## 3. Integrated verified findings and counterexample scope

| Item | Status / label | Source / independent check |
|---|---|---|
| Offset bijection, `T/C/I` counts, active-face parity, half-link/collar counts | `PROVED` | report/SEAM_TERMS, report/161/162; rechecked here `n'=4,6` |
| Linear chaos `||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16`, `ε_X=1/n'` (corrects factor 2 `n'^3/2`, `1/2`) | `PROVED` / `ERRATUM` | report/157/161/162; exact Fractions rechecked `n'=4..64` |
| Synthesis identity `||S_w||=sup ||QΣh_y||²/Σ||h_y||²`, `D=A A*`, `(BL)` = uniform per-offset bound | `PROVED` algebra | SEAM_TERMS §4, report/157 |
| Per-offset/overlap Schur bounds `||S_w||≤R_w` conditional on boundary orthogonality/overlap decay | `PROVED-CONDITIONAL` | report Lemma 1.1; our `R` table extends cross-offset exact geometry |
| Product-Gaussian full chaos upper `||S_w||≤4L^4/n'`, `||S||≤64Λ^4n'^3`; single-direction sharp `L^4/n'`; grid lower `16Λ^4n'^3` | **`PROVED` new** | §1; `src/w37_193_checks.py` §5 |
| `(Loc)` false for finite-range positive Gibbs | `COUNTEREXAMPLE` | BL_BCK §3 exact 1D Ising; report §3 exact rational Gaussian (both non-Wilson) |
| `(BC_K)` `L`-independent false for actual Wilson `0≤β_W≤1/300` (`K≥(c_1/2)(L/D_0)^4`, `c_1(1/300)=0.8889…`); WLE false product Haar | `COUNTEREXAMPLE`/`PROVED` | BL_BCK §2/§4; implies no proof via unweighted boundary projection; bounded aspect survives |
| Seam-dominant global/asymmetric-fibre Gaussian `Θ(n'^4)` at minimal torus | `COUNTEREXAMPLE` (Gaussian class) | report constant `15/45632`; report `Ray(s,n)=(2B(s)/3)n^4+O(n^3)`; exact Fraction formula replicated in `src/w37_193_integration.py` (`B(1)=960/43493`, `B(2)=60/437`, `B(0)=0`) |
| RP block/fibre `Θ(n'^4)` needs volume-size observed fibre `~n'^4`; boundary-size fibre `~n'^3` gives `Θ(n'^3)` | `QUOTE`/exact | report §4 (`δ_RP`), consistent with our product-Gaussian `Θ(Λ^4n'^3)` |
| Actual 4D SU(2) Wilson weighted `O(n'^3)` / `(BL)` / `(X_avg)` at `β_W>0` | **`OPEN`** | no actual-Wilson proof or counterexample; all `Θ(n'^4)` families are non-finite-range Gaussians; product Gaussian is local but only `Θ(n'^3)` at bounded aspect |

**earlier working reports/report integration (not load-bearing for opening 22):** the single-link `(SC)` constant is `C_sec^(1)→2(5-ρ)/(1-ρ)` in the v7 base-in-cube geometry (report/100), not report's `2(1+3ρ)/(1-ρ)` (off by `8` at `ρ=1/2` from missing boundary-inside `n'^3` entries); report's faithful 1D product `(SC)` limit is `6` at `ρ=1/2`; `(SC)` is false uniformly for Gibbs laws; these concern the sector/layer route and do not alter the seam Gram conclusions here.

**report external survey integration:** verified external status (Clay still unsolved; OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, no uniqueness/gap; Shoal issues #8/#11; Alpoge-Sussman cite-only unlicensed; Goldstein-Guevara 3D abelian Higgs; Francescato 3D SU(2); Piazza-Shen 2D LSI; Misumi/Shen/Nissim/Yi Yu; rStation/arhancanli/full-claim floods all unrefereed) supplies **no external 4D Wilson boundary-locality or weighted Gram theorem** and no usable estimate for `(BL)/(X_avg)`; 2D/3D analogues are not 4D transfer inputs. Credit: report REPORT/PUBLIC_SURVEY and `external_research/HANDOFF.md`; all external items remain `CLAIMED`/context only.

---

## 4. L-aspect quantifier settlement table (`PROVED` in model classes; Wilson OPEN)

Let `Λ=L/n'`; standard minimal torus `L=n'+4` has `Λ=1+4/n'→1`.

| Model / class | `||S||` / `||S_w||` scaling | `L`-uniform `O(n'^3)`? | bounded aspect `Λ≤Λ_0` | source |
|---|---|---|---|---|
| Actual SU(2) Wilson `β_W>0` | unknown | `OPEN` | `OPEN` | all; BL_BCK kills naive routes |
| Product Gaussian (additive iid fibres), full `L^2` | `||S||∈[~16,64]Λ^4n'^3`, per offset `∈[L^4/n',4L^4/n']` | **NO**: `≥16Λ^4n'^3` (grid); `C_∂=Ω(Λ^4)` | `Θ(Λ_0^4 n'^3)`, **not `n'^4`** | **this report §1**; updates report |
| Linear chaos (same model, degree 1) | `||S_w||=n'^3/16`, `||S||=n'^3` (all `L`) | yes `C_∂=1` on linear sector only | `n'^3` | report/157; rechecked |
| Asymmetric/global coarse-fibre Gaussian (`Cov(c,d)∝J/M`) | `Θ(n'^4)` at minimal torus (`s>0`) | **NO** | `Θ(n'^4)` (global cross-mode, not product) | report/157; Fraction replicated |
| RP block/fibre full outside volume observed | `Θ(n'^4)` (`δ_RP V²/2`) | NO | `Θ(n'^4)` (volume fibre) | report §4 |
| RP block/fibre boundary-size fibre only | `Θ(n'^3)` | yes for that truncated fibre | `Θ(n'^3)` | report §6 |
| Hidden-fibre constrained Gaussian (nonlocal) | `||S||≥(N-V)V/(N+V)~(15/272)n'^4` | NO | `Θ(n'^4)` | report/162 |

**Consumer-chain quantifier consequence (`PROVED-CONDITIONAL`):** the dyadic `(BL)⇒(X_avg)⇒` H2 chain consumes a bound `||S_w||≤C_∂ n'^3` with `C_∂` uniform in `L` (or fixed bounded aspect with explicit `Λ_0^4`). Product-Gaussian `Λ^4` growth and BL_BCK's Wilson `(BC_K)` sparse-bundle lower bound `K≥(c_1/2)(L/D_0)^4` show any proof using only seam incidence/unweighted boundary layers cannot give `L`-uniform `C_∂`; bounded-aspect `Λ_0` dependence is required and remains `OPEN` for Wilson.

---

## 5. Status ledger

| Claim | Label | Evidence |
|---|---|---|
| 16-offset bijection, `(n^4,n^3,n^3(n-1))` per path, `(4n^4,4n^3,4n^3(n-1))` per cube, active parity | `PROVED` | §2.1, code §1 (`n'=4,6`) |
| Cross-offset `R_{w,w'}` formula (0.3), row sum `64a^3-24a^2+8a-1` | `PROVED` | §2.2, code §2 brute all 256 pairs `n'=4,6` |
| report `W(n')=(2n'-1)^4-(2n'-4)^4` replication `n'=2..5` | `PROVED` | code §2b |
| `||S_lin||=n'^3`, `C_∂=1`, per-offset `n'^3/16`, `ε_X=1/n'` | `PROVED`/`ERRATUM` | §3, code §3 exact Fractions |
| Product-Gaussian chaos `λ_A(S_w)≤4L^4/n'`, `||S_w||≤4Λ^4n'^3`, `||S||≤64Λ^4n'^3` | **`PROVED` new** | §1.2; exact checks §5b/5c/5a |
| Single-direction sharp `λ≤L^4/n'`; spaced grid `λ_w=⌊L/n⌋^4n^3/2` all offsets; `16Λ^4n'^3` lower | **`PROVED` new** | §1.3; code §5 |
| 1D exhaustive all-subsets max `λ=L/n'` | `PROVED` finite | code §5a (`L=8,9,10,12`) |
| Asymmetric-fibre `B(s)>0`, `B(0)=0`, exact Fraction `Ray` formula | `PROVED`/replicated | `src/w37_193_integration.py` |
| `(Loc)`/`(BC_K)`/`WLE` counterexamples; actual Wilson `(BL)/(X_avg)` | `COUNTEREXAMPLE` (non-Wilson/route) / `OPEN` | §3; sources BL_BCK, report/162 |
| Wilson-specific bounded-aspect weighted Gram `K(β_W,Λ_0)<∞` | `OPEN` | - |

---

## 6. Files and reproducibility

All in `[redacted]/yang-mills/[internal archive]`, pure Python 3 stdlib:
- `src/w37_193_checks.py` → `logs/w37_193_checks.log` (≈99 s; exact integers/Fractions): §1 raw+torus geometry `n'=4,6`; §2 cross-offset brute vs formula; §2b report `W(n')`; §3 linear constants; §5 product-Gaussian exact `λ_A(S_w)` for grid/single-link/4-direction/random monomials and L-aspect table. Ends `ALL report CHECKS PASSED`.
- `src/w37_193_integration.py` → `logs/w37_193_integration.log`: exact Fraction replication of report asymmetric-fibre `Q_w,Ray,B(s)` (`B=960s^2/[23(46-15s)(46+15s)]`, `B(0)=0`; finite `Ray/n^4` converges to `2B/3` and `O(1/n)` for `s=0`).
- `src/w37_193_tables.py` → `tables/cross_offset_overlaps.csv`, `tables/product_gauss_aspect.csv`.
- `REPORT.md` - this report.
Run: `cd [internal archive] && python3 src/w37_193_checks.py > logs/w37_193_checks.log && python3 src/w37_193_integration.py > logs/w37_193_integration.log && python3 src/w37_193_tables.py`.

---

## 7. Open items / blockers

1. **Actual 4D SU(2) Wilson** weighted cross-seam Gram/Schur bound (`K(β_W,Λ_0)<∞` on bounded aspect) / `(BL)` at `β_W>0`: `OPEN`. Product-Gaussian theorem and all `Θ(n'^4)` counterexamples are non-Wilson statements; no Wilson overclaim.
2. **Sharp constant in product-Gaussian `S` norm:** proved bracket `[16,64]Λ^4n'^3`; whether all four directions can beat the single-direction constant `16` simultaneously is `OPEN` (single direction sharp bound `L^4/n'` proved).
3. **Higher-degree exact eigenvalue check:** code checks degree-1 monomials; the upper-bound proof covers all multi-degrees through `2^{-n_e}≤2^{-1}` (not separately enumerated).
4. **Wilson-specific bounded-aspect proof route:** need degree-/tail-weighted localization or strong-coupling cluster bound with `Λ_0^4`; seam geometry alone cannot supply it (this report + BL_BCK + report/157/161/162).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
