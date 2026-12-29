# Machine-checked rational counterexample core for the report bridge-lemma sweep

## Integrator card

| Field | Entry |
|---|---|
| **Role / wave** | Formalization/Reproducibility 1 (F1), Campaign C21, Wave report. |
| **Exact claims / labels** | **PROVED (Lean 4 kernel, 59 exported theorems, `import Init` only, standard axioms only) + COUNTEREXAMPLE (inherited model-class verdicts, now kernel-checked rational cores):** (1) C05 weighted coherence: 8-edge star `L=2/(n'+8)`, `R_w=2n'/(n'+8)`; Lemma L (`L<=1/n'`) fails iff `n'>8` (witness `n'=10: 1/9>1/10`), equality at `n'=8`, table at `n'=4,6,8,10,12`, `R_w<2` and `R_w>1` iff `n'>8`, and rational supremum `sup R_w=2` (for every rational `eps>0`, some finite `N` has `2-eps<R_w(N)`) - the exact `K_W>=2` lower bound; corrected 4-star law at `n'=4,6` (`1044495/16399`, `1044495/1572608`, `3976709/18437`, `3976709/5308224`), old-numerator erratum `(n'^6+15/256)-N=n'^3/4`, old value `1048591/1572608`; dense RP value `720/47`; Wilson `V_2` arithmetic `R_coh^(2)/n'^3=25/28`, `q_2(4)=5/896`, `q_2(n')<1/64` with exact deficit identity. (2) C08 layered sign-character separator: exact finite posterior `E[delta_out^2]` and four probes at `m=1/2` - `1/10` (`(M,n)=(4,2)`), `31/205` (`(6,2)`), `5471/29930` (`(8,2)`), `29/224` (`(4,1)`); counterexample `1/10>1/16=m^4`; `K=1` two-line degeneracy `=1/16`; all four probes above `m^4` and below corrected ceiling `m^2=1/4`. (3) C15 `(R_0)=>E`: exact threshold `15*(2/2055)=2/137`, equivalence `2/137<15c ↔ 2/2055<c`, rational witness `c=1/100` (`15c=3/20>2/137`), one-sided cutoff witness `c=-1/15`, `15c=-1<2/137` while `2/137<|(-1)|`. (4) C20/earlier report Schur-complement/DtN obstruction: rational-eigenbasis 2x2 witness `T=[[234/25,12/25],[12/25,241/25]]`, exact eigenvalues `10,9`, orthonormal rational eigenvectors `(3/5,4/5),(-4/5,3/5)`, `S=T_11-T_12^2/T_22=2250/241`, `C=T_12^2/T_22=144/6025`, `C/S=8/3125<=1/100=1-epsilon`, yet `Delta(T)=1/10<99/100=epsilon*delta_S`; plus original witness polynomial/det/disc arithmetic, `T=I_2` multiplicity witness, sharp extremal cases `c=1/3` (`Delta=2/3`) and `c=9/16` (`Delta=3/4`), and family identities. |
| **Scope** | Exact finite-dimensional / finite-sum / rational algebra for model classes and abstract positive-partition classes only. No theorem or check here is an actual 4D SU(2) Wilson theorem, counterexample, mass-gap proof, or Clay claim; actual-Wilson rows G1-G20 remain `OPEN`. `K_W=2` remains `OPEN` (`[2,infty)`); the sharp weighted constant is not claimed. The C08 witness mode is not gauge-invariant, so gauge-invariant `BP_loc` remains `OPEN`; the C20 result is finite-dimensional linear algebra only. |
| **Constants** | `L=2/(n'+8)`; `R_w=2n'/(n'+8)`; `n'=10` witness `1/9>1/10`; 4-star `1044495/16399`, `1044495/1572608`, old `1048591/1572608`; `R_coh` dense RP `720/47`; `q_2(4)=5/896`, deficit `1/64-q_2=(10n'+5)/[128(n'+1)(n'+3)]`; deterministic constant `9/64`; posterior `E[delta^2]` values `1/4, 2/5, 29/56, 124/205, 10942/14965` (`K=1,2,3,4,6`); probes `1/10, 31/205, 5471/29930, 29/224`; `m^4=1/16`, `m^2=1/4`; C15 `2/2055`, `2/137`, `17/15`; Schur `T` entries `234/25,12/25,241/25`; `S=2250/241`, `C=144/6025`, `C/S=8/3125`, `Delta=1/10`, `epsilon=99/100`; sharp scalar `1/3`, `2/3`, `9/16`, `3/4`; original witness `p(1)=-1/100`, `p(111/100)=1/1000`, `disc=401/10000`, `det=1`. |
| **Files** | `CLAIM.md`; `REPORT.md`; `STATEMENT_FIDELITY.md`; `C21Core.lean` (531 lines, `import Init` only); `C21CoreAudit.lean` (generated axiom audit); `audit_lean.py`; `lean_audit.log` (`SUMMARY PASS=9 FAIL=0 TOTAL=9`, 59 declarations); `certify.py`; `checks.log` (`SUMMARY PASS=53 FAIL=0 TOTAL=53`, 6 corruption controls); `lean_compile.log`. |
| **One-line public summary** | Kernel-checked rational cores of the report counterexample sweep: star-8 Lemma L failure and `K_W>=2`, the `1/10>1/16` layered sign-character probe, the `(R_0)=>E` threshold witness, and a rational-eigenbasis Schur-complement obstruction, with axiom/sorry and statement-fidelity audits. |
| **Opening exploited** | earlier report exact weighted-coherence engine (8-edge star, corrected 4-star law, dense RP witness, Wilson `V_2`), earlier report exact finite-sum layered sign-character erratum, earlier report Proposition 3 / earlier report one-sided cutoff witness, and earlier report finite-dimensional Schur-complement refutation; all were prose plus Python certificates without a kernel-checked rational core. |
| **Ledger item moved** | C21-L3 primary (line-locked kill/retain register via statement-fidelity table and machine-checked constant cores); machine-checked counterexample cores for C21-L4 (C05 weighted coherence; C08 layered sign-character) and C21-L6 (C15 `(R_0)=>E` arithmetic; C20 Schur-complement obstruction); cross-support C21-L1/L2 (exact counterexample inventory). Unconditional actual-Wilson C21-L2 and all actual-Wilson G1-G20 remain `OPEN`. |

---

## 1. Opening exploited -> result -> ledger status change

**Opening.** The campaign-C21 source corpus contains several sharp exact
counterexamples stated in prose and checked only in Python `Fraction` scripts:
earlier report's product-Gaussian weighted-coherence Lemma L failure (`L=2/(n'+8)` for
`n'>8`, `R_w=2n'/(n'+8)->2`, `K_W>=2`), its corrected 4-star weighted law and
dense reflection-positive witness, earlier report's exact layered sign-character
witness `E[(P_x phi)^2]=1/10>1/16=m^4`, earlier report's residual-bounds-never-imply-`E`
counterexample `Z_r=exp(c)` (`15c>2/137` iff `c>2/2055`), and earlier report's
finite-dimensional refutation of Schur-complement gap persistence. None had a
kernel-checked proof or an axiom/sorry audit.

**Result.** `C21Core.lean` compiles with core Lean 4 (`import Init` only,
`rc=0`, zero warnings/errors) and proves 59 exported rational theorems covering
all four groups above. `audit_lean.py` confirms zero forbidden source tokens
(`sorry`, `admit`, `axiom`, `opaque`, `native_decide`, `unsafe`), only `Init`
imported, every declaration's `#print axioms` list exactly
`[propext, Classical.choice, Quot.sound]`, and no `sorryAx`. `certify.py`
independently re-checks all identities/inequalities in exact `Fraction`
arithmetic, including the full `2^K` sign-vector enumeration matching the
grouped Lean posterior formula for `K=1..9` and a rational grid, and rejects all
six corruption controls (`53 PASS / 0 FAIL`).

**Ledger status change.** C21-L3 gains a machine-checked exact-arithmetic
kill/retain core with line-locked statement fidelity; C21-L4 gains
kernel-checked C05 and C08 counterexample cores; C21-L6 gains kernel-checked
C15 `(R_0)=>E` threshold witness and C20 Schur-complement counterexample core.
Actual 4D SU(2) Wilson targets are untouched and remain `OPEN`.

## 2. Lean 4 kernel-checked core (`C21Core.lean`)

Namespace `YM.report.C21`; all objects over `Rat`, `Nat`, finite functions/lists,
and pairs. No Mathlib.

### 2.1 C05 weighted coherence (earlier report)

- `star8L np := 2/(np+8)`, `star8Rw np := 2*np/(np+8)`.
- `star8L_10 : star8L 10 = 1/9`; `star8_L_witness_10 : 1/10 < star8L 10`;
  `star8_L_eq_at_8 : star8L 8 = 1/8`.
- `star8_L_le_inv_of_le_eight`, `star8_L_gt_inv_of_eight_lt`, and
  `star8_L_fails_iff (np) (0<np) : 1/np < star8L np ↔ 8 < np` prove the exact
  threshold, with the exact difference identity
  `star8L np - 1/np = (np-8)/(np(np+8))`.
- `star8L_table`, `star8Rw_table` give the exact tables at `n'=4,6,8,10,12`.
- `star8_Rw_diff (0<np) : 2 - star8Rw np = 16/(np+8)`;
  `star8_Rw_lt_two`, `star8_Rw_gt_one_of_eight_lt`; and
  `star8_sup_two (eps>0) : exists N : Nat, 2-eps < star8Rw N`, the exact
  rational supremum content of `sup R_w=2` (not attained).
- `fourStarN/D/B`, `fourStar_erratum_identity`, `fourStar_Rcoh_4`,
  `fourStar_Rw_4`, `fourStar_old_Rw_4`, `fourStar_Rcoh_6`, `fourStar_Rw_6`
  prove the corrected 4-star law and the exact `-n'^3/4` erratum.
- `denseRP_16_1 : denseRP 16 1 = 720/47`.
- `R2_ratio_4`, `q2_4`, `q2_deficit_identity (0<=np)`,
  `q2_lt_one_sixtyfourth (0<=np)` prove the Wilson `V_2` arithmetic.

### 2.2 C08 layered sign-character posterior (earlier report)

`binom`, `sumTo`, `aPlus`, `aMinus`, `evenP`, `oddP`, `eDelta2`, `layerProbe`
are exact definitions. `eDelta2 K m` groups the `2^K`-term average by the
number `p` of `+` signs using `binom K p`; equality with full `2^K`
enumeration is checked in `certify.py` (`C08.grouped_equals_full_*`).

- `eDelta2_1 = 1/4`, `eDelta2_2 = 2/5`, `eDelta2_3 = 29/56`,
  `eDelta2_4 = 124/205`, `eDelta2_6 = 10942/14965` at `m=1/2`.
- `layer_probe_4_2 : layerProbe 4 2 (1/2) = 1/10`;
  `layer_probe_6_2 : 31/205`; `layer_probe_8_2 : 5471/29930`;
  `layer_probe_4_1 : 29/224`.
- `layer_two_line_degenerate : layerProbe 2 1 (1/2) = 1/16` (`K=1` is exactly
  `m^4`).
- `layer_counterexample_m4 : 1/16 < layerProbe 4 2 (1/2) ∧ layerProbe 4 2 (1/2)=1/10`;
  `layer_probe_bounds` shows all four exact probes lie strictly between
  `m^4=1/16` and the corrected ceiling `m^2=1/4`.

### 2.3 C15 `(R_0)=>E` obstruction arithmetic (earlier report Proposition 3)

- `R0E_threshold_exact : 15*(2/2055)=2/137`.
- `R0E_fail_iff (c) : 2/137 < 15*c ↔ 2/2055 < c`.
- `R0E_witness_c_bound : 2/2055 < 1/100`; `R0E_witness : 2/137 < 15*(1/100)`.
- `R0E_one_sided_witness : 15*(-1/15)=-1 ∧ -1<2/137 ∧ 2/137<|(-1)|`.

### 2.4 C20/earlier report Schur-complement obstruction

- `eig2` is the rational symmetric `2x2` action.
- `schur_rot_eig_high`, `schur_rot_eig_low`, `schur_rot_basis_det` verify
  `T=[[234/25,12/25],[12/25,241/25]]` has exact eigenvalues `10,9` with
  orthonormal rational eigenvectors `(3/5,4/5),(-4/5,3/5)` (det `=1`).
- `schur_rot_S : schurRotS = 2250/241`; `schur_rot_C : schurRotC = 144/6025`;
  `schur_rot_C_over_S : C/S = 8/3125`.
- `schur_counterexample` packages: `0<241/25`, `0<=C`, `C/S=8/3125`,
  `C <= (1-99/100)S`, and `1-9/10 < (99/100)*1`. Since the orthonormal
  eigenbasis has eigenvalues `10,9`, `Delta(T)=1-9/10=1/10`, refuting
  Lemma B1's stated implication in the admissible 2x2 class.
- `schur_witness_det/trace/disc`, `schur_witness_poly_one`,
  `schur_witness_poly_y`, `schur_witness_y_sq` check the exact rational
  polynomial certificate of the original earlier report witness (2.1).
- `schur_identity_top_multiplicity` checks `T=I_2` (`S=D=1, B=C=0`) has two
  eigenvectors with eigenvalue `1`, refuting the simplicity clause.
- `schur_threshold_1_3`, `schur_pythag_9_16` check exact eigenvectors and gaps
  `2/3=1-1/3` and `3/4`; `schur_family_poly`, `schur_family_scale` check the
  family identities `p_m(1+2/m)=3/m^2-2/m^3` and `y^2(1-5/m)=1-1/m-16/m^2-20/m^3`.

## 3. Axiom, sorry, and source audit (`audit_lean.py` -> `lean_audit.log`)

```
PASS source_forbidden_tokens (count=0 [])
PASS all_exported_declared (missing=[])
PASS only_Init_import (imports=['Init'])
PASS lean_audit_compile_rc0 (rc=0)
PASS axioms_all_standard (bad=[])
PASS all_theorems_axiom_printed (missing=[])
PASS no_sorryAx_in_output (clean)
PASS lean_source_compile_rc0 (rc=0)
PASS lean_source_no_warnings (clean)
SUMMARY PASS=9 FAIL=0 TOTAL=9
```

The generated `C21CoreAudit.lean` prints `#print axioms` for all 59 exported
declarations; every line lists exactly `[propext, Classical.choice,
Quot.sound]`. There is no `sorryAx`, `Lean.ofReduceBool`, or project axiom.
The source has zero forbidden tokens in comment/string-stripped code.

## 4. Exact rational certificate (`certify.py` -> `checks.log`)

Pure Python 3 stdlib (`fractions.Fraction`, `itertools.product`, `math.comb`),
deterministic, reads no files, exits nonzero on failure: **53 PASS / 0 FAIL**.
Sections:

- **C05 star8:** tables, `n'=10` and `n'=12` Lemma L witnesses, equality at
  `n'=8`, exact iff grid over `n'=k/7`, `R_w<2` and `>1` iff `n'>8`, exact
  `2-R_w=16/(n'+8)` identity, rational-supremum witnesses for five epsilon
  scales.
- **C05 4-star/V2:** corrected `n'=4,6` values, old numerator `1048591/1572608`,
  exact erratum identity for `n'=1..49`, seam polynomial identities and
  `16 R_w<=T_full`, dense RP `720/47`, Wilson `V_2` ratio/q2/deficit and
  `q_2<1/64` for `n'=0..199`.
- **C08 layered:** four exact probes, `1/10>1/16`, `K=1` degeneracy, grouped
  formula equals full `2^K` enumeration for `K=1..9` and rational grid
  `(m=1/2,1/3,2/5,3/7)`, `K=1..11` ladder strictly increasing to `>4/5`,
  corrected per-mode bound on a rational grid, legal 4D `K=M^2-n'^2>=240`,
  surviving separator constant `9/64`.
- **C15:** exact threshold, rational iff grid, `c=1/100` witness, `log2/15`
  rational bracket, one-sided `log Z=-1/15` witness (`D=-1`), two-box `17`
  and round trip `17/15`.
- **C20 Schur:** original witness det/trace/discriminant, polynomial signs
  `p(1)=-1/100`, `p(111/100)=1/1000`, root bracket and certified
  `Delta<2321/12321<1/5`, rational-eigenbasis witness (eigenvalues `10,9`,
  basis det `1`, `S=2250/241`, `C=144/6025`, `C/S=8/3125`, `Delta=1/10`, gap
  `<99/100`), `T=I_2` multiplicity, sharp threshold/eigenvalues for `c=1/3`
  and `c=9/16`, family identities for `m=10,20,100,1000`, threshold
  equivalence `rho_min(c)>=1-c iff c>=1/3` on rational samples.
- **Corruption controls (6/6 rejected):** mutated star8 witness `1/8`,
  old 4-star numerator, `m^4` threshold `1/4`, threshold `2/2056` with
  `c=1/2000`, wrong Schur eigenvalue `11`, and all-ones grouped weights for
  `K=3` (gives `95/224 != 29/56`).

## 5. Statement fidelity and errata

`STATEMENT_FIDELITY.md` maps every Lean declaration group to source lines and
records fidelity caveats: finite-sum/grouped posterior definition vs full
enumeration (re-checked in `certify.py`); analytic model construction
(`Z_r=exp(c)`) not encoded, only its exact rational defect arithmetic;
irrational-eigenvalue original witness vs additional rational-eigenvector
witness; general probabilistic/real-analysis bounds not re-proved in Lean,
only exact finite instances. Errata carried: old 4-star numerator omits
`-n'^3/4`; Lemma L false for `n'>8` and `K_W=1` refuted (`K_W=2` remains
`OPEN`); layered `m^4` bound false (`1/10>1/16`) while gauge-invariant
`BP_loc` remains `OPEN`; C15 one-sided cutoff repaired to two-sided
`|D_inf|<2/137`; Schur witness scope is finite-dimensional only. No
actual-Wilson claim is made or promoted.

## 6. What remains OPEN

- Actual 4D SU(2) Wilson rows G1-G20, including actual-Wilson coherence
  `R_coh<=C n'^3`, weighted `(W)`/sharp `K_W` (value `K_W=2` is open),
  `(H2)/BP_loc`, `(R_p)`, `(UPT)`, `(R_0)`, `E`, mass gap, Clay.
- `K_W=2` (`L<=2/n'`) remains `OPEN` in `[2,infty)` (sibling lane earlier report).
- Gauge-invariant `BP_loc(n',1-m^4)` is not refuted by the non-gauge-invariant
  mode witness; repair target `1-m^2` remains open.
- Full analytic/probabilistic derivations and general uniform bounds in the
  source reports are not formalized in core Lean; only the exact rational
  cores listed above are kernel-checked.

## 7. Reproduction

```sh
cd the working archive/earlier report
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean C21Core.lean
python3 audit_lean.py
python3 certify.py
```

Expected: Lean exit 0 with no output; `audit_lean.py` `SUMMARY PASS=9 FAIL=0`;
`certify.py` `SUMMARY PASS=53 FAIL=0 TOTAL=53`.

## 8. Public submission

Submitted with `the release process/submit_public.py --wave report --slot earlier report`
using `--src the working archive/earlier report/REPORT.md --dest research/C21_FORMAL_COUNTEREXAMPLE_CORE.md`,
plus the Lean source (`lean/YM/W51_C21/Core.lean`), exact checks
(`research/C21_FORMAL_COUNTEREXAMPLE_CHECKS.py`), and audit log
(`research/C21_FORMAL_COUNTEREXAMPLE_LEAN_AUDIT.log`). Submission directory is
recorded in `submission.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
