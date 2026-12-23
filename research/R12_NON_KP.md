# report - R12 non-KP polymer frontier (B3 breach-constructive/adversarial)

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Opening 11:** R12 non-KP polymer frontier

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **Exact 78-neighbour cube compatibility polynomial independently re-derived (`PROVED`).** Unit cube in `Z^4`: **78** link-sharing cube neighbours (**18** share 4 links = a face square, **60** share 1 link); induced neighbour graph: **1062** edges, degree histogram `{22:12, 24:48, 34:6, 42:12}`, 4 stabiliser orbits of sizes `[48,12,12,6]`. Exact independence polynomial
   `1+78w+1941w²+19624w³+88479w⁴+183258w⁵+170107w⁶+62136w⁷+7332w⁸` (`532,956` independent sets) and the exact 4-orbit / bivariate compatibility polynomials are saved and verified. See §1.
2. **New rigorous Shearer/neighbourhood refinement (`PROVED`, exact rational arithmetic): `β_FP ∈ [1.454086144, 1.454086144]`.** The Fernández-Procacci zero-free criterion applied with the **exact** neighbourhood independence polynomial `I_H` gives `R_FP = max_{μ>0} μ/(μ+I_H(μ)) = 0.005674545247...` at `μ* = 0.018948699847...` (the positive root of `μ I_H'(μ)=I_H(μ)`). This is `1.19543×` Shearer's degree-only radius `77^77/78^78 = 0.004746864429...` and raises the cube-surface KP ceiling from `1.402595540` to **`1.454086144`**. At `β_W=2.2`, `w_cube(2.2)/R_FP = 7.0782`; the local polynomial's nearest zero `0.024190252` is still below `w_cube(2.2)=0.040165820` by factor `1.6604`. See §2.
3. **Corrected support census at area 11 and corrected `(G2-rest)` ledger (`PROVED` combinatorics + exact intervals; overall conditional).** The report pruning bug/report mod-2 restriction missed **30 translation classes** of closed 11-plaquette supports (profile `(16 links degree 2, 4 links degree 3)`, degree-2 components `(5,5,1)`; 26 classes up to full point symmetry, reconciling report): through a fixed plaquette orientation `55`, through a fixed link **150**. Their admissible sheetings with `F≤16` are exactly `(k_A,k_B,k_C)=(1,1,2)` at `F=12` and `(2,1,1),(1,2,1)` at `F=16` (two further integer solutions `(1,1,4),(1,1,6)` fail admissibility `max k ≤ sum others`). They yield `4800` sheet structures at `F=12` and `39,321,600` at `F=16` through a fixed link, a rigorous missing contribution `≤4.651×10^-6` to `R_non` at the report `β_W=0.539` certificate (`≤4.452×10^-6` at `0.54`). See §3.
4. **Push beyond 0.539 and ceiling analysis (`PROVED-CONDITIONAL` on v4 tree identities + a repaired Lemma-3 multi-sheet entropy bound + completeness of `F≤16` beyond n=11).** Including the missing n=11 term, the report hybrid profile still passes at `β_W=0.539` with margin `4.24703×10^-4` (vs `4.29354×10^-4` uncorrected) and at `β_W=267/500=0.534` with margin `4.69102×10^-4`. A new exact rational certificate passes at **`β_W=27/50=0.540`**, `F_s=7/500`, `q_s=2001/2000`: total `0.013991214305 < 0.014`, margin `8.785695×10^-6`, exact first `T_0=24685`, gap `≥log(63/32)/T_0`. See §4.
5. **Local ceiling and what a repair would need.** The exact arithmetic ceiling at the first-strip endpoint `β_0=600203/1000000` still rules out the `q_s>1, F_s∈(0,1)` hybrid functional with the 5-choice tail (`R_tail=(12/5)(5x)^18/(1-5x)`): `R_tail>F_s` in both `F_s` branches (`PROVED` arithmetic; ceiling of that functional `≈0.5403`, `NUMERICAL`). However the Lemma-3 count behind that tail is **refuted** for multi-sheet components (`COUNTEREXAMPLE`, report: face-count `49,152>9,375` at 6 faces; sheet-count `15,045,919,506,432>3·5^{17}=2,288,818,359,375` at `F=18`). Thus the ceiling is for the *functional family*, not a no-go theorem. Optimistically (tail only, `q_s→1`, ignoring low terms), a valid all-order tail of the form `(12/5)(μ x)^18/(1−μx)` would allow `β_0` whenever `μ≲4.5336` (`NUMERICAL`); the observed growth is `μ≈2.43` (`QUOTE`/`NUMERICAL`), while the unproved 5-choice bound is `μ=5`. See §4.

**Bottom line:** two new exact, checkable results (`β_FP=1.454086144` zero-free ceiling; corrected n=11 missing-support census and contribution) and an exact `0.540` corrected rational certificate; a full repair of the multi-sheet entropy tail and an exhaustive corrected support search through area 14-16 remain `OPEN`. No actual-Wilson mass gap or continuum claim; all β windows are fixed-coupling method/certificate statements.

---

## 1. Exact 78-neighbour compatibility graph and polynomial (`PROVED`)

Code: `src/cube_graph.py` → `logs/cube_graph.log`, `tables/cube_poly.json`; aggregation `src/compat_poly.py` → `logs/compat_poly.log`, `tables/compat_bivariate.json`.

- Central cube `C0 = (axis 3, base (0,0,0,0))` spans axes 0,1,2 at `x3=0`; 12 links (4 per spanned direction). Each link lies in `12` unit cubes (`3` choices of cube axis × `2²` placements in the remaining two coordinates). Collecting cubes through the 12 links of `C0` and keeping those whose link set intersects `links(C0)` gives **78** distinct neighbours.
- Shared-link histogram `{1: 60, 4: 18}`; incidence check `12×11=132=18×4+60`. Induced adjacency by nonempty shared-link intersection: **1062** edges; degrees `{24:48, 42:12, 22:12, 34:6}`.
- Stabiliser of `C0` in the 4D lattice group (axis permutations fixing axis 3 and 4 coordinate sign flips, recentred by translation): order `96`; orbits on the 78 neighbours have sizes `[48,12,12,6]` (H-degrees `24,42,22,34`; shared links `1,4,1,4` respectively). Reversal of an ordered adjacent pair preserves orbit type for all 78 neighbours (checked over all 384 signed coordinate permutations).
- Independent sets enumerated exhaustively (`532,956`) with exact 4-orbit count vectors; univariate coefficients:
  `[1, 78, 1941, 19624, 88479, 183258, 170107, 62136, 7332]` (matches report independently).
- The 4-variable orbit independence polynomial has **130** monomials (`tables/cube_poly.json`). Orbit transitivity gives exactly `P_t(a) = I_H(a) − (a_t/|O_t|) ∂_{a_t} I_H(a)`, the independence polynomial after deleting one vertex of orbit `t` (used in our diagnostic continuation `src/tree_cont.py`; not used for the rigorous FP bound).
- **Bivariate compatibility polynomial** `P(x,y)` by shared-link class (`x` = one-link neighbours, 60; `y` = face-sharing neighbours, 18), exact terms `(i,j,coeff)`:
  `(0,0,1),(0,1,18),(1,0,60),(0,2,27),(1,1,624),(2,0,1290),(1,2,300),(2,1,6864),(3,0,12460),(2,2,1458),(3,1,30144),(4,0,56877),(3,2,3468),(4,1,57294),(5,0,122496),(4,2,3339),(5,1,44592),(6,0,122176),(6,1,10368),(7,0,51768),(8,0,7332)`; total `532,956`; max `j=2` (at most two face-sharing neighbours in an independent set), `max i=8` (`α(H)=8`).
- `NUMERICAL` check (quoted from report, polynomial here reproduced exactly): nearest zero modulus of the degree-8 univariate polynomial is `0.024190252...`, all eight roots numerically real negative; at `β_W=2.2`, `w_cube=4u^6=0.040165819655`, ratio `w_cube/0.024190252=1.6604`.

---

## 2. Shearer / neighbourhood-independence bound (`PROVED`)

External input: P. M. S. Fialho and A. Procacci, *On the independent set polynomial of graphs and claw-free graphs*, arXiv:2505.22766v2 (13 Aug 2025), **CC-BY-4.0**; Theorem 1.1 and Corollary 2.1. We use only the stated criterion (no file copied): for every graph `G` and every positive activity vector `μ`, the independence polynomial `Z_G(z)` is non-zero on the polydisk `|z_v| ≤ μ_v/(μ_v+φ_v(μ))`, where `φ_v(μ)=Σ_{S⊂Γ_G(v), S indep} ∏_{v'∈S} μ_{v'}`. On the infinite 4D cube-link-sharing gas every vertex has the same neighbourhood `H` (the 78-vertex graph of §1), and on any finite 4D torus of side `≥3` each cube has exactly the same 78 neighbours; with uniform `μ` this yields the rigorous zero-free disk `|z| ≤ μ/(μ+I_H(μ))`. (The finite-torus boundary? Torus side ≥3 is periodic, no boundary; for open boxes φ_v≤I_H so the bound is also valid uniformly.)

Code: `src/fp_bound.py` → `logs/fp_bound.log`, `tables/fp_bound.json`.

- `I_H(μ)=Σ_{k=0}^8 c_k μ^k`, `c=[1,78,1941,19624,88479,183258,170107,62136,7332]`.
- Exact rational bisection on `Q(μ)=μ I_H'(μ)−I_H(μ)` over `[1/1000,1/10]` (120 steps; `Q<0` at left, `Q>0` at right), `μ* = 0.018948699847377...`.
- `R_FP = μ*/(μ*+I_H(μ*)) = 0.005674545247...` (exact rational enclosure `Rmid ± 10^-30` using interval width after 120 bisections).
- Exact Bessel enclosures `I_n(x)=Σ (x/2)^{n+2m}/(m!(m+n)!)` with positive geometric tail (`M=20`); exact rational sign brackets for `4u(β)^6 = R_FP`, `4u(β)^6 = r_S,` and `78e·4u(β)^6=1` over `[1,2]` (34 bisections each):

| criterion | zero-free activity radius | certified `β_W` bracket |
|---|---:|---:|
| KP degree: `78 e w_cube ≤1` | `1/(78e)=0.0047158...` | `[1.402595540, 1.402595540]` |
| Shearer degree: `r_S=77^77/78^78` | `0.004746864429318` | `[1.404348147, 1.404348147]` |
| **neighbourhood FP: `R_FP`** | **`0.005674545247`** | **`[1.454086144, 1.454086144]`** |

- Ratios: `R_FP/r_S=1.195430`; β improvement `+0.051490` vs KP, `+0.049738` vs degree-Shearer.
- At `β_W=2.2`: `w_cube(2.2) ∈ [0.040165819655, 0.040165819655]`; `w_cube/R_FP=7.0782`; `78e w_cube=8.516197>1`. The FP ceiling is still a **method ceiling** (zero-free criterion for the local hard-core/KP class), not a bound or no-go for arbitrary overlap-aware/lattice-specific/non-KP methods. It confirms quantitatively that using the exact 78-neighbour compatibility polynomial improves the degree-only ceiling only by `≈0.05` in β, far from `2.2`.

**Adversarial note (`OPEN`).** A naive 4-type Bethe/neighbourhood fixed-point branch point (`src/tree_cont.py`; `λ*=0.004026407283 < r_S`) is **not** a valid zero-free bound for `G` and is not used; it treats children as interacting via `H` at every vertex, which is not a tree/SAW recursion. Only the FP theorem in §2 is used.

---

## 3. Corrected support search through area 11 (and 14-16 status) (`PROVED` / `OPEN`)

### 3.1 Missing n=11 closed supports (`PROVED` exact enumeration)

- report found the report search prune unsound (`n+1+ceil(e/4)>N`); report's mod-2/cube-filling enumeration excludes supports with odd-degree links. n=11 closed supports have link-degree profile `(16 links degree 2, 4 links degree 3)` and degree-2 connected plaquette components of sizes `(5,5,1)`; every class contains the root plaquette orientation `(0,1)` in the 17 translation classes of `the working archive`; rotation closure (`24` coordinate permutations, translation canonicalisation) gives **30 translation classes** and orientation sums:
  - through fixed plaquette orientation `(0,1)`: **55** supports;
  - through fixed link direction 0: **150** supports (sum `L_0` over the 30 classes).
  (For comparison, same closure recovers n=6: 4 translation classes, through-plaquette 4, through-link 12; n=10: 36 classes, through-plaquette 60, through-link 180, matching earlier working reports tables. The 30 translation classes map to the 26 classes of report's cube/box-superset search once full point symmetry including reflections is quotiented; both counts are consistent.)
- Admissible sheet numbers `k=(k_A,k_B,k_C)` on components sizes `(5,5,1)` require parity `k_A+k_B+k_C` even at each degree-3 link and admissibility `max(k_A,k_B,k_C) ≤ sum of the other two` (from the occurrence matching at a degree-3 link). With `F=5k_A+5k_B+k_C ≤16` the solutions are exactly:
  - `(1,1,2)`: `F=12`;
  - `(2,1,1)` and `(1,2,1)`: `F=16`.
  (`(1,1,4)` and `(1,1,6)` solve parity but violate `4≤1+1` / `6≤1+1`; `F=14` has no admissible solution.)
- Counting admissible structures on each support: at degree-2 links admissibility forces equal sheet numbers and gives `2!` matchings for a `(2,2)` link; at degree-3 links `(1,1,2)` gives `2` matchings, `(2,1,1)` gives `2`; monodromies give `2!` for each `k=2` plaquette (`2` for singleton at F12; `2^5=32` for 5-plaquette block at F16). Exact totals (verified uniform across all 30 classes):
  - F=12: `32` sheet structures per support; through fixed link `Σ L0(S)·32 = 150×32 = 4800`;
  - F=16: `2×131072 = 262144` sheet structures per support; through fixed link `39,321,600`.
- Using the universal component bound `w_0(K) qeff^n Ψ^{|L|} ≤ 4x^F` (report Lemma 1; exact, valid per component), the missing contribution to `R_non` is bounded by
  `4x^12·4800 + 4x^16·39,321,600`
  = `4.6513×10^-6` at the report `β_W=0.539` certificate (`x=0.140278874473`), `4.6408×10^-6` at `β_W=0.534`, `4.4521×10^-6` at `β_W=0.54`. This is a new rigorous upper bound for the previously missing non-modular sector; actual v4 weights are much smaller.

### 3.2 Area 14-16 corrected search (`OPEN`, partial)

- Exhaustive corrected closed-support BFS through n≤16 did not complete: even with the valid prune, n=12 state expansion did not terminate in 25 s (n=7 has 14,820 translation states; n=8+ grows); continuing past closed states is needed to include composite supports (e.g. two cubes sharing only a link, n=12, contains closed cube sub-supports). A full corrected search must also cover non-mod-2/non-embedded supports at n=12-16 (e.g. n=11 + plaquette attachments) and recertify the `(FC≤16)` ledger of report.
- What is proved here: the n=11 missing sector and its exact F≤16 contribution; report's mod-2 table for n≤16 is quoted (`QUOTE` with its own 5-cube-filling caveat and missing non-mod-2 sector). We do **not** claim full completeness through 16; the new `0.54` certificate is correspondingly conditional on no further missing `F≤16` terms above its `8.8×10^-6` margin (whereas 0.539/0.534 margins `≈4.2-4.7×10^-4` are robust to ~90× the n=11 bound).

---

## 4. `(G2-rest)` frontier, push to 0.540, and local ceiling

### 4.1 Multi-sheet Lemma 3 remains refuted (`COUNTEREXAMPLE`, verified arithmetic)

report's counterexamples to report Lemma 3 (`#components through a link ≤3·5^{F−1}`):
- **Face count `F_K=6`:** doubled unit cube (all six plaquettes `k=2`, transposition monodromy): `12·2^{12}=49,152 > 3·5^5=9,375` (through a fixed link; `F=Σk_p=12`).
- **Sheet count `F=18`:** unit cube with `k=3` on every face, one transposition face + five 3-cycles: `12·(6·3·2^5)·6^{12}=15,045,919,506,432 > 3·5^{17}=2,288,818,359,375` (ratio `6.574`).
Both counts are exact integer arithmetic; the multi-sheet sector is not covered by a `3·5^{F-1}` bound. The single-sheet square-map exploration bound is not refuted by these examples. All earlier working reports/report entropy certificates inherit a **`PROOF SKETCH WITH GAPS`** label until a weighted multi-sheet entropy bound is supplied.

### 4.2 Corrected exact certificate at `β_W=27/50=0.540` (`PROVED-CONDITIONAL`)

Code: `src/push540.py` (fast float scan + exact report `Fraction` Bessel/power checks) → `logs/push540.log`; correction ledger `src/n11_contrib.py` → `logs/n11_contrib.log`.

| `β_W` | `F_s` | `q_s` | old total | missing n=11 bound | corrected total | margin | exact `T_0` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| `1/2=.5` | `1/50` | `101/100` | 0.005735019 | 2.253×10^-6 | 0.005737272 | 1.42627×10^-2 | (large) |
| `267/500=.534` | `61/4000` | `101/100` | 0.014776257 | 4.641×10^-6 | 0.014780898 | **4.69102×10^-4** | 911 |
| `539/1000=.539` | `61/4000` | `1001/1000` | 0.014820646 | 4.651×10^-6 | 0.014825297 | **4.24703×10^-4** | 11613 |
| **`27/50=.540`** | **`7/500`** | **`2001/2000`** | 0.013986762 | 4.452×10^-6 | 0.013991214 | **8.785695×10^-6** | **24685** |

- All rows: `x=0.139871238...` at 0.54; exact `Fraction` check `total ≤ F_s`, `5x<1`, `μx<1`; wrapping `128F_s T^4 4097 ≤ q_s^{4T}` holds at `T_0` and fails at `T_0−1`.
- The `0.540` row is a genuine improvement in rational certificate over report's best `0.539` (same profile, corrected missing term included); its margin is small (`8.8×10^-6`) and its validity is conditional on (i) quoted v4 tree identities/Lemma 117 constants, (ii) a valid repaired multi-sheet tail starting at `F≥18` (`Lemma 3` gap), (iii) completeness of `F≤16` support terms beyond our n=11 correction. It is **not** an unconditional `(M°)` or Wilson mass-gap theorem.
- `0.539` and `0.534` remain valid-corrected with wide margins (`>4×10^-4`) under the same conditional inputs.

### 4.3 Ceiling at `β_0=0.600203` and growth-rate threshold (`PROVED` arithmetic / `NUMERICAL`)

- For the hybrid sufficient-bound functional evaluated with the 5-choice tail `R_tail=(12/5)(5x)^18/(1−5x)`, the report exact proof at `β_0=600203/1000000` remains valid (`u_0≥0.147847987291...`): for `F_s≤c` or `F_s≥c`, `R_tail>F_s` in both branches, so no `(F_s,q_s>1)` satisfies the functional (`PROVED` arithmetic; the proof uses only monotonicity of the functional, not its validity as an upper bound on true `R_G2`). Numerical profile maximum `≈0.540299` as `q_s→1^+` (`NUMERICAL`, report/reproduced).
- **Conditional repair threshold (`NUMERICAL`):** if a valid all-order bound has the same form with rate `μ` in place of 5, `R_tail(μ)=(12/5)(μ x)^18/(1−μx)`, then an optimistic necessary check at `β_0` (tail only, `q_s→1`, ignoring positive `S_emb`) is feasible up to **`μ_crit≈4.5336`**; e.g. optimistic margin `F_s−R_tail` at `μ=4` is `+0.0365`, at `μ=4.5` `+0.00220`, at `μ=5` `−0.0404`. The observed non-embedded growth rate is `μ≈2.43` (`QUOTE`/`NUMERICAL` report), so a valid proof of a growth bound `μ≤4.53` (or better, directly `μ≈2.43`) would carry the certificate past `0.600203` (**no claim it reaches crossover `2.2`**). Proving such a weighted multi-sheet entropy bound remains `OPEN`.
- This is a local/functional ceiling, not a no-continuation theorem for arbitrary non-KP/signed/block methods; the exact ceiling at `0.600203` for the valid repaired problem is `OPEN`.

---

## 5. External comparison (from report, `FACT`/`ASSESSMENT`)

- `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0): Lean 4 machine-checked Wilson area law/exponential clustering at strong coupling, condition `4n|β_W|<1`; a strong-coupling formalization template, no weak-coupling constants relevant to our FP/KP ceilings or `(G2-rest)` (`FACT` from report survey; no files used).
- Random-cluster/loop-gas/Higman: report finding: no Yang-Mills paper by/using Higman; random-cluster/Potts-gauge works are statistical-mechanics analogies only. No new input (`FACT`/`ASSESSMENT`).
- Shoal/an external public claim/Alpöge-Sussman/other external credits in `the working archive` §7 remain as recorded there; none changes the fixed-coupling ceilings here.
- **External theorem credit:** P. M. S. Fialho, A. Procacci, arXiv:2505.22766v2 (CC-BY-4.0), Theorem 1.1 / Corollary 2.1.

---

## 6. Files and reproduction

All under `[redacted]/yang-mills/the working archive`:

- `src/cube_graph.py` → `logs/cube_graph.log`, `tables/cube_poly.json` (78-neighbour graph, orbits, 4-var polynomial).
- `src/compat_poly.py` → `logs/compat_poly.log`, `tables/compat_bivariate.json` (bivariate shared-link polynomial).
- `src/fp_bound.py` → `logs/fp_bound.log`, `tables/fp_bound.json` (exact FP radius, Shearer radius, β brackets).
- `src/tree_cont.py`, `src/tree_threshold.py` → `logs/tree_cont.log`, `logs/tree_threshold.log` (diagnostic non-rigorous Bethe continuation only; not used in claims).
- `src/n11_full.py`, `src/n11_counts.py`, `src/n11_inspect.py` → `logs/n11_full.log`, `logs/n11_counts.log` (n=11 translation/rotation census; n=6/10 cross-checks).
- `src/n11_contrib.py` → `logs/n11_contrib.log` (admissible sheet structures and missing contribution to `R_non`).
- `src/push540.py` → `logs/push540.log` (float scan + exact `β=0.54` certificate and `μ_crit`).
- `src/push5395.py`, `src/search_test.py` (exploratory; incomplete/timeout only; not used for claims).

Reproduce: `python3 src/cube_graph.py && python3 src/compat_poly.py && python3 src/fp_bound.py && python3 src/n11_full.py && python3 src/n11_contrib.py` (~1-2 min, stdlib only). `python3 src/push540.py` (~1 min).

## 7. Blockers / OPEN

1. **Lemma 3 multi-sheet entropy bound:** refuted at `F_K=6`/`F=18`; no valid all-order weighted multi-sheet tail proved here. Needed to turn the corrected `0.54`/`0.539` certificates into `PROVED-CONDITIONAL` without a Lemma-3 assumption.
2. **Corrected exhaustive support search through area 14-16:** not completed; non-mod-2 supports at n=12-16 and 6+-cube fillings are `OPEN`; `(FC≤16)` ledger is incomplete even after adding n=11.
3. **True `(G2-rest)` beyond 0.600203 / crossover 2.2:** not reached; only a functional ceiling at 0.600203 (`PROVED` arithmetic) and `μ_crit≈4.5336` (`NUMERICAL`).
4. **Actual-Wilson mass gap:** none claimed; FP/KP ceilings are local hard-core method ceilings; all strong-coupling windows fixed coupling.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
