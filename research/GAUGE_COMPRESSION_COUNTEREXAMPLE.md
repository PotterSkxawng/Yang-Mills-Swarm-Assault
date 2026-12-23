# Gauge compression, physical kernels, torons, and gauge-invariant testbeds: an exact artifact/obstruction criterion and a full-support counterexample to raw BL norm equality

**Date:** 2026-12-23

**Scope and reproducibility:** all code and exact rational certificates are pure Python 3 stdlib, reproducible from the scripts described in §4; no shared-file or `the public repository` edits were made.

**Labels used once at the end:** `PROVED` (compression dictionary + criterion; exact finite identities/tables below), `COUNTEREXAMPLE` (exact rational full-support finite 2D Z2 gauge toy), `NUMERICAL` (large exploratory scans), `OPEN` (actual 4D SU(2) Wilson; legal-torus/Wilson-family domination; toron fluctuations).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: every H2/BL/X_avg/toron-dynamics/mass-gap target on the actual 4D Wilson measure remains `OPEN`; Clay remains unsolved.** Every exact result below is finite-torus/finite-group algebra or a sub-legal/2D gauge toy and is never presented as an actual 4D Wilson theorem.

2. **`PROVED` - exact four-space compression dictionary and artifact/obstruction criterion.** Let `μ'` be any gauge-invariant probability law on a finite torus, `c` the equivariant straight-path block map, `μ^c=c_*μ'`, `A'` the fine gauge-invariant algebra, `A^c` the coarse gauge-invariant algebra. Then:
   - `L²(μ')=A'⊕A'^⊥` and all H2/BL/X_avg operators commute with the fine gauge average; on `A'^⊥` one has `Q=0`, `P=I`, `T_c=0`, so **full fine-space H2 at `(C_A,C_B)` is equivalent to compressed H2 on `A'_0` at `(C_A,C_B)` AND `C_A ≥ 1/λ_min^⊥`**, where `λ_min^⊥ = inf σ(L'|_{A'^⊥}) > 0` at finite β (full support). The only full-space discrepancy is a **pure-sector/gauge-artifact additive floor in `C_A`**; `C_B` is unchanged for `C_A` above the floor.
   - `L²(μ^c)=A^c⊕B^c` (coarse raw vs coarse gauge-invariant, `B^c=(I-R)L²(μ^c)`), and `S,A` are block diagonal: `||S||_{L²(μ^c)} = max(||S_A||,||S_B||)`, with the raw `X_avg` constant the maximum of the two blocks. Hence the inherited equality `||S||=||S_{A^c}||` (a prior report Theorem 2.1(3)) is **equivalent to the gauge-variant-block domination lemma `||S_B||≤||S_A||`**, which is not implied by commutation.

3. **`COUNTEREXAMPLE` - exact rational, full-support gauge-invariant measure on the 2D Z2 `2×4 → 1×2` block-map testbed (`b=(2,2)`, `n'=2`, `n=1`) with `||S|_{B^c}|| > ||S|_{A^c}||`.** All 512 fine gauge orbits have strictly positive integer weights: `w_k=1+200 b_k` for eight explicit orbit keys `(125,16), (261,33), (290,456), (508,5), (557,698), (583,1450), (659,6), (786,166)` and `w_k=1` on the other 504 orbits (key = 8 plaquette bits + `h_x·2^8 + h_y·2^9`). Exact rational certificates: `U=2407/1000` satisfies `U I ± S_A ⪰ 0` in the exact weighted inner product (rational `LDL^T`), so `||S_A||≤2.407`; an explicit rational vector `g∈B^c` has exact weighted Rayleigh quotient
   `r_B = 56139160336127514617507033971532899946203516501375 / 22746220404188854044241697058102903625811747556108 = 2.468065434105666… > 2.407`,
   so `||S||≥||S_B||≥r_B>2.407≥||S_A||`. Float spectra: `||S_A||=2.404081674`, `||S_B||=2.468078530`. This disproves the equality claim of a prior report/PURE_GAUGE_MODES Theorem 2.1(3) for arbitrary gauge-invariant measures on this finite testbed (and disproves any claim that raw coarse BL norm can be read as a physical gauge-invariant constant). Scope: non-Wilson orbit weights, and the toy torus is degenerate in `x` (`M_x=n'=2`); the legal-torus (`n'<M` both directions) and plaquette-factorized/Wilson-family domination question remains `OPEN`, as does the analogous exact `X_avg` optimal-ε statement (not certified here).

4. **`PROVED`/exact finite - positive-β full-space vs gauge-invariant H2 separation in the 2D Z2 `2×2 → 1×1`, `n'=n=1` Wilson toy.** For the non-path single-link character `f=(-1)^{U_e}`, direct exact rational enumeration gives
   | `m=tanh β` | `E'(f)` exact | full-space floor `1/E'(f)` exact | decimal |
   |---:|---:|---:|---:|
   | `0` | `1` | `1` | `1` |
   | `1/2` | `75/119` | `119/75` | `1.586666666…` |
   | `4/5` | `45387/376187` | `376187/45387` | `8.288430608…` |
   Since `f∈A'^⊥`, every full-space H2 pair requires `C_A≥1/E'(f)≥1`, while the exact rational gauge-invariant brackets of a prior report give `C_A^{min,gi}≤0.75719` (`m=1/2`) and `≤0.97329` (`m=4/5`). Thus full-space vs gauge-invariant H2 frontiers are strictly separated at positive β already in a finite local Wilson toy (not actual 4D Wilson). Constants independently replicated by `verify_toy.py`; the values are rigorous lower bounds on the exact full-space minimum (equality at `m>0` if `λ_min^⊥=E'(f)` is not asserted here; exact at `m=0` by product-Haar Walsh diagonalization).

5. **`PROVED` (1D testbed) - 1D toron-weight vanishing of S.** On the 1D Z2 `4→2` chain (`b=2`, `n'=2`, `n=1`), for every toron/holonomy weight `W(U)=p_0` if total holonomy `h=0` and `p_1` if `h=1` (pure-link gauge-invariant law; no plaquettes exist in 1D), exact rational construction gives `S_A=S_B=S=0` for all tested ratios `(p_0:p_1)=(1:1),(10:1),(1:10),(100:1),(1:100),(1000:1),(1:1000)`; in particular the BL/toron contribution vanishes on the entire raw coarse space, not only on `A^c`, so no violation of `||S||=||S_{A^c}||` can arise from 1D gauge-invariant holonomy weights. This explains why the 2D counterexample needs curvature-dependent (non-class-weight) fine orbit weights.

6. **Physical kernel / toron diagnostic summary (inherited values re-audited).** Linearized 4D `M=4→L=2` ranks: `ker d_1=259` per colour (`255` pure gauge + `4` torons), `ker B=960=240+720` per colour, all-colour `2880=720+2160=180L^4=45L^4+135L^4`; gauge projection removes only the `45L^4` pure-gauge part, leaving the `135L^4` physical fibre kernel. Flat/toron-connection laws are benign for H2 (`Q=I` on `A'`, `S=0` on exact flat law) and cannot generate the artifact above; near-flat/fluctuating toron control and the principal-box toron potential remain `OPEN`. The artifact vs physical obstruction rule is: **H2**: failure with `C_A<1/λ_min^⊥` while compressed H2 holds is pure-gauge artifact; failure of compressed H2 on `A'_0` is a physical obstruction. **BL/X_avg**: a raw coarse norm exceeding the gauge-invariant block `||S_A||` is a coarse gauge-variant artifact (`B^c`); only the compressed `A'`/`A^c` inequality is physical.

---

## 1. Compression dictionary and criterion (`PROVED`)

Let `G` be compact or finite, `Λ'` a finite torus, `c` an equivariant straight-path `b=2` block map with coarse torus `Λ`, `μ'` any gauge-invariant probability measure on `G^{E'}`, `μ^c=c_*μ'`. Let `R'`, `R` be fine/coarse gauge averages; put `A'=Ran R'⊂L²(μ')`, `A^c=Ran R⊂L²(μ^c)`, `U F=F∘c`, `Q=UU^*`, `P=I−Q`, `L'=(1/n'^d)Σ_x(I−P'_x)`, `T_c=U L_c U^*`, `M_x=U^*P'_xU`, `P_T=P_T^{μ^c}`, `D_x=M_x−P_T`, `S=Σ_xD_x`, `A=Σ_x(I−P_T)`.

**Theorem 1 (four-space splitting).** (i) `P'_x,L',Q,T_c` commute with `R'`; `M_x,P_T,D_x,S,A` commute with `R`; `U A^c⊂A'` and `A'=U A^c⊕H_⊥`. (ii) On `A'^⊥`, `U^*=0`, so `Q=0`, `P=I`, `T_c=0`; hence for every `(C_A,C_B)`
\[
S_{\rm full}(n',n;C_A,C_B)\iff S_{\rm gi}(n',n;C_A,C_B)\ \wedge\ C_A\ge 1/\lambda_{\min}^\perp,\qquad \lambda_{\min}^\perp:=\inf\sigma(L'|_{A'^\perp}).
\]
At finite β with full support `λ_min^⊥>0`; at product Haar `λ_min^⊥=1` exactly and `C_A^{min,gi}=n'/(n'+2)`, `C_B^{min,gi}=1`, so `C_A^{min,full}=1` and the sharp inflation factor is `(n'+2)/n'=1+2/n'`. At every gauge-invariant measure a single-link mean-zero function lies in `A'^⊥` and gives Rayleigh quotient `≤1`, so `λ_min^⊥≤1` and `C_A^{full}≥1` always. (iii) `L²(μ^c)=A^c⊕B^c` with `B^c=Ran(I−R)`. Since `S` and `A` commute with `R`,
\[
\|S\|_{L^2(\mu^c)}=\max(\|S_A\|,\|S_B\|),\qquad S_A=RSR,\quad S_B=(I-R)S(I-R),
\]
and the raw `X_avg` optimal constant is the corresponding max of the two block constants (where `A`-blocks are positive on the relevant subspace). Thus `||S||=||S_{A^c}||` is equivalent to `||S_B||≤||S_A||`.

*Proof.* Commutation is the standard coordinate-support/gauge-covariance argument (each conditional expectation projects onto a coordinate subset preserved by site gauge transformations; `U` intertwines fine/coarse actions since `ρ` is surjective). A bounded self-adjoint operator commuting with a group average splits orthogonally with the invariant range and its complement; `U^*=0` on `A'^⊥` gives (ii); block diagonal decomposition of `S,A` on `L²(μ^c)=A^c⊕B^c` gives (iii). ∎

**Artifact/obstruction criterion.** A reported obstruction is a **gauge artifact** if it disappears on the compressed space: (H2) it is solely the `C_A<1/λ_min^⊥` pure-sector floor while `S_gi` holds; (BL/raw X_avg) it is a `B^c` coarse gauge-variant block contribution `||S_B||>||S_A||` while the gauge-invariant block is within budget. It is a **physical obstruction** only if the compressed inequality on `A'_0` fails (or the physical fibre/leakage constants on `A'` fail). Raw `L²(μ^c)` norms and full `L²(μ')` inequalities must never be quoted as physical constants without this split.

---

## 2. Exact full-support counterexample to raw BL norm equality

### 2.1 Model and measure

Use the exact 2D Z2 `2×4 → 1×2` model of a prior report (`b=(2,2)`, `n'=2`, `n=1`): fine torus `Λ_f=(Z/2)×(Z/4)` has `E=16` link bits and `512=2^9` fine gauge orbits; coarse torus `(Z/1)×(Z/2)` has `E_c=4` raw coarse states `16`; coarse gauge average `R` averages the two effective gauge transformations (4 vertex tuples, kernel 2). A fine orbit is labelled by `key = Σ_{p=0}^7 σ_p 2^p + h_x 2^8 + h_y 2^9`, where `σ_p` are the 8 plaquette parities and `h_x,h_y` are the two winding holonomies. Any positive function `w(key)` is a gauge-invariant fine law `W(U)=w(key(U))`; we set
\[
w_k=1+200\,b_k\quad\text{on eight keys }(k,b_k),\qquad w_k=1\ \text{on all other 504 keys},
\]
with `(k,b_k)=(125,16),(261,33),(290,456),(508,5),(557,698),(583,1450),(659,6),(786,166)`. Every one of the 512 orbits has strictly positive integer weight and every raw configuration has positive probability (full support), so the measure is a legitimate gauge-invariant probability measure on the fine torus.

### 2.2 Exact rational certificate

`test_orbits.py` constructs `S,A,R,Wc` as exact `Fraction` matrices; `full_support_cert.py 200` certifies:

- **Upper bound on the gauge-invariant block `S_A`:** with `U=2407/1000`, both weighted symmetric forms `Wc·(U I − S_A)` and `Wc·(U I + S_A)` pass exact rational `LDL^T` PSD tests (`is_psd_exact`). Since `S_A` is self-adjoint for the weighted inner product `<f,g>_{Wc}=Σ_V Wc(V)f(V)g(V)`, this proves `||S_A||≤U=2.407` (float top eigenvalue `2.404081674`).
- **Lower bound on the gauge-variant block `S_B`:** take the numerically computed top eigenvector of `S_B`, round to an integer rational vector `v`, and set `g=(I−R)v∈B^c`. Exact rational evaluation gives
  \[
  r_B=\frac{\langle g,S_B g\rangle_{W_c}}{\langle g,g\rangle_{W_c}}
  =\frac{56139160336127514617507033971532899946203516501375}{22746220404188854044241697058102903625811747556108}
  =2.468065434105666\ldots
  \]
  Since `S_B` is self-adjoint on `B^c`, `||S_B||≥r_B=2.468065434…>2.407≥||S_A||`. Float top eigenvalues are `2.404081674` (`A`) and `2.468078530` (`B`).
- Hence `||S||=||S_B||≥r_B>U≥||S_A||`: **strict violation of `||S||_{L²(μ^c)}=||S_{A^c}||`**.
- The restricted-support base law (`w=0` outside the eight orbits, weights `b_k`) has an even wider exact certificate: `U=241/100=2.41`, B-witness `467351293307678350880541989/187646204566688133498181950=2.490598168…`. Adding weight `1` on all other orbits gives the full-support `k=200` version above; adding weight `1` with the unscaled base law (`k=1`) does not preserve the inequality (`||S_A||=2.4503>||S_B||=1.4709`), so the counterexample genuinely needs the full-support weights as stated.
- The same 16-state model reproduces a prior report's Wilson `m=1/2` exact values `||S||=||S_A||=128/273`, `||S_B||=32/273` (float check in `search_fast.py`), confirming the operator conventions; the present counterexample changes the orbit weights, not the operators.

### 2.3 Scope

This refutes the stated equality for **arbitrary gauge-invariant measures** on this finite 2D Z2 block-map testbed (the hypotheses of a prior report/PURE_GAUGE_MODES Theorem 2.1: finite torus, gauge-invariant `μ'`, equivariant straight-path `c`, `n'=2,n=1`). It does **not** refute equality for the Wilson/plaquette-factorized family (a prior report observed `||S_B||/||S_A||=1/4` for homogeneous Wilson `m≥1/2` and `0.787` for `n'=1`), nor for fully legal tori `n'<M` in both directions (our fine torus has `M_x=n'=2`), nor the `X_avg` optimal-`ε_X` equality (only the BL norm clause is certified here). Those remain `OPEN`; the counterexample shows that the previously flagged domination lemma cannot be proved without extra hypotheses (e.g., plaquette-factorization or full symmetry).

---

## 3. Positive-β full-space floor table (exact, 2D Z2 Wilson toy)

On `2×2 → 1×1` (`n'=n=1`, Wilson `m=tanh β`) with the non-path link character `f=(-1)^{U_e}` (`e` horizontal based at `(0,1)`), exact enumeration over all `256` fine configurations (`verify_toy.py`, exact `Fraction` weights `W(U)=∏_p(q+p s_p)`, `E'(f)=(1/n'^2)Σ_x E[Var(f|F'_x)]`) gives:

| `m=p/q` | `E'(f)` | floor `1/E'(f)` |
|---:|---:|---:|
| `0` | `1` | `1` |
| `1/2` | `75/119` | `119/75 = 1.586666666…` |
| `4/5` | `45387/376187` | `376187/45387 = 8.288430607…` |

These reproduce a prior report's independent constants exactly. Because `f∈A'^⊥` for every gauge-invariant measure, `C_A^{min,full}≥1/E'(f)≥1`; at `m=0` product-Haar Walsh diagonalization gives `λ_min^⊥=1` and exact equality. At `m=1/2,4/5` the inherited gauge-invariant rational brackets give `C_A^{min,gi}≤0.75719` and `≤0.97329<1`, so full-space H2 strictly fails at `C_A=1` whenever gauge-invariant H2 holds at its optimal `C_A<1`. The exact value of `λ_min^⊥` for `m>0` (whether equal to `E'(f)`) is left `OPEN`; the single-link floor is exact but is a lower bound.

---

## 4. Reproducibility and files (accompanying scripts and logs in the working archive)

- `search_fast.py` - precomputes the 512 orbit classes, 8 cube tables, float `S,A,R` builder and fast search; prints validation `Wilson m=1/2: A=0.4688644689 B=0.1172161172 S=0.4688644689`.
- `search_more.py` + `search_more.log` - `1500`-trial exploratory scan; found the ratio `>1` at trial 1160 (weights recorded); final log `DONE best ratio 1.0265369944` (1300+ trials).
- `cert_counter.py` + `cert_counter.log` - exact rational certificate for the restricted-support base law (`U=241/100`, B witness `2.490598…`, `CERTIFICATE: PASS`), plus `A`-block float norms and `+1` full-support comparison.
- `full_support_cert.py` + `full_support_200.log` - exact rational certificate for the full-support `k=200` measure (`U=2407/1000`, B witness fraction `56139…/22746… = 2.468065434…`, `PASS: True`); also prints `k` scan.
- `test_orbits.py` - exact `Fraction` `build_from_W` operator construction; single-orbit laws (`512` fine orbits tested) all give `S=0` exactly; `test_pairs.py` tests mixtures of two orbits.
- `explore_1d.py` + `explore_1d.log` - exact 1D Z2 toron-weight construction (`S=0` for all seven `(p0,p1)` ratios).
- `verify_toy.py` - exact rational `E'(f)` table above.
- `test_n1.py` - 2D `n'=1` exploratory scan (max ratio `1` at `500`+ random measures).
- `xavg_check.py` - auxiliary float block spectra for the `k=200` measure (`S_A` eigenvalues `2.404081674` top; `S_B` `2.468078530` top; `A_A,A_B` top `8.0`).

No external files were copied; all results are pure finite algebra/code in this slot, with prior reports cited for model conventions and inherited constants. No actual-Wilson input was obtained; external results (Misumi, Francescato, etc.) remain lower-dimensional/different-regime comparators only.

---

## 5. Final label block

- **`PROVED`:** four-space compression splitting; full-space H2 iff compressed H2 plus `C_A≥1/λ_min^⊥`; raw-coarse `||S||=max(||S_A||,||S_B||)`; 1D Z2 toron-weight `S=0` identity; exact rational positive-β single-link floors `1, 119/75, 376187/45387`.
- **`COUNTEREXAMPLE`:** exact full-support gauge-invariant 2D Z2 `2×4→1×2` orbit-weight measure with `||S_B||≥2.468065434…>2.407≥||S_A||` (full-support `k=200` certificate; restricted-support `2.490598…>2.41`).
- **`NUMERICAL`:** exploratory random scans (`search_more.log`, `test_n1.py`), float spectra, `X_avg` block comparison.
- **`OPEN`:** actual 4D SU(2) Wilson (all H2/BL/X_avg/toron dynamics/mass gap/Clay); legal-torus and Wilson/plaquette-family domination `||S_B||≤||S_A||`; exact `X_avg` optimal-ε equality; exact `λ_min^⊥` at `m>0` on the 2D toy; nonperturbative toron fluctuations.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
