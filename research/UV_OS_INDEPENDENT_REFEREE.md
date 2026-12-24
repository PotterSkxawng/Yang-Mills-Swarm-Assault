# earlier report - Campaign C13 X2: independent replication and referee report for the UV-OS / Balaban-Smith lock package

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | (1) **Independent replication `PROVED` (finite/exact arithmetic and source-text level):** clean-room pure-stdlib exact-`Fraction` reimplementation passes **101/0** over the seed algebra, sharp band theorem, witnesses, E± bounds, step-closure algebra, model separators, rational certificate/erratum, and Wave-39 sibling constants; seed suites rerun byte-identically (`earlier report` 73/0 + 40/0, `earlier report` 28/0, `earlier report` 188/0, `earlier report` 135/0 + 47/0, `earlier report` 314/0 + 42/0); current sibling suites rerun with 0 FAIL (`earlier report` 157/0, `earlier report` 44/0, `earlier report` 33/0, `earlier report` 117/0, `earlier report` 117/0). (2) **Referee verdicts:** earlier report Theorem A **SURVIVES WITH ERRATA** (sufficiency correct; ratio/label/extension errors; repaired h≥h1 witnesses given); earlier report Theorem 2 all-prefix claim **REFUTED** by `(31,51/2,29)` (valid at terminal `n=N` only; repaired sharp criterion `D'/(h−ρ)≤R1` from X1); Theorems B/C **SURVIVE**; E± extensive no-go **SURVIVES** and is sharpened under reflection positivity to `[0,16(E_++E_-)S^4]` with a valid RP two-sector model defect `15 log 2`; step-invariance `b_j≡b` **PROVED-CONDITIONAL only** - no printed or formal TeX/Lean theorem asserts step-equality, and a model-class alternating kernel satisfies the printed bounds; Lean `β_B` lock inventory **ERRATUM** confirmed independently: literal 13/11 plus qualified `Main10_1.lean:93` gives **14 sites/12 files** (`7≤κs`: **4/4**). |
| **Scope** | Exact finite rational algebra, read-only source/TeX/Lean/OCR text analysis, and independent reruns of seed/sibling scripts. **No actual 4D SU(2) Wilson existence, continuum, mass-gap, or Clay-level theorem is proved or refuted.** All actual-Wilson targets remain `OPEN`. |
| **Constants** | `R1(β)=β(2+β)`, `R2(β)=1−(1+β)^{-2}`; `β=1/7`: `R1=15/49`, `R2=15/64`; `D'=3A_L/2+2E`; `h1=γ^{-2}+2E`; `C_ν=2^{ν/2+1}/(A_L(ν−2))` (`C_8=16/3`, `C_6=4` at `A_L=1`); `n0=⌈8E/A_L⌉`; ratio `512/(2/137)=35072`; `15 log 2` with `712<15log2/(2/137)<713`; `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125>23/5000`; `R2(1/1000)=2001/1002001`; repaired h≥h1 witnesses `(37/2,13)` and `(19/2,13)`; counterexample `(31,51/2,29)` at `A_L=1,E=2,β=1/10,γ=1/5,h=29`; Lean inventory `14/12` (`β_B`) and `4/4` (`7≤κs`). |
| **Files** | `CLAIM.md`; `REPORT.md`; `referee_checks.py` → `referee_checks.log` (**101 PASS / 0 FAIL**); `source_locks.py` → `source_locks.log` (**44 PASS / 0 FAIL**); `rerun/seed_sha256.txt`, `rerun/report-*/`, `rerun/logs/` (independent reruns with SHA-256 comparison). |
| **One-line public summary** | An independent referee replication confirms the exact algebra and the corrected Lean lock inventory (14/12), refutes the all-prefix terminal-`h` threshold, repairs the sharp-edge h≥h1 witnesses, confirms that step invariance is only conditional on a unit-lattice homogeneity premise, and verifies all seed/sibling check suites without promoting any band or model result to an actual-Wilson theorem. |
| **Opening exploited** | report C18 seed corpus: earlier report Theorems A/B/C, earlier report trajectory theorem, earlier report step-invariance lemma, earlier report consumer DAG, earlier report rational core/Lean audit; report C13 siblings earlier report, earlier report, earlier report, earlier report, earlier report. |
| **Ledger item moved** | **C13-L2** (step invariance: conditional scope locked; source gap and model-class separator independently certified); **C13-L3** (Lean β_B inventory erratum independently confirmed 14/12; print locks re-verified); **C13-L6/L7** (extensive-only no-go replicated; RP refinement and two-sector model independently cross-checked); **C13-L1/L4** (scope verdicts: all-prefix claim refuted, terminal-`n=N` and repaired criterion confirmed, actual-Wilson targets remain `OPEN`). |

---

## 1. Opening → result → ledger change

The campaign's strongest exact results are the report C18 band-system theorems and source locks, the earlier report conditional step-invariance closure, and the Wave-39 refinements (three-class phase diagram earlier report, reflection-positive separator earlier report, finite-model/source audit earlier report/earlier report). This slot independently reimplemented the load-bearing algebra from definitions (not importing seed code), reran the seed suites byte-for-byte, reran current sibling suites, and audited the load-bearing conditional premise (`b_j≡b`) at the Smith TeX/Lean/Balaban-OCR level.

**Result summary:**
- Everything purely algebraic in the seed/sibling reports that is actually checked by exact rational arithmetic survives **101/0** independent checks plus **0 FAIL** reruns.
- One substantive quantifier claim (earlier report Theorem 2 for all `0≤m<n≤N`) is **refuted** by the exact band history `(31,51/2,29)`; its terminal-`n=N` form and the repaired sharp criterion `D'/(h−ρ)≤R1` survive. This agrees with earlier report and earlier report; my independent exact checks reproduce it.
- earlier report Theorem A's necessity paragraph contains an inverted ratio and cannot be extended to `h≥h1`; I give explicit repaired witnesses at `h=h1`, showing the exact nature of the gap.
- Step invariance `b_j≡b` is **not** a theorem in the audited Smith TeX or Lean snapshot; the only printed structural inputs are `b_j=c[log Z^{(j)}]` “in the units of step `j+1`”, rescaling invariance of `c`, and step-uniformity of constants. The source-level conclusion is `PROVED-CONDITIONAL` on explicit unit-lattice homogeneity of `Δ^{(k)}`; I confirm earlier report's alternating-kernel model showing the printed bounds alone do not force step constancy.
- The “complete 13-site/11-file” Lean `β_B` inventory is incomplete: `Main10_1.lean:93` contains `0 ≤ c.βB` and `7 ≤ c.κs`; corrected counts are **14 sites/12 files** and **4 sites/4 files**, independently confirming earlier report.
- E± no-go survives; earlier report's RP lower endpoint `0` and two-sector constant model with defect `15 log 2` are correct as model-class results (not Wilson).
- No result here or in the audited campaign artifacts proves actual 4D SU(2) Wilson existence, continuum limit, or mass gap. `E` (Hypothesis 10.16), `(I1)`, `(I2)`, Remark 4.7 line-by-line reading, and `(B5)/(B6)` line audits remain `OPEN`.

---

## 2. Independent replication (clean-room exact checks, 101 PASS / 0 FAIL)

`referee_checks.py` is pure Python 3 stdlib, deterministic, reads no files, and uses exact `Fraction` arithmetic except one explicitly labelled float convergence diagnostic. Sections and key results:

1. **Seed constant algebra / order lock.** `R1=β(2+β)`, `R2=1−(1+β)^{-2}=R1/(1+β)^2`; `R1(1/7)=15/49`, `R2(1/7)=15/64`; strict monotonicity; `β_B=0` impossible; order-lock `γ²=15/343` passes at `β=1/7,1/10` and fails at `1/100`; improvement-region boundary `A/E=20/49` gives `D'=2E(1+β)^2=128` at `β=1/7`.
2. **Theorem A replication.** `1+R1(beta)t≤(1+beta)^2 t` on exact grid; `E_*≤D'`; sharp witness `(29/2,9)`; report history `(21/2,21/2,23/2,13)`; report refutation `(31,51/2,29)` with `D'/h1=11/58≤21/100` but `u0/u1=62/51>121/100`.
3. **Theorems B/C.** `C_4=4, C_6=4, C_8=16/3, C_10=8` at `A_L=1`; exact `ν=6` uniform bound `17/64` on the sharp witness; `ν=2` logarithmic growth diagnostic; Theorem C witness `(9,17/2,…,9/2,6)` admissible, third window bound fails `m=1..7`, equality `m=8`.
4. **E± extensive no-go.** Exact interval `±16(E_++E_-)S^4`, endpoint attainment at `±512` for `S=2,E±=1`, ratio `35072` to `2/137`; earlier report two-point weight counterexample to `(0.1)⇒seed`.
5. **Step-invariance closure algebra.** If `b_j≡b` then `|B_n−nA_L|≤E` for all `n` forces `b=A_L`; `|B_{j+1}−b_j|≤A_L/2` then gives `A_L/2≤B_{j+1}≤3A_L/2` and the all-window bound. The script records explicitly that the algebra does **not** prove the premise `(SI) F_j=F_0`.
6. **Model separators.** Exact rational anisotropic Gaussian on the `4^4` torus with hopping `t=(2,1,1,1), m²=1`: `C(e0)≈0.026393 > C(e1)≈0.015149`, difference `≈0.011245>10^{-3}` (E1 failure); `C_m` exponent mismatch `1 vs 2` at equal Euclidean norm; massless-scalar E4 failure; contact blindness.
7. **earlier report rational certificate.** `D'=227/100`, `C_8=32/9`, `C_1γ²15^{20}≈0.332526≤A_L/2`; `S_14>10^5` gives `log(1/γ)<14`; exact `R2(1/1000)=2001/1002001` (inherited `2001000/1002001>1` is wrong); `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125>23/5000`; rational alternating-series enclosure `S_60<S_61` gives `0.0026311<log(3425/3416)<0.0026312` with width `<10^{-100}`.
8. **Sharp-edge repair at `h≥h1`.** Exact witnesses (see §4).
9. **Wave-39 sibling cross-checks.** earlier report: `c_G∈(0.369,0.372)`, `e^{20}>4.85×10^8`, block bound `(30π²/539)e^{20}>2.6×10^8`, `L=2`: `0.25<A_L<0.26`, `C_8∈(20,21)`, `T1\T2` witness `(18,18)`, clamped `n0` extremal, SU(2) threshold algebra. earlier report: telescoping coefficients `(8,4,2,1)`; `(Tr A)^2≥Tr A^2` for nonnegative spectra and failure for `(−2/3,1/3)`; exact `d=2` sector envelope at `S=1..5`; rational `log2` bracket and `712<D/(2/137)<713`. earlier report: rescaling factor `L^{(d−4)m}` for `d=4,3`, `m=1..4`; alternating `b_j=1+(−1)^j/10` satisfies `|B_n−n|≤1/10` for `n=0..12`.

---

## 3. Seed and sibling reruns (0 FAIL; seed logs byte-identical)

Seed scripts were copied to `rerun/report-*/` or run read-only in place; outputs redirected to `rerun/logs/`. SHA-256 of each core rerun log equals the seed archive log exactly:

| Seed suite | Result | Byte-identical to seed log |
|---|---|---|
| earlier report `checks.py` | 73 PASS / 0 FAIL | yes (`0ecf5e04…`) |
| earlier report `source_audit.py` | 40 PASS / 0 FAIL | yes (40/0; same SHA check run) |
| earlier report `checks.py` | 28 PASS / 0 FAIL | yes (`b7975118…`) |
| earlier report `checks.py` | 188 PASS / 0 FAIL | yes (`152af39b…`) |
| earlier report `certify_consumer.py` | 135 PASS / 0 FAIL | yes (`d3d9256a…`) |
| earlier report `audit_tex_anchors.py` | 47 PASS / 0 FAIL | yes (`b4b8fd78…`) |
| earlier report `certify.py` | 314 checks PASS | yes (`4e6e2593…`) |
| earlier report `snapshot_audit.py` | 42 checks PASS | yes (`63de658b…`) |

Current Wave-39 sibling suites rerun read-only: **earlier report** 157/0, **earlier report** 44/0, **earlier report** 33/0, **earlier report** `audit.py` 117/0, **earlier report** 117/0 (after its current script revision; an earlier snapshot run captured a superseded 115-check version - the current script and its own log both give 117/0).

`source_locks.py` → **44 PASS / 0 FAIL**: `sec03.tex` SHA-256 `513bc045…5142`; line locators 126, 607, 618, 1339, 1421, 1323, 2673-2674, 2681-2685, 4010; literal `(B4)` block contains `(0.31)` without `β_B`; β_B/kappa locks; Lean snapshot 1,077 files / 312,511 lines; OCR counts (CRE `0.33`=2, `0.31`=0; LF2 `0.31`=1; RG1 `0.31`=1); RG1 `(1.4)-(1.5)` step-indexed `Δ_j/H_j` evidence.

---

## 4. Referee findings

### 4.1 earlier report Theorem A: sufficiency `PROVED`; necessity paragraph needs errata and an h-class repair

- Sufficiency (`D'γ²≤R1(β) ⇒` both comparisons for all admitted band histories) is correct: the first comparison uses `u_m−u_n≤D't` and `u_n≥γ^{-2}`; the second uses `u_n−u_m≤E_*` with `E_*≤D'`; the summation bound follows from Prop. 4.38.
- **Errata in the sharpness paragraph:** for `u_1=γ^{-2}`, `u_0=γ^{-2}+D'`, the identity is `g_1^2/g_0^2=u_0/u_1=1+D'γ²` (not `g_0^2/g_1^2=u_1/u_0=1+D'γ²`); the failing inequality is `g_1≤(1+β)g_0` (the second display in the report's line 27 ordering), not the `g_m≤(1+β)g_n` inequality. The theorem statement as a conjunction is unaffected.
- **Invalid extension sentence:** `[29/2,9]` has terminal `h=9< h1=13` (`A=1,E=2,γ=1/3`), and no admissible extension to `h≥h1` exists for `N≥2`: band pair `(1,N)` gives `u_N≤γ^{-2}+2E−A_L(N−1)/2<h1`. The witness lies in the unrestricted admitted-history class, not the trajectory class `h≥h1`.
- **Repaired h=h1 witnesses (`PROVED` exact):** at `A_L=1,E=2,γ=1/3,β=1/10,h1=13`, `u=(37/2,13)` is band-admissible with `h=h1`, `D'/h1=11/26>21/100`, and violates `g_1≤1.1g_0` (`g_1²/g_0²=37/26>121/100`); `u=(19/2,13)` violates `g_0≤1.1g_1` (`g_1²/g_0²=26/19>121/100`). Conversely `A=1,E=2,γ=1/5,β=1/10,h=30` has `D'γ²=11/50>21/100` but `D'/h=11/60≤21/100`, so the `γ²` criterion is **not necessary** on the UV-admissible class; the sharp replacement on `T1` is `D'/(h−ρ)≤R1` (earlier report/earlier report; my check confirms the witness and boundary algebra).

### 4.2 earlier report all-prefix claim `REFUTED`; terminal form survives

At `A_L=1,E=2,β=1/10,γ=1/5,h=29`, `u=(31,51/2,29)` satisfies the full band, `h=h1`, `D'/h=11/58≤21/100`, `ρ/h=7/58≤21/121`, and the third condition; yet at `(m,n)=(0,1)`, `g_1²/g_0²=u_0/u_1=62/51>121/100`, so `g_1≤(1+β)g_0` fails. Terminal pairs `n=N=2` all pass. The proof's error is setting `u_n=h` for arbitrary `n`. Repaired all-pairs criterion `D'/(h−ρ)≤R1(β)` is sharp (`PROVED`, band class) and was independently checked by earlier report; this slot's checks confirm the witness, repaired implication grid, and `ρ=0` boundary.

### 4.3 earlier report Theorems B/C and E± no-go `SURVIVE`; RP refinement `PROVED` (model class)

`ν>2` power sums and `ν=2` logarithmic divergence confirmed; `κ_*≥7` is a sufficient integer choice, `κ=6` already uniform algebraically. Sharp `n0=⌈8E/A_L⌉` witness and clamped `T1` extremal confirmed. E± interval `±16(E_++E_-)S^4` and endpoint attainment confirmed. earlier report's refinement is correct: for reflection-positive nonnegative transfer spectra `(Tr A)^2≥Tr A^2`, so `D(S)≥0`; the `d`-sector constant model has `Z=d` at every volume, uniform `E±=log d`, and `D=15 log d`; for `d=2`, `D=15log2` and rational `log2` bounds give `712<D/(2/137)<713`. This is a model-class separator, not a Wilson counterexample.

### 4.4 Step invariance (C13-L2): `PROVED-CONDITIONAL`, not printed/formal

- **Smith TeX:** Prop. 4.15 (`sec03.tex:1161-1168`) states `b_k` depends on no coupling and “does not depend on the depth or the torus”; it does not assert independence of the step index `k`, and `C_1` is the quantity explicitly called independent of `k`, depth, torus and history. Lemma `secondmoment` (`:1339`) states `b_j=c[\log Z^{(j)}]` “in the units of step `j+1`”; the proof mentions “its own block lattice” (`:1421`) and rescaling invariance of `c` (`:1323`). Line 126 states constants of the structural theorem do not depend on step/depth/torus/couplings - a statement about constants, not step-equality of `b_j`. No `b_j≡b`, `b_j=b`, or `F_j=F_0` appears in the snapshot.
- **Lean:** `PiZ`, `bcoef`, `bj_eq` are step-indexed; `TorusData.PT` has no cross-step equality field (confirmed by earlier report source audit); Lean count and raw token scan pass.
- **Balaban OCR:** RG1 `(1.4)-(1.5)` displays step-indexed Gaussian factors (`j-th step integration`, operators `H_{1,j}`, `Δ_j`, “defined in Sect. D [13]”); `k`-independence is not printed there; UV3 `(63)` is the walk expansion of the Gaussian factor.
- **Model-class separator (confirmed):** `b_j=1+(−1)^j/10`, `E=1/10`, gives `|B_n−n|≤1/10` for all `n=0..12` while `b_j` alternates and `π_j=b_jπ` remains PSD/gauge-invariant for `b_j>0`; the printed/formal kernel and DS2 bounds alone do not force step constancy. earlier report's finite 4D rescaling identity `card·s²=L^{(d−4)m}=1` in `d=4` is exact; its 44/0 certificate reruns cleanly.
- **Verdict:** `b_j≡b=A_L` and the earlier report all-window positivity closure are `PROVED-CONDITIONAL` on unit-lattice homogeneity of `Δ^{(k)}` (equivalently `F_j=F_0`). Without that explicit premise only `|B_n−nA_L|≤E` is available. The earlier report `T2` class inherits this conditional label. No actual-Wilson promotion.

### 4.5 Lean `β_B` lock inventory: erratum independently confirmed (14/12 and 4/4)

Literal scan finds 13 `0 ≤ βB` sites in 11 files (matching earlier report/305), but an exhaustive scan including qualified fields finds `0 ≤ c.βB` at **`Main10_1.lean:93`** (`B4C.body`), plus `7 ≤ c.κs` at the same line. Corrected complete inventory: **14 non-strict `0 ≤ …βB` sites in 12 files**, **4 `7 ≤ …κs` sites in 4 files**; positive `0 < …βB` sites remain 3 (`Main10_1.lean:184,238`, `MGw_8.lean:123`); `β_B ≤ 1/7` remains **0** and there is no upper-bound comparison anywhere. This confirms earlier report's counterexample to the “complete 13/11” claim; the patch list must add `Main10_1.lean:93`.

### 4.6 Scope verdict

All exact results are band-system algebra, finite rational certificates, source-text locators, or model-class separators. The conditional existence/UV-OS chain remains `PROVED-CONDITIONAL` on `BAL` (with `(B5)/(B6)` line audits and §4.5/§5-11 readings), `R47` (`PROOF SKETCH WITH GAPS`), and open `E`, `(I1)`, `(I2)`; the earlier report frontier qualification is endorsed. **Actual 4D SU(2) Wilson existence, uniqueness, E1/E4 all-field, Wightman reconstruction, sharp-time fields, contacts, mass gap and Clay remain `OPEN`.**

---

## 5. Reproduction

```sh
python3 the working archive report/referee_checks.py   # 101 PASS / 0 FAIL
python3 the working archive report/source_locks.py     # 44 PASS / 0 FAIL (read-only)
# seed reruns and SHA comparison:
cd the working archive report/rerun && ls logs earlier report
# sibling reruns: earlier report 157/0, earlier report 44/0, earlier report 33/0, earlier report 117/0, earlier report 117/0
```

## 6. Credits

T. Bałaban, Comm. Math. Phys. 98/99/102/109/116/119/122 (publisher-OCR extracts, cited only; no page images re-rendered here); A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0, TeX and Lean snapshot, read-only); external package credits remain as in the seed reports (`yang-mills-group/YM`, `marikgoldstein/qed3-mass-gap`, `scottnarmstrong/balaban-lean`, `bharathsrivats/fisher-lorentz-formalization`; no code copied). Seed and sibling reports credited by position: earlier report/291/293/303/304; earlier report/250/252/254/260.

**Final labels:** `PROVED` independent exact replication (101/0), source-lock audit (44/0), bounded witness algebra, corrected Lean inventory counts (14/12, 4/4); `COUNTEREXAMPLE` all-prefix terminal-`h` claim, model-class separators (anisotropic Gaussian, `C_m`, alternating step kernel, RP two-sector `15 log 2`), earlier report necessity exposition errata; `PROVED-CONDITIONAL` step-invariance closure on unit-lattice homogeneity `F_j=F_0`; `OPEN` actual 4D SU(2) Wilson existence/continuum/mass gap, `E`, `(I1)`, `(I2)`, Remark 4.7 full source reading, Lean build replay, human page images for LF2/RG1.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
