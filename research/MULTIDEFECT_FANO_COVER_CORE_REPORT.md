# Machine-checked multi-defect fractional Fano cover core: 64-vertex catalogue, sharp cover inequality, 875x non-uniform gain, kernel identities, and S3/S2 slices

## Integrator card

- **Exact claims / labels.**
  1. **PROVED / CERTIFIED (Lean 4 kernel, 46 theorems + 43 definitions = 89 declarations, `import Init` only, no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`).** `MultidefectCore.lean` + generated `Data.lean` machine-check the strongest earlier report multi-defect finite rational/algebraic core:
     - **Complete 64-vertex catalogue checks:** `catalogue_length : catalogue8.length = 64`, `catalogue_nodup`, `catalogue_all_isCover` (every one of the 64 scaled-by-8 weight vectors is length 7, entries in `{0,1/4,1/2}`, and satisfies all 7 fractional Fano cover inequalities `sum_{k: e.k=1} w_k >= 1/2`); `catalogue_sum_histogram` (`sum 7:1` uniform, `sum 8:7` four-caps, `sum 10:28` line-plus-point, `sum 12:28` bases, in eighths); `catalogue_support_histogram` (`support 7:1, 4:35, 3:28`); `catalogue_orbit_sizes : orbitLists8.map List.length = [1, 7, 28, 28]`; `catalogueOrbitCheck_true` (four explicit orbit lists are disjoint, cover all 64 catalogue vectors, and every entry belongs to the catalogue).
     - **Exact cover inequality for every catalogue cover:** `catalogue_cover_bound` / `cover_bound`: for every `w ∈ catalogue8` and every nonnegative sector function `p` (all `p_e >= 0`), `p_flux p <= sum_k w_k d_k(p)` in exact `Rat` arithmetic, via exact weak duality (`cover_dual_of_isCover`, `dualLHS_eq_coverLHS8_div4`, double-sum swap).
     - **Exact non-uniform gain and threshold separation:** `gainMinCheck_true` (all 64 covers have integer score `scoreGain8 w >= 8` on `eps = (1000,1,1,1,1,1,1)*1e-5`); `gain_min_attained_cap` (`score cap4 eps = 1/100000`, attained by cap `[0,0,0,2,2,2,2]`); `uniform_rule_value` (`(7/8)*(1/100) = 7/800`); `gain_ratio_875` (`(7/800)/(1/100000) = 875`); `nonuniform_gain_threshold_separation`: with rational surrogate `delta_q = 122077763383771/10^18`, `(1+delta_q)*(1/100000) <= delta_q` while `not ((1+delta_q)*(7/800) <= delta_q)`; also `surrogate_multidefect_certifies`, `surrogate_uniform_rule_fails`, and the division-free scalar criterion `frontier_threshold`.
     - **Sharpness boundary and kernel identities (symbolic, exact `Rat`):** `boundary_Z_identity` (`p_flux=(delta-A)/(1+delta)` and `Z=(1+A)/(1-p_flux)` with nonzero denominators imply `Z=1+delta`); `kernelKappa_row_sum` (every row of the group-circulant kernel `K_{xy}=kappa(x xor y)` sums to 1); `kernelKappa_trace` (`8*kappa(0)=1/p0`); `kernelKappa_ratio` (`kappa(k)/kappa(0) = 1-d_k(p)` for every nonzero twist `k`).
     - **Shape-saturated S3 and S2 slices:** `s3Check_true` (5 distinct feasible symmetric cover vertices with scaled sums `12:1, 10:1, 8:2, 7:1`); `s2Check_true` (14 distinct feasible vertices with scaled sums `12:4, 10:4, 8:5, 7:1`); `s3ProfileOk_true` (over 7 nonempty cubic orbit-unions: 2 blind, finite values `3/2:1, 1:2, 5/4:1, 7/8:1`); `s2ProfileOk_true` (over 31 nonempty rectangular orbit-unions: 11 blind, finite values `3/2:4, 5/4:4, 1:11, 7/8:1`, i.e. 20 finite + 11 blind); named `s3_K_all`, `s2_K_pairs` (five minimal bounded rectangular pairs `{1,2}:3/2, {1,3}:3/2, {2,3}:1, {2,5}:3/2, {3,5}:3/2`).
  2. **PROVED (per-declaration axiom / banned-token audit).** `AxiomAudit.lean` prints `#print axioms` for all **89/89** declarations: **11 axiom-free, 78 on subsets of `{propext, Classical.choice, Quot.sound}`, 0 non-standard axioms, 0 `sorryAx`, 0 `native_decide`/compiler-trust axioms**. Comment/string-aware scan of all Lean source: 0 code-level `sorry`, `admit`, `axiom` declarations, `native_decide`, `unsafe`, `opaque`, `partial`, `implemented_by`, `extern`. Compile exit 0. Three Lean corruption controls (catalogue length `64->65`, gain ratio `875->876`, rectangular pair `kS2 3: 12->13`) all fail kernel compilation (exit 1), proving non-vacuity.
  3. **CERTIFIED (exact Python `Fraction` certificate, 29 PASS / 0 FAIL).** `cert.py` independently regenerates and validates the catalogue, GL(3,2) orbits, cover inequalities, 18 exact non-uniform primal=dual tests on all 9 subset orbits, all 6 spanning-orbit sharp boundary and just-outside positive kernels at `delta_q`, S3/S2 profiles, five rectangular pairs, and 4 corruption controls. Boundary witnesses: `p_flux = B_q = (delta_q-A_q)/(1+delta_q)`, `A_q=delta_q/3`, `z=A_q`, `Z=1+delta_q` exactly, all 64 kernel entries positive with minimum >= 0.124989..., twist ratios `1-d_k`, `d_k<=eps*_k`; scaling by `1001/1000` gives `Z>1+delta_q` with `d_k<=eps_out_k`.
  4. **ERRATUM (supporting C23-L6/C23-L3, line-locked).** The earlier report seed report (`:94-98`) prints the cubic S3 coefficient matrix as `[[1/3,2/3,1],[2/3,2/3,0],[1,0,1]]` with constraint `C^T y >= 1`, but its own formula `C[i][j]=2 N_{ji}/(|K_j||O_i|)` gives `N_{11}=3, N_{12}=6` and actual matrix `[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]` (the printed table omits a factor 2; retaining it requires RHS `>=1/2`). Explicit counterexample to printed matrix + RHS 1: the listed vertex `(0,3/4,1/2)` has row 2 value `1/2 < 1`. S2 matrix at `:102-109` is correct; the 5 S3 vertices, profiles and conclusions survive unchanged under the actual matrix.
- **Scope:** exact finite-N centre-graded `Z_2^3` algebra and finite rational arithmetic only. No actual 4D SU(2) Wilson value, principal-box bound, continuum theorem, mass gap, or Clay statement is proved or implied; all actual-Wilson items remain **OPEN**.
- **Constants:** `c=1/8192`; rational surrogate `delta_q=122077763383771/10^18`, `A_q=delta_q/3`, `B_q=2 delta_q/(3(1+delta_q))`; multi-defect value `tau=1/100000`; uniform all-7 rule `7/800`; ratio `875`; catalogue weights scaled by 8: uniform sum 7, cap sum 8, line-plus-point sum 10, basis sum 12; S3 vertices 5 (sums 12,10,8,8,7 scaled); S2 vertices 14 (sums 12x4,10x4,8x5,7); S3 profile `3/2:1,1:2,5/4:1,7/8:1 + 2 blind`; S2 profile `3/2:4,5/4:4,1:11,7/8:1 + 11 blind (20+11=31)`; minimum witness kernel entry `0.124989827...`.
- **Files:** `MultidefectCore.lean` (46 thm + 43 def = 89 declarations), `Data.lean` (generated data), `AxiomAudit.lean`, `axioms.log`, `gen_data.py`, `gen_audit.py`, `cert.py`, `cert.log`, `audit.py`, `audit.log`, `audit_summary.json`, `corrupt_test.py`, `corrupt.log`, `logs/lean_data.log`, `logs/lean_core.log`, `logs/gen_data.log`, `run_all.sh`, `run_all.status`, `CLAIM.md`, `REPORT.md`. Public destination: `research/MULTIDEFECT_KERNEL_CORE/`.
- **One-line public summary:** A fresh Init-only Lean 4 module kernel-checks the earlier report finite multi-defect Fano cover core (64-vertex catalogue, cover inequality for every cover, 875x non-uniform gain, boundary and group-circulant kernel identities, S3/S2 slice profiles) with 89/89 axiom-audited declarations, standard axioms only, exact rational witness certificates, and a flagged factor-2 erratum in the printed S3 matrix.
- **Opening exploited:** the earlier report report's multi-defect sharp frontier (Theorems 1-2, complete 64-vertex catalogue, 875x gain, sharp witnesses, S3/S2 slices) had no Lean formalization after the earlier working reports waves; the earlier report Lean replay covered earlier report, earlier report, earlier report, earlier report and earlier report but not the earlier report multi-defect catalogue/frontier. This package attacks that remaining strongest rational/algebraic core by an independent route (self-contained definitions, generated exact data, kernel proofs, axiom audit, exact Python witness certificate).
- **Ledger item moved:** **C23-L2** - the earlier report multi-defect rational/algebraic core moves from unformalized/OPEN to **PROVED (Lean kernel), CERTIFIED (axiom audit and exact rational witness certificate)** for the finite algebra listed above; supporting **C23-L6/C23-L3 erratum** on the printed S3 matrix. Jointly with earlier report's replay of the other cores, the finite rational/algebraic certification layer is closed; all actual-Wilson rows remain **OPEN**.

---

## 1. Opening -> result -> ledger status change

| Opening / seed | Result delivered | Ledger status change |
|---|---|---|
| earlier report Theorems 1-2, 64-vertex fractional Fano cover catalogue, 875x gain, sharp witnesses, S3/S2 slices had no Lean formalization | Independent `import Init` Lean core with 46 theorems/43 defs (89 declarations): catalogue feasibility/histograms/orbits, exact cover bound for every cover, exact gain/threshold separation, symbolic kernel row/trace/ratio identities, S3/S2 feasibility and K profiles; exit 0, 89/89 axiom-audited standard only | C23-L2 earlier report core: unformalized/OPEN -> **PROVED / CERTIFIED** |
| Exact rational witness and slice data only in Python seed; risk of unchecked constants | Pure `Fraction` `cert.py`: 29 PASS / 0 FAIL re-deriving all constants, 18 primal=dual tests, six boundary/just-outside positive kernels, S3/S2 profiles, corruption controls; generator independently re-derives catalogue | C23-L2 supporting **CERTIFIED**; supports C23-L1/E2 cross-check |
| earlier report report printed S3 matrix with RHS 1 contradicts its own listed vertex `(0,3/4,1/2)` | Line-locked factor-2 erratum; actual `C=[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]` or printed matrix with RHS `1/2`; vertices/profiles unchanged | Supporting **ERRATUM** to C23-L6/C23-L3 |

No actual 4D SU(2) Wilson statement is proved, strengthened, or implied. The rational surrogate `delta_q` is used for finite exact comparisons; certification of the true transcendental `delta=e^(1/8192)-1` bracket belongs to the constant-replay lane.

## 2. Kernel-checked Lean development

All declarations live in namespace `YM.MultidefectCore` and import only `Init`; `Data.lean` contains generated explicit data (`catalogue8` 64 rows, `orbitLists8` four orbits, `glAut`/`glInv` 168 maps, `sharpWitnesses` six exact rational records, `s3Vertices8` 5 rows, `s2Vertices8` 14 rows, surrogate constants).

| Group | Key declarations | Exact content |
|---|---|---|
| Catalogue | `catalogue_length`, `catalogue_nodup`, `catalogue_all_isCover`, `catalogue_isCover`, `catalogue_sum_histogram`, `catalogue_support_histogram`, `catalogue_orbit_sizes`, `catalogueOrbitCheck_true` | 64 distinct vectors, all cover-feasible, exact 1/7/28/28 sum, 1/35/28 support, 1/7/28/28 orbit lists. `decide +kernel` reductions only over pure `Nat`/`Bool` data. |
| Cover inequality | `dualLHS_eq_coverLHS8_div4`, `cover_dual_of_isCover`, `cover_bound`, `catalogue_cover_bound`, `sum8_congr`, `sum8_mono` | For every catalogue cover `w` and every nonnegative sector `p`, `pflux p <= sum8 (fun k => wRat w k * d p k)`. The proof converts `4 <= coverLHS8` to `1 <= 2*dualLHS`, applies termwise nonnegativity, and swaps the 8x8 finite sums. |
| Gain / threshold | `gainMinCheck_true`, `gain_all_covers_ge`, `scoreGain8_cap`, `gain_min_attained_cap`, `uniform_rule_value`, `gain_ratio_875`, `surrogate_multidefect_certifies`, `surrogate_uniform_rule_fails`, `frontier_threshold`, `nonuniform_gain_threshold_separation` | Every cover has integer gain score >= 8; cap attains `1/100000`; uniform `7/800`; ratio `875`; exact surrogate comparison `1e-5 <= P_q < 7/800`; linear criterion `z<=A`, `(1+delta)p_flux<=delta-A` -> `z+(1+delta)p_flux<=delta`. |
| Sharp kernel algebra | `boundary_Z_identity`, `kernelKappa_row_sum`, `kernelKappa_trace`, `kernelKappa_ratio` | Symbolic exact `Rat` proofs of the group-circulant construction identities and boundary trace `Z=1+delta`. |
| S3/S2 slices | `s3Feas`, `s2Feas`, `s3Check_true`, `s2Check_true`, `kS3`, `kS2`, `blindS3`, `blindS2`, `s3ProfileOk_true`, `s2ProfileOk_true`, `s3_K_all`, `s2_K_pairs` | Feasibility against the actual generator matrices, vertex counts/nodup/histograms, and full mask profiles (S3: 5 finite + 2 blind; S2: 20 finite + 11 blind, including five minimal pairs). |

Compile command (pinned local toolchain, light queue slot L1, no Mathlib, no heavy build):

```sh
LEAN_PATH="$PWD" ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean MultidefectCore.lean
```

Result: exit 0, no warnings/errors, 3-4 s wall (`logs/lean_core.log`). Data compile exit 0 (`logs/lean_data.log`). The S3/S2 feasibility checks in Lean use the actual `C=2N/(|K_j||O_i|)` matrix; the printed-matrix erratum is recorded in §4.

## 3. Axiom, sorry, native_decide audit and corruption controls

`AxiomAudit.lean` contains `#print axioms YM.MultidefectCore.<name>` for all 89 declarations. `axioms.log` parsed by `audit.py`:

- **89 declarations audited; 11 axiom-free; 78 use only a subset of `{propext, Classical.choice, Quot.sound}`** (frequency: `propext 78`, `Classical.choice 77`, `Quot.sound 36`); **0 bad/non-standard axioms**; no `sorryAx`, `Lean.ofReduceBool`, `trustCompiler`, or `native_decide` in the log.
- Comment/string-aware lexical scan (strips nested `/- ... -/` comments, line comments and strings) finds **0 code-level** occurrences of `sorry`, `admit`, `axiom` declarations, `native_decide`, `unsafe`, `opaque`, `partial`, `implemented_by`, `extern` in `Data.lean`, `MultidefectCore.lean`, `AxiomAudit.lean`.
- `audit.py`: **30 PASS / 0 FAIL** (`audit.log`, `audit_summary.json`).
- **Three Lean corruption controls** (`corrupt_test.py`, `corrupt.log`): mutated catalogue length `64 -> 65` rejected (exit 1, application type mismatch); gain ratio `875 -> 876` rejected (exit 1, `grind` failed); rectangular pair `kS2 3 = 12 -> 13` rejected (exit 1, `decide` proved false). All three fail compilation as required.

## 4. Exact rational certificate (`cert.py`, pure stdlib `Fraction`)

`python3 cert.py` -> **SUMMARY: PASS=29 FAIL=0, ALL CHECKS PASSED** (`cert.log`). Blocks:

1. **Catalogue / orbits (C1.1-C1.11):** exact enumeration of `W_all` via all `C(14,7)=3432` active sets yields exactly 64 feasible vertices; scaled weights in `{0,1,2,4}`; sum histogram `{7:1,8:7,10:28,12:28}`; support histogram `{7:1,4:35,3:28}`; GL(3,2) has 168 linear automorphisms, vertex orbits sizes `[1,7,28,28]`, closed under all 168 inverse maps and equal to the catalogue; 127 subsets split into 9 orbits.
2. **Cover inequalities (C2.1-C2.2):** all 64 covers satisfy `p_flux <= sum w_k d_k` on 40 deterministic exact rational sector samples; Walsh identity `(1/8) sum d_k = p_flux` exact.
3. **875x gain (C3.1-C3.6):** exact `tau_all=1/100000`, uniform rule `7/800`, ratio `875`, optimal cap `[0,0,0,1/4,1/4,1/4,1/4]`, surrogate `P_q=delta_q/(1+delta_q)` satisfies `tau <= P_q < uniform`.
4. **Primal=dual (C4.1-C4.2):** blind orbit reps have hidden orthogonal sectors; exact primal maximum equals dual minimum on 18 non-uniform rational tests (9 orbit reps x 3 patterns).
5. **Sharp witness kernels (C5.1):** for all six spanning orbit reps (`basis,line4,cap4,5set,6set,all7`), exact rational primal optimizer scaled to `B_q`: `p_flux=B_q`, positive kernel entries (minimum `0.1249898...`), row sum 1, trace `1/p0`, ratios `1-d_k`, `d_k<=eps*_k`, `Z=(1+A_q)/p0=1+delta_q` exactly; scaling eps by `1001/1000` gives `p_flux>B_q`, positive kernel, `Z>1+delta_q`, and `d_k<=eps_out_k`.
6. **S3/S2 slices (C6.1-C6.3):** S3 5 feasible distinct vertices, 2 blind + 5 finite orbit-unions with values `3/2:1,1:2,5/4:1,7/8:1`; S2 14 feasible distinct vertices, 11 blind + 20 finite with values `3/2:4,5/4:4,1:11,7/8:1`; five minimal bounded pairs match `[3/2,3/2,1,3/2,3/2]`.
7. **Corruption controls (K1-K4):** corrupt catalogue vertex rejected; corrupt witness `p` fails boundary Z/d checks; corrupt S2 vertex rejected; corrupt gain changes ratio. `cert.py` also prints SHA-256 hashes of its sources and the earlier report seed.

## 5. Statement fidelity, erratum, and residual gaps

- **Erratum E-earlier report (factor 2 in printed S3 matrix).** The earlier report seed report `:94` states `C[i][j]=2 N_{ji}/(|K_j||O_i|)` and `C^T y >= 1`; `:96-98` prints S3 matrix `[[1/3,2/3,1],[2/3,2/3,0],[1,0,1]]`. For twist/flux classes `K1={1,2,4}`, `K2={3,5,6}`, `K3={7}`, direct count gives `N_11=3` (equal weight-1 pairs) and `N_12=6` (each weight-2 twist pairs with 2 of 3 weight-1 flux sectors), hence `C[1][1]=2*3/9=2/3`, `C[1][2]=2*6/9=4/3`, actual `C=[[2/3,4/3,2],[4/3,4/3,0],[2,0,2]]`. With printed matrix and RHS 1, the report's own vertex `(0,3/4,1/2)` (`REPORT.md:100`) violates row 2 (`(2/3)(3/4)=1/2<1`); the equivalent printed-matrix statement uses RHS `>=1/2`, or use actual matrix with RHS `>=1`. The S2 matrix `:102-109` equals the actual `C2` and is correct. Vertex list, histograms, profiles and conclusions are unaffected (verified against actual `C` in Lean and Python).
- **Completeness of vertex enumeration is not formalized in Lean.** The kernel checks all 64 catalogue vectors are feasible, distinct, correctly histogrammed, and cover all structures; it does not prove there are no other vertices of `W_all`. That completeness is supplied by exact Python exhaustive active-set enumeration over `C(14,7)=3432` systems (`gen_data.py`, seed `multidefect.py` 49 PASS; our independent generator also yields exactly 64 and asserts GL orbits `[1,7,28,28]`). Label: exact computational enumeration, not a kernel theorem.
- **Strong LP duality is not formalized in Lean.** The Lean theorem proves the cover inequality/weak-duality direction for all `p` and all catalogue covers; exact primal-dual equality is verified in exact Python on 18 rational tests and all uniform subsets. No actual-Wilson datum is assumed.
- **Concrete six-orbit witness numbers are Python-certified; kernel proves the generic kernel identities.** `boundary_Z_identity`, `kernelKappa_row_sum/trace/ratio` are kernel theorems; the six rational `p*`/`eps*` records at `delta_q` are verified exactly by `cert.py`, not by `decide +kernel` (Rat arithmetic definitions are irreducible, so kernel `decide` is unsuitable for large fractions). True `delta` interval certification belongs to C23-L1; this module uses the exact rational surrogate `delta_q`.
- **GL(3,2) automorphism generation** is checked in Python (`gen_data.py` asserts 168 distinct linear maps and orbit closure); Lean checks orbit list sizes `[1,7,28,28]`, disjointness, and catalogue coverage over the generated lists.
- **Statement fidelity:** all Lean statements are finite rational algebra on `K=Z_2^3`; none is presented as an actual 4D SU(2) Wilson theorem. The only external seed is the finite-N earlier report algebra, credited in §6.

## 6. Reproduce

```sh
from the package directory
python3 gen_data.py           # regenerate Data.lean (64 covers, 168 GL maps, six witnesses, slices)
LEAN_PATH=. ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean Data.lean -o Data.olean
LEAN_PATH=. ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean MultidefectCore.lean
python3 gen_audit.py
LEAN_PATH=. ~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean AxiomAudit.lean > axioms.log
python3 audit.py              # 30 PASS / 0 FAIL
python3 cert.py               # 29 PASS / 0 FAIL
python3 corrupt_test.py       # 3/3 tampered Lean cores rejected
```

Or `zsh run_all.sh` (writes `logs/` and `run_all.status`; all exit codes 0).

## 7. Credits and final labels

- **Seed credit:** the earlier report seed report (multi-defect twist frontier, complete fractional Fano cover catalogue, sharpness witnesses, shape slices) and its pure-stdlib `multidefect.py`/`multidefect.log`; finite `Z_2^3` Walsh/LP definitions follow the standard finite centre-graded dictionary also used by earlier report. No external network or unlicensed material used.
- **Final labels:** `PROVED` (Lean 4 kernel: 46 theorems/43 defs, 89 declarations, standard axioms only or none, zero banned tokens); `CERTIFIED` (exact rational Python certificate 29/29 PASS, 4 corruption controls; 3 Lean corruption controls rejected); `ERRATUM` E-earlier report (printed S3 matrix factor 2, vertices/profiles unchanged); residual `OPEN`: LP vertex-completeness theorem and strong duality as Lean theorems, concrete six-witness Lean instantiation, true transcendental `delta` bracket (constant-replay lane), and **all actual 4D SU(2) Wilson / mass-gap / Clay statements**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
