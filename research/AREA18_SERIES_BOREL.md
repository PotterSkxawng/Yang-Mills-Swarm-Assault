# report - Campaign C09 P1: exact area-18 enumeration, β¹⁸ coefficient, and Borel t=2 sign obstruction

**Labels (`PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`):** every `PROVED` item below is exact finite enumeration/algebra/formal-series or exact finite-dimensional geometry; none is an actual 4D SU(2) Wilson existence, mass-gap, legal-torus Borel, or H2 theorem. Actual-Wilson targets remain `OPEN`.

## 0. Verdict at a glance

1. **`PROVED` (exact symmetry-reduced enumeration): supports through area 18.** Connected 4D fine-plaquette 2-chains with mod-2 boundary equal to the straight `b=2` coarse-plaquette loop B0 on the bulk lattice have counts `1,16,96,308,3424,16568,101616` for areas `4,8,10,12,14,16,18` (total `122,029`), in `1,1,4,12,76,339,1764` orbits under the 64-element symmetry group G = D4(plane square) × signed permutations(transverse) of B0 (total `2,197` orbits). Area-18 orbits are `1,764`. The area≤16 support set equals report's independent `sup16.bin` exactly (`20,413/20,413`, 0 symmetric difference). The bulk `L=8` lattice is wrapping-free through area 18 since a wrapping plane-minus-block support has area `8²−4=60>18`.
2. **`PROVED` (exact amplitudes) + `COUNTEREXAMPLE`: area-18 all-fundamental amplitude sum and first negative supports.**
   Weighted exact amplitude sum at area 18:
   \[
   S_{18}=\frac{41081}{16384},\qquad
   \text{distribution: }73696\cdot\frac1{32768}+26880\cdot\frac1{131072}+880\cdot\frac1{16384}
   +32\cdot\frac1{524288}+128\cdot\Bigl(-\frac1{262144}\Bigr)=\frac{41081}{16384}.
   \]
   The 4 negative orbits (32 supports each; 128 supports total; reps 1766, 1853, 2102, 2103) were independently reproduced by report's quaternion S³-moment evaluator (`-1/262144` each). All four are nonorientable compact surfaces with boundary: `V=22, E=40, F=18, χ=V−E+F=0`, one 8-edge boundary component, nonorientable - i.e. lattice Möbius bands, with amplitude `−2^{V−E}=−2^{−18}=−1/262144`. **This is the first area (area 4-16 all amplitudes are positive) with negative connected support amplitudes**, refuting any claim that all connected support amplitudes are positive.
3. **`PROVED` (finite exhaustive patch census): no mixed-spin cost-18 terms; complete β¹⁸ coefficient.** Every cost-≤18 spin assignment on supports of area `A≤18` is classified by degree-2 patches: all faces in a patch share a spin label; boundary-connected patches are fixed at label 1; free patches are constrained at degree≥3 links by SU(2) fusion (even sum, max ≤ sum of the others). For cost `18` the allowed patch-cost increments `Δ=18−A` are `8,6,4,2,0` for `A=10,12,14,16,18`; the exhaustive census over all 433 orbit reps with `A≤16` gives **0** valid mixed-spin cost-18 assignments (the only cost-16 mixed families are recovered as `80` supports at area 10 and `24` at area 14, exactly earlier working reports). Hence the complete β¹⁸ coefficient is
   \[
   \boxed{\ E_{c1}(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\beta^{10}}{1105920}-\frac{165277\beta^{12}}{849346560}
   +\frac{1515833\beta^{14}}{11890851840}-\frac{3427667\beta^{16}}{11415217766400}
   -\frac{5694677477}{547930452787200}\beta^{18}+O(\beta^{20}).\ }
   \]
   Decomposition at β¹⁸: all-half-through-area-18 `−5675871557/547930452787200` plus known cost-16 mixed-spin subleading `−18805920/547930452787200` (area-18 all-half leading contributes `+41081/2^32`; see §2).
4. **`PROVED` (Borel algebra) + `COUNTEREXAMPLE` to sign-definite termwise noncancellation: t=2 branch through cost 18.** Using earlier working reports `E_lim := −π C_log = 2 A N_odd C ∏(n_f+1)` for `C·∏ρ_{n_f/2}`:
   - area-18 all-half: `E_lim/π = 2·18·2^18·S_18 = 23,662,656` (`C_log = −23,662,656/π`);
   - cumulative all-half through area 18: `32,012,944/π`; adding cost-16 mixed `11,520/π+10,752/π`: **cumulative through cost 18 `C_log = −32,035,216/π`**;
   - the 128 negative supports contribute `+4,608/π` against gross positive `23,667,264/π`, net `23,662,656/π`: every individual finite term still has its nearest Borel singularity exactly at `t=2`, but **sign-definiteness of leading log coefficients fails at area 18**. So no all-area noncancellation theorem can be proved by termwise positivity beyond cost 16; full resummed cancellation remains `OPEN`.
5. **`OPEN` - legal-torus `t=2` membership/atypical values, with sharp exact obstruction (carried/audited from earlier working reports/report).** Finite critical values of the complexified action are finite (regular function on affine variety constant on critical components), so membership is exact algebraic: `2∈V_crit(Λ)` plus atypical values at infinity and nonlinear convolution collisions. Known legal `L≥8` real channels miss 2 (`{0,π}` minimal nonzero action 12; constant abelian flux >19.4; 2D U(1) complete classification; nonlegal `(2,2,1,1)` action-2 saddle lifts to action 128). No new legal-torus exclusion or existence is proved here; the new area-18 sign-indefiniteness explicitly removes termwise sign positivity as a possible cancellation argument.
6. **`NUMERICAL` - updated KP single-polymer roots.** With the complete β¹⁸ term: Bessel-resummed cost≤18 root `1.209314632`; β-Taylor order-18 root `1.210663790` (compare report: Bessel≤16 `1.210644709`, Taylor16 `1.206712010`; the Taylor sequence oscillates). These are optimistic single-polymer scales, not convergence proofs; rigorous fine-animal majorant window is unchanged (`β≤0.018268…`).

---

## 1. Exact enumeration through area 18 (`PROVED`)

### 1.1 Symmetry-reduced boundary-XOR search

`src/enum_fast.c` implements boundary-XOR DFS with closed-bubble continuation (branch on the boundary link with fewest unused incident plaquettes; at boundary closure record if connected and seed every unused plaquette sharing a link with S). The visited set is keyed by the lexicographically minimal sorted transform under G (64 elements: D4 of the 2×2 coarse square about center (1,1) in the (0,1) plane, times signed permutations of transverse coordinates (2,3)). The search tree is G-invariant, so expanding one representative per orbit reaches every orbit of states/supports; `src/orbit_dump.c` expands recorded orbit representatives under G, deduplicates, and counts full supports.

Validation:
- `K=14`: orbit reps `94`; expansion reproduces report `sup14.bin` set-for-set (`3845/3845`, 0 differences).
- `K=16`: orbit reps `433` (`1,1,4,12,76,339`), node count `6,883,616`; `o16`/`supports18` area≤16 subset equals report `sup16.bin` exactly (`20,413/20,413`).
- `K=18`: nodes `68,584,544`, visited `67,971,826`, CPU time `187.65 s`, produces `2,197` orbit reps (`1,764` at area 18). Full expansion: `122,029` supports:
  | area | orbit reps | support count |
  |---:|---:|---:|
  | 4 | 1 | 1 |
  | 8 | 1 | 16 |
  | 10 | 4 | 96 |
  | 12 | 12 | 308 |
  | 14 | 76 | 3,424 |
  | 16 | 339 | 16,568 |
  | **18** | **1,764** | **101,616** |
  Total orbits `2,197`; total supports `122,029`. (report's two-seed area-16 count and structure audit are reproduced.)

### 1.2 Exact all-fundamental amplitudes and Möbius supports

`src/eval18.py` evaluates one representative per orbit with report's exact oriented-epsilon DSU evaluator (`src/exact_eval.py`), weights by orbit size from `src/orbit_dump.c`, and checks lower areas:
- area 4-16 sums reproduce `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096` and distributions of earlier working reports/report exactly;
- area 18 sum `41081/16384`, distribution as in §0.2;
- independent cross-evaluation of all four negative orbits with report `qmoment_eval.py` (S³ moments, no epsilon/Gram projector) gives `-1/262144` for all four (`logs/crosscheck_neg.log`); conversion uses the mod-8 `site*6+pi` convention and is sanity-checked on area4=`1/8`.
- Support face-link multiplicity profile at area 18: max face multiplicity 4; weighted counts `(max mult 2: 24016, 3: 38720, 4: 38880)`; degree profile includes non-manifold supports, but the negative ones are manifold (`8` links degree1 = boundary, `32` links degree2) and nonorientable. Area 18 is the first area with negative amplitudes (area 4-16 all positive), and the first with Möbius topology in our census.

## 2. Cost-18 spin classification and complete β¹⁸ coefficient (`PROVED`)

Spin expansion: `E_{c1}(β)=Σ_{connected S, ∂S=B0} Σ_{n_f≥1} A_S({n_f}) ∏_{f∈S} ρ_{n_f/2}`, `ρ_n=(n+1)I_{n+1}/I_1`, cost `Σ n_f`, leading power `β^{cost}`. Cost-18 terms require supports of area `A≤18`; at area 18 only all-half `n_f≡1` is possible. For `A<18`, `Δ=18−A>0` is spent on free patches: faces connected by degree-2 links have equal spin; a patch touching the boundary loop spin `1/2` is fixed to `n=1`; at a link with ≥3 incident faces, fusion to the trivial SU(2) rep requires even label sum and `2 max ≤ sum`.

`src/mixed18_census.py` computes patches by DSU over degree-2 links (including the boundary object), builds fusion constraints at all higher-degree links, and recursively enumerates all free-patch labels with `Σ size_p(n_p−1)=Δ`. Exhaustive result over all orbit reps `A=10,12,14,16` (and `A=4,8` have only fixed flat supports):
- no area-12 free patches; area-10 free supports are 3 reps (`80` supports) with one free size-6 patch (increments multiples of 6; only `n=2`, cost 16); area-14 has 21 reps with size-10 free patch (cost increment multiples of10) and 2 case-B reps (`24` supports) with free sizes `(1,5,5)` where degree-4 constraints force the size-1 label `n≤3` (odd; `n=3` is cost 16, `n=5` fails `2·5>1+1+1+5`); area-16 free patches have min size 6 > Δ=2 except fixed structures;
- **cost 18 (`Δ=8,6,4,2`) has 0 valid assignments**; cost-16 validation recovers exactly `80` case-A supports and `24` case-B supports.
Thus the β¹⁸ coefficient is complete as boxed in §0.3. Exact formal Fraction series (`src/series18.py`, `src/checks.py`): β⁴-β¹⁶ reproduce the corrected earlier working reports values; all-half β¹⁸ `−5675871557/547930452787200`; cost-16 mixed subleading at β¹⁸ `−18805920/547930452787200` (`−65/4076863488−37/2013265920`); full β¹⁸ `−5694677477/547930452787200`.

## 3. Borel singularities, t=2 coefficients, worldsheet cancellation (`PROVED` algebra + `OPEN`)

For every finite spin monomial, earlier working reports/report gives nearest Borel singularity exactly at `t=2`; integer-spin factors cancel only the leading log and retain a `(t−2)log` branch (`E_u(R_j)=−8j(j+1)/π`, `+3/π` for half-integer). Leading log coefficient `C_log=−(2/π)Σ_{j half-int} ∂_{R_j}Φ(1)`; for a monomial `C·∏ r_j^{m_j}`, `E_lim/π=2(∏(2j+1)^{m_j})Σ_{2j odd}m_j C`.

Exact new area-18 data:
- all-half term `S_18 ρ_{1/2}^{18} = S_18 2^{18}R^{18}`, `c_R=657296`, `E_lim/π=2·18·657296=23,662,656`;
- cumulative all-half areas 4-18: `16+512+13440+14784+637952+7683584+23662656=32,012,944`; adding mixed-16 `(11,520+10,752)` gives **`32,035,216/π`** (previous cost-16 cumulative `8,372,560/π`); no leading-log cancellation at the summed level;
- **new obstruction:** at area 18, 128 Möbius supports have amplitude `−1/262144`; their leading-log contribution is `+4,608/π` opposite to the positive supports' `+23,667,264/π`; net area-18 `23,662,656/π`. Hence individual term signs are no longer uniform (COUNTEREXAMPLE to “all-area positive-amplitude/sign-definite worldsheet terms”), while all terms still have radius exactly 2 and negative net cumulative log through cost 18.
- Nonlinear H2 operations (products/ratios/variances/log) can create further singularities by convolution; report's `4+(−2)=2` collision and zero-mode/log sectors remain. Full infinite-area/spin cancellation or persistence on the actual 4D legal-torus weak-coupling Borel transform is **`OPEN`**; the finite-support series cannot decide it (nonuniform all-spin sum at weak coupling, report O-C1).

Legal-torus `t=2` membership/atypical values: audited status unchanged from earlier working reports/report. `V_crit(Λ)={A_C(U):dA_C=0}` is finite (`PROVED` algebraic), so exact membership `2∈V_crit(Λ_L)` plus atypical values/pinches at infinity and H2-specific convolution/zero coincidences are the sharp targets. On legal `L≥8`: real `{0,π}` minimal nonzero action 12; constant abelian flux `>19.4`; complete 2D U(1) classification has no `A_2D=2/L²`; nonlegal `(2,2,1,1)` has explicit real action-2 critical point (inertia `33+/3−`, Hessian rank36/nullity12 gauge, minor `3^8/2^34`) whose legal lift has action `≥128`. Remaining: non-`{0,π}` real and genuinely complex critical values at `A_C=2`, atypical values at infinity, physical critical-set dimension/Stokes coefficient, and nonlinear analyticity near 2 - **all `OPEN`**. No new legal-torus exclusion or persistence is claimed.

## 4. KP roots and checks (`NUMERICAL` / exact)

Bessel-resummed cost≤18 `E_c1` root of `20eE=1`: `1.209314632`; β-Taylor order-18: `1.210663790`; values `E_c1(1)=7.54636213e−3`, `E_c1(2)=1.03737421` (Bessel, cost≤18). These are optimistic single-polymer scales, not convergence proofs; the rigorous fine-animal majorant window remains `β≤0.018268…` (report).
`src/checks.py` → `logs/checks.log`: **16 PASS / 0 FAIL**, exact Fraction/stdlib checks of orbit/support counts, amplitude sums/distribution, negative Möbius orbits, β⁴-β¹⁸ reproducibility, β¹⁸ decomposition, Borel `E_lim` values, sign split `23,667,264` vs `23,662,656` (difference `4,608`), no cost-18 mixed assignment, cost-16 census `80+24`, and KP roots.

## 5. Files / reproducibility

All under `the working archive` (pure Python stdlib + C99):
- `src/enum_fast.c` → `src/enum_orb18.c` (earlier slower full-canonical) → binary outputs `tables/enum18_reps.bin` (`/tmp/f18.bin`), `logs/enum18.log`;
- `src/orbit_dump.c` → `tables/rep_sizes18.txt`, `tables/supports18.bin`; `src/orbit_expand.py` (Python validation on K12/K14; exact match);
- `src/eval18.py` + `src/exact_eval.py` (copied read-only from report for self-contained rerun) → `tables/orbit_amps18.csv`, `logs/eval18.log`, `logs/eval18_run.log`;
- `src/crosscheck_neg.py` (read-only import of report `qmoment_eval.py`) → `logs/crosscheck_neg.log`;
- `src/analyze18.py` → structural/set-equality audit; `src/mixed18_census.py` → `logs/mixed18_census.log`;
- `src/series18.py` → `logs/series18.log`; `src/checks.py` → `logs/checks.log`;
- tables/logs as above.

## 6. Credit / scope

Internal credits: report (area-16 enumerator/evaluator and quaternion S³ evaluator), earlier working reports/report (area-16 supports, exact evaluators, β¹⁶ reconciliation), report (oriented-epsilon evaluator and area≤16 series), report (Borel coefficients/KP roots/β¹⁶), earlier working reports/report (hypergeometric Borel t=2 rules), earlier working reports/report (legal-torus saddles/exponent/collision status). No new external sources were used; no unlicensed material copied. No actual 4D SU(2) Wilson existence, mass gap, legal-torus Borel cancellation, `(H2)`, `(BL)`, or mass-gap routeI closure is proved. **Explicit labels:** area-18 enumeration/amplitude/β¹⁸/Borel finite-support results `PROVED`; Möbius negative-amplitude/sign-indefiniteness `PROVED` + `COUNTEREXAMPLE` to sign-definite amplitude claims; KP roots `NUMERICAL`; legal-torus t=2 membership/atypical values and full 4D Borel worldsheet cancellation `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
