# report - Exact order-β¹² one-step coarse action, mixed-spin contribution, and connected two-plaquette obstruction

**Slot:** report (Campaign C08, Computation/Certification E1) · **Wave:** report
**Scope:** exact finite/formal-series computation for the 4D SU(2) Wilson one-step straight-path `b=2` block pushforward, plus inherited-constant and recoupling audits. **No actual-4D-SU(2) terminal landing, `(CF)_SN`, `(UCA*)`, mass-gap or Clay claim is made.**
**Labels (strict):** `PROVED` for finite exact arithmetic / analytic germs at `β=0`; `OPEN` for actual-Wilson statements; no a Clay-level result/a breakthrough claim.

---

## 0. Verdict at a glance

1. **New exact β¹² result (`PROVED`, analytic germs at β=0).** For the exact one-step `b=2` straight-path SU(2) block pushforward:
   \[
   a_1(\beta)=\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
     +\frac{13\beta^{10}}{138240}-\frac{34597\beta^{12}}{849346560}+O(\beta^{14}),
   \]
   \[
   a_2(\beta)=\frac{\beta^8}{110592}-\frac{\beta^{10}}{442368}
     +\frac{77\beta^{12}}{212336640}+O(\beta^{14}),
   \]
   \[
   E_{\rm bent}(\beta)=\frac{\beta^8}{32768}-\frac{7\beta^{10}}{1572864}
     +\frac{161\beta^{12}}{37748736}+O(\beta^{14}).
   \]
   Here `a_m=E_coarse[χ_m(W_P)]` and `E_bent=E_fine[χ_1(W_bent)]` for two adjacent orthogonal coarse plaquettes. All are exact fractions, certified by finite surface enumeration and exact SU(2) spin-network evaluation.

2. **NEW mixed-spin contribution at β¹⁰ and its correction (`PROVED`).** `a_1` at order `β¹⁰` is **not** purely all-fundamental: the 16 area-8 bumped supports each admit exactly one attached even-label face (the `n=2` cube-lid), with exact mixed amplitude `1/128`. Summing gives
   \[
   a_1^{\rm mixed}=96\,r_1^8 r_2=\frac{\beta^{10}}{16384}-\frac{19\beta^{12}}{786432}+O(\beta^{14}),
   \]
   so the pure all-fundamental β¹⁰ coefficient `73/2211840` is replaced by the true `13/138240 = 73/2211840 + 1/16384`. This settles the report Attack-2 question: mixed spins/degree-3 links appear already at order β¹⁰, not first at β¹².

3. **No mixed-spin correction for the bent loop or `a_2` through β¹² (`PROVED`).** For the bent 12-link boundary every locally admissible assignment of total order `≤12` has all faces `n=1` (38 area-12 surfaces, all degree-2). For `a_2`, the only support of order `≤12` satisfying the boundary/no-degree-1 constraints is the flat `2×2` block with all four faces `n=2`, giving exactly `a_2=3 r_2^4` through `β¹²` (no non-planar contribution at orders 10 or 12). This extends report's leading β⁸ statement.

4. **Connected two-plaquette residual (`PROVED` as formal series).** For any sum of single-coarse-plaquette potentials matched to `a_1`, the bent-loop prediction through order `β¹²` is `P_bent=a_1^2/2`, hence
   \[
   R:=E_{\rm bent}-\frac{a_1^2}{2}
     =\frac{3\beta^{10}}{524288}-\frac{7\beta^{12}}{4194304}+O(\beta^{14}).
   \]
   The β¹⁰ term reproduces report (`3/524288`); the β¹² coefficient is new (`-7/4194304`). The exact one-step coarse action is therefore not a sum of single-plaquette potentials through order `β¹²`; any `(CB1)` reference must carry genuine multi-plaquette terms at order `β¹⁰` and `β¹²`. Actual 4D SU(2) `(CB0)/(CB1)` remains `OPEN`.

5. **Audits (`PROVED` checks, 34 PASS / 0 FAIL).** Independently rechecked: report β⁸ mismatch `8/27`, `19/884736`; report bent β⁸/β¹⁰ coefficients and `3/524288`; cube amplitude `1/16`; report abstract support `-1/8`; Racah `6j` values `-1/3`, `1/6` and the 363-nonzero / 180-negative scan; rank-2 `X_T` vs `ψ_T` threshold rational certificate; literal `(UCA)` counterexample. No inherited constant changed.

---

## 1. Exact finite enumeration and spin-network evaluation

### 1.1 Objects and method (`PROVED`)
Fix `G=SU(2)`, fine `2×2` straight-path block map. For a coarse boundary loop `L` of length 8 (single coarse plaquette) or 12 (bent two-coarse-plaquette union), expand every fine plaquette weight in characters:
`w_β(U)=Σ_{n≥0} d_n c_n(β) χ_n(U)`, `d_n=n+1`, `r_n=c_n/c_0`; a face of label `n` carries relative weight `d_n r_n` of leading order `β^n`. The expectation of a coarse boundary character equals the exact fine spin-network sum over connected fine face assignments whose odd-label faces have mod-2 boundary equal to `L` (disconnected vacuum clusters factor and cancel).

An exact pure-stdlib evaluator was implemented for the general all-fundamental network at arbitrary even link degree `k=2,4,6`: at each link the Haar tensor is the orthogonal projector onto the `SU(2)`-invariant subspace of `(C²)^{⊗k}` (matching basis with exact Gram inverse); after contracting orientation epsilons the remaining corner graph is a union of cycles of `2×2` matrices `I,J` with exact rational trace. It was validated on the cube `1/16`, planar block with boundary `1/8`, and the abstract report support `-1/8` (the first two also agree with the older degree-2 loop evaluator).

### 1.2 Certified surface table (`PROVED`, exhaustive in a stable window)
Exhaustive backtracking in windows `(-2,4)×(-2,3)` and enlarged `(-3,5)×(-3,4)` gives identical supports; all are link-connected to the boundary.

| Boundary | area | supports | degree profile | exact Σ integrals |
|---|---:|---:|---|---:|
| single `L_8` | 4 | 1 | all deg 2 | `1/8` |
| single `L_8` | 8 | 16 | all deg 2 | `1/8` |
| single `L_8` | 10 | 40 | 16 deg2 (`1/32`); 24 one-deg4 (`3/16`) | `7/32` |
| single `L_8` | 12 | 308 | 300 deg2 (`75/512`); 8 one-deg4 (`1/256`) | `77/512` |
| bent `L_12` | 8 | 1 | all deg 2 | `1/128` |
| bent `L_12` | 10 | 3 | all deg 2 | `3/512` |
| bent `L_12` | 12 | 38 | all deg 2 | `19/1024` |

No supports occur at other areas `≤12`. The all-fundamental expectation in powers of `r_1` is therefore
`E_single^(fund)=2r_1^4+32r_1^8+224r_1^10+616r_1^12+O(r_1^14)`,
`E_bent^(fund)=2r_1^8+6r_1^10+76r_1^12+O(r_1^14)`.

### 1.3 Mixed-spin enumeration at order `≤12` (`PROVED`)
For odd face support `O` with `∂O=L`, write total order `=|O|+2K`; the possible sizes are `|O|∈{4,8,10,12}` (single) or `{8,10,12}` (bent). Exhaustive local-admissibility enumeration at every link (twice-spin coupling to spin 0, including boundary insertion) gives:
- single `|O|=10,12`: only all-`n=1`;
- single `|O|=4`: only all-`n=1` (no even-face patch of size `≤4` has all links covered);
- single `|O|=8`: each of the 16 bumped supports has exactly one valid attached even face (`n=2`, the cube lid), profile `((1)^8,2)` at order 10; all odd raises and higher even labels are inadmissible through order 12;
- bent `|O|=8,10,12`: only all-`n=1` assignments through order 12.

For each of the 16 mixed supports, letting `E` be the lid face,
`∫ χ_2(W_E) ∏_{O}χ_1 χ_1(W_boundary)`
`=∫ χ_1(W_E)^2 ∏_{O}χ_1 χ_1(W_boundary) − I(O) = 1/64 − 1/128 = 1/128`.
Multiplying by `(2r_1)^8(3r_2)` per support gives `16·256·3/128 = 96` times `r_1^8 r_2`.

For `a_2`, boundary label `m=2` is center-even, so the geometric support of faces of odd label must be closed; at order `≤12` the only admissible connected support is the planar `2×2` block with all face labels `2`; any label change is killed by degree-2 Schur orthogonality and any odd closed cube plus boundary-covering even faces exceeds order 12. Hence `a_2=3r_2^4+O(β^14)`.

---

## 2. Exact series and reference-action obstruction

Using exact `Fraction` Bessel ratios
`r_1=β/4−β³/96+β⁵/1536−β⁷/23040+13β⁹/4423680−11β¹¹/55050240+…`,
`r_2=β²/24−β⁴/384+β⁶/5760−13β⁸/1105920+11β¹⁰/13762560−647β¹²/11890851840+…`
gives the boxed coefficients in §0 and:
- `a_1` β¹⁰: all-fundamental `73/2211840` + mixed `1/16384` = `13/138240`;
- `a_1` β¹²: `-14077/849346560 - 19/786432 = -34597/849346560`;
- `E_bent` β¹²: `161/37748736`;
- `a_2` β¹²: `77/212336640`.

**Reference-class consequence (`PROVED` formal-series statement; actual Wilson `OPEN`).** Any sum of single-coarse-plaquette potentials that reproduces `a_1` has bent-loop prediction `a_1^2/2` through `β¹²`, because closed coarse clusters start at order `r_1^16`; the residual `R` above is nonzero at `β¹⁰` and `β¹²`. A single-`β_eff` Wilson reference already fails at `β⁸` (`a_2` ratio `8/27`, mismatch `19/884736`); a two-character single-plaquette reference can fit `a_1,a_2` freely but still cannot fit the bent two-plaquette loop without genuine multi-plaquette couplings.

---

## 3. Inherited-constant / recoupling audit

`src/certify.py` → `logs/certify.log`: **34 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic. It verifies:
1. all surface counts, degree splits, exact integrals, cube/planar/abstract spin-network values;
2. all 16 mixed-spin amplitudes and the `96` coefficient;
3. all β-series coefficients through β¹² and agreement of inherited earlier working reports values (`1/128, -1/768, 1/1536, 1/110592`, `1/32768, -7/1572864, 3/524288`);
4. Racah values `{1/2,1/2,1;1/2,3/2,1}=-1/3`, `{1/2,1/2,1;1/2,1/2,1}=1/6`, scan `(363,180)`;
5. rank-2 threshold certificate `2x−x²/(1−x/2)²>1/4097` at `x=1/8192`; `2/8192−1/4097=1/16781312`; `2x−3x²−1/4097=4093/274945015808`;
6. literal `(UCA)` counterexample `D=2.547285…>2/137`.

**Recoupling global sign / `(CF)_SN` / `(UCA*)` status:** unchanged `OPEN` for actual Wilson. The audit confirms sign-indefinite recoupling (`180/363` negative nonzero `6j`) and the abstract non-embeddable negative support `-1/8`; no negative lattice-embeddable support was found or claimed here. This slot supplies exact terminal-action obstructions, not a `(CF)_SN` or `(CB0)/(CB1)` proof.

---

## 4. Files and reproducibility

- `REPORT.md` - this report.
- `src/spinnet_surfaces.py` - degree-2 loop evaluator and surface enumerator (copied unmodified from earlier working reports with credit).
- `src/generic_fund.py` - new exact all-fundamental hypernetwork evaluator (degrees 2/4/6).
- `src/allfund_sums.py`, `src/mixed_candidates.py`, `src/mixed_amplitude.py`, `src/compute_series.py` - supporting enumeration/series drivers.
- `src/certify.py` → `logs/certify.log` - 34 PASS / 0 FAIL.
- `src/explore_w38_125.py`, `src/test_generic_fund.py` - exploration/validation.

Reproduce:
```sh
python3 src/certify.py
```

**Credits.** Internal inputs: report `TERMINAL_LANDING` (one-step block pushforward, exact degree-2 evaluator, β⁸ mismatch), report (β¹⁰ bent-loop coefficient and surface evaluator copy), report (Attack-2 questions and recoupling ledger), report (abstract `-1/8` support and seam tensor). All external credits inherited from earlier working reports (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Alpöge-Sussman cite-only unlicensed; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0 + Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0; `scottnarmstrong/balaban-lean` Apache-2.0; `hairer/humanise-yang-mills` CC-BY-4.0; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0; rStation/arhancanli/Yi Yu cite-only as appropriate; Smith Zenodo 24094979 CC-BY-4.0). No external material is copied here.

**Exact labels.** Surface enumeration, hypernetwork integrals, mixed-spin term, and β-series through β¹²: `PROVED` (finite exact arithmetic / formal germs at β=0). Obstruction to single-plaquette reference actions through β¹²: `PROVED` for that reference class. Actual 4D SU(2) Wilson `(CB0)/(CB1)`, `(CF)_SN`, `(UCA*)`, global recoupling positivity, mass gap and Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
