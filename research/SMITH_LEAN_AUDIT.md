# Smith Lean companion - static statement-fidelity audit

**Auditor:** report (Formalization auditor), 2026-12-21
**Target:** Alexander T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap, and a formal companion in Lean*, Zenodo record 24094979 (concept DOI 10.5281/zenodo.24094978), 2026-11-09.
**Inputs audited:** `lean_companion_sources.tar.gz` (4,391,623 B), `paper_source.tar.gz` (623,348 B), and the PDF (local copy + Zenodo copy byte-identical).
**Method:** static audit only. No Lean/Mathlib build was attempted (per task rules). All statements below about "verified" Lean statuses are statements about the author's registry and the archived source text, **not** a kernel replay. Artifacts are in `[internal archive]`.

---

## 0. Bottom line

1. **Archive/provenance is solid.** Zenodo record 24094979 (revision 4, updated 2026-12-04, CC BY 4.0) hosts `lean_companion_sources.tar.gz`, `paper_source.tar.gz`, and the PDF. All three downloaded MD5s match the Zenodo file metadata. The local shared PDF is byte-identical to the Zenodo PDF (SHA-256 `101ddb5d…21cc1`). The Lean archive contains exactly **1,077 `.lean` files** in `Existence/`, **312,511 lines / 17,132,584 B**, matching the paper's "1077 files in `lean/Existence/`".
2. **No `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`implemented_by`/`extern`** tokens occur in the 1,077 Lean files. The only `axiom` strings are two prose comments; `admit*` matches are English prose. No declaration-level `axiom`, `opaque`, `unsafe`, `partial def`, `@[extern]`, `@[implemented_by]`, `native_decide`, `ofReduceBool`, or `trustCompiler` appears. There is one `run_cmd` (in `CDX_AxiomAudit.lean`, a read-only axiom-audit script). **Caveat:** the archive cannot be built as uploaded, so the "three standard axioms" claim is not independently reproduced here (see §1.4, §5.3).
3. **SMI-06's headline counts are verified exactly at the registry/artifact level.** Of 132 results (theorem/lemma/proposition/corollary) on the existence path: **80 built, 44 bridge, 7 partial, 1 input** (`s03:thm:balaban`). `DEFPIN` ("pinned only to definitions/structures" in placeholder form) contains **50 items = 32 results + 15 definitions + 3 assumptions**; the 32 results (including `thm:main`) are pinned in `Existence/Outline.lean` as `(∀ _ : type_of% @X, True)` and proved by `fun _ => trivial`. The paper says the same. **One bookkeeping anomaly:** `s03:prop:uv` is counted "built" but has no entry in `PIN` or in its companion row (`---`); its content appears in `Existence/UVStability.lean` (`uv_compare`, `uv_sum`, `hyp_of_flow`, `trajectory_v`), but the missing pin is why block 33 is the outline's single open step.
4. **The real Theorem 1.1 Lean declaration is `Existence.MGw.thm_main6` (`MGw_9.lean:263`), not the placeholder.** It is a genuine theorem term assembling clause theorems, but its hypotheses are far larger than the paper's two named inputs (I1),(I2): Bałaban (B1)-(B4) package, a 33-field `RGIn`, and an 11-field `MainInputs6` whose nested input structures have 20-95 fields each (e.g. `MSRMember` 52, `First21In` 57, `CALIn` 95, `P3Inputs` 52, `OPEData` 26). It is conditional on **44 "bridge" results' named inputs** (`BRIDGE_INPUTS.md`: 45 bridge rows including `thm:main`; kinds B 16, W 16, P 12, S 1) and only for a **finite** mark set.
5. **The mass-gap half has zero Lean formalization.** There is **no** Lean declaration or definition for Theorem 1.2 (`thm:main-gap`), Hypothesis 10.16 (`hyp:terminal`), Definition 10.15, Theorem 10.18 (`thm:rate`), Proposition 10.76 (`s09:prop:seed`), Corollary 4.37 (`s03:cor:twist`), Remark 4.44 (`s03:rem:seed`), Theorem 10.88/Cor 10.89 (clustering), Wightman reconstruction, Poincaré covariance, spectral gap, unique vacuum, or exponential clustering. The only mass-gap-adjacent formalization is the fixed-box defect `D_r(h;S)` and its Cauchy bound (Prop 4.32(d)): `FixedBox5.Dr`, `FixedBox6.fixedbox_d`, `FixedBox6.fixedbox`, `FixedBox7.fixedbox_limits` (all under `FixedData`/`hT`/`hM` bridge hypotheses). **The Lean archive does not state or prove the conditional implication "D_N ≤ 2/137 ⇒ mass gap".**
6. **Statement fidelity has material gaps** relative to the paper and especially the Clay target: failure to encode `c_G = 11N_ρC_A/(24π²T_ρ)` (it is an arbitrary positive input), documented omission of B₄-intertwining of the renormalised dictionary and reference normalisation (`LFw_3.lean:47-49`), semigroup rather than generator/spectral formulation of `H`, custom group/Lie structure (`CompactSimple`, `LieRep`, `TrLift`, `Connected`, `ExpMem`) as named-input data, finite vs countable marks, and no OS E1/E4 or Wightman axioms without the unformalised mass-gap hypothesis.
7. **Build/CI is not feasible from the archive alone.** There is no `lakefile`, `lean-toolchain`, or `lake-manifest.json`; `build.py` hardcodes Windows paths and a prebuilt `[local path]` tree. Thirteen non-Mathlib external modules needed to compile `Existence/` are absent (`Native*` ×11, `UnitB.Setting`, `UnitB.Thermal`), plus 5 more referenced only by `CDX_AxiomAudit.lean` (`UnitA.Audit`, `UnitA.ExistingAudit`, `UnitB.Diagonal`, `UnitB.Moments`, `UnitB.SingleConverse`). `UnitA`/`UnitB` contain ~24 modules whose names (`CentreTwist`, `DoublingLemma`, `TwistBounds`, `UniformGap`, `WilsonRows`, `SingleConverse`, …) suggest an unreleased mass-gap/seed formalization; they are not in the Zenodo archive and cannot be audited.
8. **For WP2:** bank the provenance, the dependency/named-input registry, and the `Dr`/`fixedbox_d` fixed-box defect definition + Cauchy estimate (if the base library is recovered/reconstructed). Everything in the reduction chain `D_N ≤ 2/137 ⇒ gap ⇒ Hyp 10.16 ⇒ spectral gap ⇒ clustering ⇒ Wightman/mass gap` must be formalised by us from scratch (or obtained from the author's unreleased `UnitA`).

---

## 1. Archive inventory

### 1.1 Download, checksums, provenance

Zenodo API metadata (`zenodo_record_24094979.json` archived here):

| File | Bytes | Zenodo MD5 | Downloaded SHA-256 |
|---|---:|---|---|
| `lean_companion_sources.tar.gz` | 4,391,623 | `bb1b305c642c1a28807d22a864e076f4` | `c1733ddf5cdcd2a06dfa49e5243edad970e4e14677498d949f389d31fb1c0979` |
| `paper_source.tar.gz` | 623,348 | `b030a6a919e956a9fde498a9551c8040` | `8eec9ae1f2f83b162300668c17eb10c8a88f16f242d3d8ced037ed378af2a472` |
| `Smith_Yang-Mills_construction_2026-11-09.pdf` | 2,891,006 | `ae65e8c2a4795dc584fd0441ed180663` | `101ddb5d3e473c08151d455e2d5637644342dbc8d266c6d96b2da42b38c21cc1` |

All three MD5s match the Zenodo record exactly. The shared local file `research/raw/smith_ym_2026-11-09.pdf` has the same MD5/SHA-256 as the Zenodo PDF. Record metadata: id 24094979, concept recid 24094978, revision 4, created 2026-11-10T00:31:45Z, updated 2026-12-04T01:31:52Z, publication date 2026-11-09, CC BY 4.0, creator Alexander Thomas Smith (ORCID 0009-0001-2440-4398).

Tar safety: 1,084 entries, no absolute paths, no `..` components. File mtimes range 2026-10-28 to 2026-11-06; 691 of the 1,077 Lean files have CRLF line endings (Windows-authored).

### 1.2 Extracted contents and sizes

| Tree | Files | Bytes | Text lines |
|---|---:|---:|---:|
| `lean_companion/Existence/*.lean` | **1,077** | **17,132,584** | **312,511** |
| `lean_companion/` total (Lean + `build.py` + `outline/`) | 1,084 | 17,846,641 | 316,591 |
| `lean_companion/outline/` (`BRIDGE_INPUTS.md`, `EXISTENCE_PATH.md`, `UNIFORM_DEPTH.md`, `build_outline.py`, `dag.json`, `dag.py`) | 6 | (see archive) | 4,038 |
| `lean_companion/build.py` | 1 | (see archive) | 41 |
| `paper_source/` (LaTeX + generated companions/ledger) | 31 | 2,051,647 | 26,945 |

Rough declaration-keyword line counts in `Existence/*.lean`: `theorem` 14,045, `lemma` 1, `def` 4,247, `abbrev` 194, `structure` 408, `class` 5, `instance` 56 (prefixes such as `private`/`protected` not counted; figures are indicative).

File-size extremes: largest `FrameHom.lean` 1,456 lines / 77,496 B; smallest `CCP_Components.lean` 25 lines / 972 B. No empty files.

### 1.3 Toolchain, Mathlib, dependencies, imports

- **Lean:** `leanprover/lean4:v4.34.0-rc1` (`build.py:10,28`; paper `formal.tex:8`, `repro.tex:2`).
- **Mathlib:** revision `1f29011071772620f612bf5a06433775f06067b8` (`repro.tex:3`; short `1f29011` in `formal.tex:9`).
- **Other packages expected in the prebuilt library:** `mathlib`, `aesop`, `batteries`, `Qq`, `proofwidgets`, `LeanSearchClient`, `importGraph`, `plausible`, `Cli` (`build.py:12-13`). No version pins/manifest are included for these.
- **Imports:** 1,909 import lines total = 1,755 `Existence.*` + 133 `Mathlib*` + 12 `Native*` + 7 `UnitA/UnitB` + 2 `Lean.*`. Distinct modules: 1,131 = 1,076 `Existence.*` + 35 `Mathlib.*` + 11 `Native*` + 7 `UnitA/UnitB` + 2 `Lean.*`. 66 files import all of `Mathlib`; the rest import targeted Mathlib modules.
- **Missing external modules (not in archive, not Mathlib/Lean/std):**
  - Required to compile `Existence/`: `NativeCellWeight`, `NativeEigenMoments`, `NativeKernelAdjoint`, `NativeKernelChain`, `NativePhysicalTransferInjectivity`, `NativePositiveTrace`, `NativeRectangularPartition`, `NativeRectangularWilson`, `NativeThermalTrace`, `NativeTransferNuclear`, `NativeWilsonTransfer`, `UnitB.Setting`, `UnitB.Thermal` (13).
  - Referenced only by `CDX_AxiomAudit.lean`: `UnitA.Audit`, `UnitA.ExistingAudit`, `UnitB.Diagonal`, `UnitB.Moments`, `UnitB.SingleConverse` (5).
  - `CDX_AxiomAudit.lean`'s `allowed` list additionally names 19 `UnitA.*` modules (`CentreTwist`, `DoublingLemma`, `TwistBounds`, `TwistedTrace`, `TwistOperator`, `UniformGap`, `WilsonRows`, `WilsonRep`, `Sectors`, `SectorTraces`, `SectorProjections`, `VacuumNeutral`, `Neutral`, `Neutrality`, `Characters`, `BuildCentre`, …) and `UnitB.*`; none exist in the archive.
- **Missing build files:** no `lean-toolchain`, `lakefile.lean`/`lakefile.toml`, `lake-manifest.json`, or `.olean`/`.log`/`.receipt.json` files. `build.py:10-11` hardcodes `[local path]` and `[local path]`, and `LEAN_PATH` joins those with `;`.

### 1.4 Paper's combined digest

`paper_source/gen/leanstatus.tex:157` states `1077` files with digest `83b8ec71d9ce611009e5e8576801b3a9ef76326b52e7ecb42c494d06322d9646` ("SHA-256 over the file names and the SHA-256 of their contents, in sorted order", `repro.tex:20-25`). I could **not** reproduce that digest from the archive with straightforward name/format variants (base names or `Existence/`/`lean/` prefixes, LF/CRLF-preserved bytes, common separators/orders). The generating script (`tools/build_paper.py`) and exact path convention are not included, so this is a small unresolved provenance detail. Zenodo MD5 verification still binds the archive bytes to the record.

---

## 2. Static axiom / sorry audit, and main declarations

### 2.1 Token audit

Full log: `static_token_audit.txt`. Summary over all `Existence/*.lean`:

| Pattern | Files | Lines | Interpretation |
|---|---:|---:|---|
| `sorry` (word) | 0 | 0 | none |
| `admit` (word) | 0 | 0 | raw substring 188 hits = prose "admitted/admits" |
| `axiom` (word) | 2 | 2 | prose only: `CDX_AxiomAudit.lean:1`, `LatticeRP.lean:6`; **no declaration** |
| `native_decide` | 0 | 0 | none |
| `unsafe` | 0 | 0 | none |
| `implemented_by` | 0 | 0 | none |
| `extern` | 0 | 0 | none |
| `opaque` | 1 | 1 | docstring only (`PTransport.lean:48`); no `opaque` declaration |
| `partial` (word) | 30 | 54 | prose "partial/partially"; no `partial def` |
| `constant` (word) | 324 | 680 | prose "constant(s)" only |
| `ofReduceBool` / `trustCompiler` / `addDecl` | 0 | 0 | none |
| `run_cmd` | 1 | 1 | `CDX_AxiomAudit.lean` only (read-only axiom audit) |
| `run_tac`, `#eval`, `#reduce`, `#check`, `#synth`, `elab`, `macro`, `syntax`, `initialize` | 0 | 0 | none |
| `@[extern` / `@[implemented_by` | 0 | 0 | none |
| `Classical.choice` (term) | 3 | 3 | ordinary code: `Realization5.lean:759`, `MGw_8.lean:140`, plus audit string |
| `#print axioms` | 565 | 2,444 | many files end with axiom reports; `Outline.lean:906-907` |

No declaration-keyword line (`^\s*(private|protected|noncomputable)? (axiom|constant|opaque|unsafe|partial)\s`) occurs. Set-options are benign (`autoImplicit false` in 1,058 files, `linter.unusedSectionVars`, `maxHeartbeats`, etc.); no `debug.skipKernelTC`.

### 2.2 Author's axiom-audit script

`Existence/CDX_AxiomAudit.lean` is a read-only `run_cmd` audit: it collects every declaration in an `allowed` module set and fails with `CDX_UNEXPECTED_AXIOM` unless `Lean.collectAxioms` returns only `propext`, `Classical.choice`, `Quot.sound`. Its `allowed` list names 1,059 of the 1,077 `Existence` modules plus the 24 `UnitA`/`UnitB` modules. It does **not** cover 18 `Existence` files (17 besides itself), notably the 6 Nov repair components: `CCL_1..4`, `CCP_Components`, `CIB_*` (4), `CRS_*` (2), `CUV_*` (3), `CWL_*` (3). Two `CIB` files carry comments such as "No builds are run here under the memory-pressure instruction" / "Final compilation is deferred" (`CIB_ConditionalWard.lean:8`, `CIB_SignedWard.lean:6`). No compile logs or receipts are in the archive, so this audit cannot be replayed statically.

### 2.3 Declarations corresponding to paper items

Paper labels → PDF numbers (from the PDF text): `thm:main` = Theorem 1.1; `thm:main-gap` = Theorem 1.2; `hyp:terminal` = Hypothesis 10.16; `thm:rate` = Theorem 10.18; `s09:prop:seed` = Proposition 10.76; `s03:rem:seed` = Remark 4.44; `s03:cor:twist` = Corollary 4.37.

| Paper item | Lean declaration(s) in archive | Status |
|---|---|---|
| **Theorem 1.1 (Existence)** | `Existence.Main10.thm_main` (`Main10_7.lean:173`); `Existence.MGw.thm_main5` (`MGw_8.lean:189`); **headline `Existence.MGw.thm_main6` (`MGw_9.lean:263`)**; `Existence.WIRx.thm_main7` (`WIRx_2.lean:82`, variant removing six T1 fields); `hrem_of` (`MGw_9.lean:111`); helper `thm_main'`, `thm_main''`, `thm_main'''`, `thm_main4` in `MGw_2/3/5/7`. `MainConclusion` at `Main10_7.lean:135`, `MainInputs6` at `MGw_9.lean:226`, `RGIn` at `MGw_8.lean:87`. | Real theorem term; status `bridge` ("verified from named inputs"); **outline pin is placeholder** (`Outline.lean:735`, `thm_main_outline` `:751`, `:901`) |
| **Theorem 1.2 (Mass gap)** | **None.** `paper_source/gen/companion_sec01.tex` explicitly lists `Theorem~\ref{thm:main-gap}` as "Not used by Theorem~\ref{thm:main}". `Main10_7.lean:5`: "the mass-gap clauses are not on it". | **Absent** |
| **Hypothesis 10.16** (`hyp:terminal`) | **None** (only docstring mention `S10_5.lean:3` saying (E1)/(E4) under `hyp:terminal` are outside the existence path; `companion_sec09.tex` lists it "Not used by Theorem thm:main"). | **Absent** |
| **Definition 10.15** (native long-time decay test) | **None** | **Absent** |
| **Theorem 10.18** (`thm:rate`) | **None** (`companion_sec09.tex` excludes `thm:rate`). | **Absent** |
| **Proposition 10.76** (`s09:prop:seed`) | **None** (`companion_sec09.tex` excludes `s09:prop:seed`). | **Absent** |
| **Corollary 4.37** (`s03:cor:twist`, twist ratios) | **None** (`companion_sec03.tex` excludes `s03:prop:twist`, `s03:cor:twist`, `s03:cor:twist-general`; no twist-ratio definition in Lean). | **Absent** |
| **Remark 4.44** (`s03:rem:seed`, one-cutoff seed) | **None** (`companion_sec03.tex` excludes `s03:rem:seed`). Related partial: `Existence.FixedBox.Dr` (`FixedBox5.lean:80`) defines `D_r(h;S) = 16 log Z_r(S) − log Z_r(2S)`; `fixedbox_d` (`FixedBox6.lean:342`) proves `|D_N − D_K| ≤ (16ℓ_S⁻¹C_S + ℓ_{2S}⁻¹C_{2S})e^{-dK}` under `hT`/`hM`; `fixedbox` (`:388`) and `fixedbox_limits` (`FixedBox7.lean:26`). These are Prop 4.32 clauses (a)-(d) + convergence, status `s03:prop:fixedbox` bridge. | Seed implication **absent**; D_N definition/Cauchy estimate present |
| **Theorem 10.88 / Cor 10.89** (clustering, JW bound) | **None**; no `clustering` occurrence in any Lean file (`mass-gap` only in docstrings). | **Absent** |
| **Wightman reconstruction / Euclidean O(4) covariance / Poincaré** | **None**; 39 `Poincar` hits are the lattice Poincaré lemma (`BlockPoincare`), not Poincaré group. | **Absent** |
| Existence-side OS clauses | `Existence.S10.os_E0` (`S10_5.lean:53`), `os_E0_deriv` (`:98`), `os_E2` (`:117`), `Standing.os_axioms_standing` (`S10_7.lean:83`), `os_space_standing` (`:140`), `nontrivial_ii_standing` (`:181`); joint B₄/translation form `os_i_joint_standing` (`S10_7.lean:119`). | Present, conditional (bridge) |
| General gap-restriction lemma | `Existence.Restriction.restriction_gap` etc. (`Restriction.lean`, imports missing `UnitB.Setting`); `CCP_Components.lean` explicitly: "It is not a theorem that the full analytic construction or its mass-gap seed has been instantiated." | Auxiliary only; not on main path |

No files named `UnitA*` or `UnitB*` are present; the only references are the missing imports listed above.

---

## 3. Verification of SMI-06 claims

### 3.1 "132 results: 80 verified, 44 verified from named inputs, 7 partly formalized, 1 Balaban"

Verified exactly from `outline/build_outline.py` + `outline/dag.json` (my extraction script `extract_registry.py`; output `registry_extract.json`):

- The registry has **153 existence-path items** (`dag.json["existence"]`): 132 results (`kind ∈ {theorem,lemma,proposition,corollary}`: 18 theorems, 73 lemmas, 37 propositions, 4 corollaries) + 21 non-results (16 definitions, 4 assumptions, 1 remark).
- Result status counts: **built 80, bridge 44, partial 7, input 1** (`input` = `s03:thm:balaban`). Matches `EXISTENCE_PATH.md:10` and generated macros `paper_source/gen/leanstatus.tex:155`: `\leanTotal{132}\leanBuilt{80}\leanBridge{44}\leanPartial{7}\leanInput{1}`; paper text `formal.tex:111-121`, `abstract.tex`.
- Status definitions in `formal.tex:60-66`: "The formal development uses no `sorry`, declares no `axiom`, and every pinned declaration depends only on the three standard axioms … The statuses are recorded by hand …; the build checks the Lean declarations that a status points to, not the status itself."
- Gaps in the metadata: (a) `s03:prop:uv` is status `built` but its companion row is `---` (`companion_sec03.tex:25`) and it has no `PIN`/`DEFPIN` entry; its content is in `UVStability.lean` (`uv_compare`, `uv_sum`, `hyp_of_flow`, `trajectory_v`). This is the block making `Outline.lean`'s single open step (`step_33`). (b) 17 repair-component files (plus the audit file itself = 18 files; list in §2.2) lie outside the author's axiom audit and are not in the outline graph; `formal.tex` warns new repair auxiliaries are not automatically certified. (c) 44 bridge results collectively carry named inputs, condensed in `BRIDGE_INPUTS.md` (45 rows including `thm:main`; main kinds **B 16, W 16, P 12, S 1**).

### 3.2 "32 results incl. Theorem 1.1 pinned only as placeholder in outline / trivially-true placeholder"

Verified exactly:

- `build_outline.py:594-595` defines results; `:597-653` defines `DEFPIN`; `:654-656` defines `ALLPIN = {**PIN, **DEFPIN}` and pinned/open blocks; `:755-758` generates `st = " ∧ ".join(f"(∀ _ : type_of% @{n}{univ(n)}, True)" …)` for `x in DEFPIN`; `:795-800` generates the proof `fun _ => trivial`.
- My count: **`DEFPIN` has 50 items = 32 results + 15 definitions + 3 assumptions**. The 32 results (with status): `cor:pairing-convergence` (built), `s03:lem:F3c` (partial), `s03:lem:LH2` (bridge), `s03:lem:LH7` (partial), `s03:prop:fixedbox` (bridge), `s03:prop:increments` (built), `s03:prop:marked` (partial), `s03:prop:pairs` (bridge), `s04:cor:differences` (built), `s04:lem:SP0` (built), `s04:lem:extensive` (bridge), `s04:prop:SP-s` (bridge), `s04:prop:gf` (built), `s04:prop:joint` (built), `s04:prop:local` (built), `s04:prop:msr` (bridge), `s05:lem:PJ` (bridge), `s05:lem:admission` (partial), `s05:lem:jet` (built), `s05:lem:narrow` (bridge), `s05:prop:T123` (bridge), `s05:prop:classical` (bridge), `s05:thm:first21` (bridge), `s06:lem:W` (bridge), `s07:lem:freeward` (built), `s07:lem:pi2p` (built), `s07:prop:freerows` (built), `s07:prop:low` (built), `s07:thm:producer` (built), `thm:continuum-schwinger` (built), **`thm:main`** (bridge), `thm:ward` (bridge). Split: 14 built, 14 bridge, 4 partial.
- All 32 are also in `PIN` (so real declaration lists exist), but `Outline.lean` uses the placeholder branch because `DEFPIN` takes precedence. `Outline.lean` has 151 pins total (139 `PIN` + 50 `DEFPIN` − 38 overlap); `Pinned` has 151, `Steps` has `step_1` (Bałaban) and `step_33` (open block of trajectory/uv/marked/fixedbox).
- Exact quotes (`Existence/Outline.lean`):
  - `:586`: `n_thm_main : Prop`
  - `:735`: `pin_thm_main : P.n_thm_main = ((∀ _ : type_of% @Existence.Main10.MainInputs.{0}, True) ∧ (∀ _ : type_of% @Existence.Main10.MainConclusion.{0}, True) ∧ (∀ _ : type_of% @Existence.Main10.Core.{0,0}, True) ∧ (∀ _ : type_of% @Existence.Main10.IsRGFlow.{0}, True))`
  - `:751`: `theorem thm_main_outline (P : Statements) (hp : Pinned P) (S : Steps P) : P.n_thm_main := by`
  - `:901-902`: `have h_thm_main : P.n_thm_main := by rw [hp.pin_thm_main]; exact ⟨fun _ => trivial, fun _ => trivial, fun _ => trivial, fun _ => trivial⟩` / `exact h_thm_main`
  - `:743-747`: `structure Steps (P : Statements) : Prop where /- block 1: s03:thm:balaban -/ step_1 : … /- block 33: thm:trajectory, s03:prop:uv, s03:prop:marked, s03:prop:fixedbox -/ step_33 : (…) → (…)`
- Paper itself states this (`formal.tex:46-51`): "At the time of this version, 32 results, Theorem~\ref{thm:main} among them, are pinned only to the definitions and structures they use, in the placeholder form (`∀ _ : type_of% @X, True`); their propositions are true by construction, and for Theorem~\ref{thm:main} the outline theorem proves a trivially true proposition. The content of Theorem~\ref{thm:main} in Lean is the theorem `\leanHeadlineName` of Section~\ref{sec:formal-main}…".
- **Interpretation:** the placeholder finding does **not** mean there is no Lean theorem for Theorem 1.1; it means the outline dependency check is vacuous for those 32 results, and the actual content is the separately listed declarations (for Thm 1.1: `Main10.thm_main`, `MGw.thm_main5`, `MGw.thm_main6`, `hrem_of`, etc.). This matches SMI-06 as qualified there.

### 3.3 Ledger SMI-01..07 at a glance

| Claim | Audit result |
|---|---|
| SMI-01 (132 statuses; two named inputs; one-box bound unproved) | Counts and abstract text verified from archive/paper source. Paper source has the quotes; "2/137" is in abstract.sec01/sec03/sec09, not in Lean. |
| SMI-02 (Thm 1.1 conditional on Bałaban + I1 + I2) | Paper statement verified (`sec01.tex` `thm:main`). **Lean theorem is weaker/conditional on much more** (§4.1); does not discharge all non-I1/I2 inputs. |
| SMI-03 (Thm 1.2 under Hyp 10.16; equivalence) | Paper statement verified (`sec01.tex` `thm:main-gap`); **no Lean**. |
| SMI-04 (Hyp 10.16 formulation, equivalent to mass gap) | Paper source `hyp:terminal`, `thm:rate` verified; **no Lean**. |
| SMI-05 (Prop 10.76 one-box sufficiency, unwritten proof of seed; Remark 4.44) | Paper source verified (`s09:prop:seed`, `s03:rem:seed`, `rem:seed-input` "This paper does not prove it"); **no Lean** of Prop 10.76/Remark 4.44; only `Dr`/`fixedbox_d` components. |
| SMI-06 (132 counts; 32 placeholders; repairs not auto-certified) | **Verified exactly** at artifact/registry level, with the `s03:prop:uv` bookkeeping note and no kernel replay. |
| SMI-07 ("does not solve in full", finite-volume/conditional) | Verified in paper source (`sec01.tex:19-23`, abstract) and confirmed by archive scope: no mass-gap/Wightman Lean, existence subsequential. |

---

## 4. Statement fidelity

### 4.1 What the real Lean existence theorem actually says

Headline declaration (`MGw_9.lean:263`, repeated verbatim in `paper_source/gen/mainthm_lean.tex`):

```lean
theorem thm_main6 [T2Space G] [ConnectedSpace G] [Nontrivial G] (B : StandingBase fam ρ Adm)
    [Fintype B.𝔉] [DecidableEq B.𝔉] {n : ℕ} {lb : Existence.BalabanB2.LieBasis ρ n}
    (pkg : Existence.BalabanTheorem.Package lb B.P.L) (R : RGIn pkg)
    (hρ : Continuous (fun g => (ρ g : Matrix (Fin D) (Fin D) ℂ))) (I : MainInputs6 B pkg R hρ)
    (hD : 0 < D) :
    MainConclusion (B.toStanding R.flow) I.to5.to4.toInputs'''.toInputs''.toInputs'.toInputs hρ hD
```

Its typeclass context (from `Main10_6.lean` etc.) is `[Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G] [T2Space G] [ConnectedSpace G] [Nontrivial G]` and `ρ : G →* Matrix.unitaryGroup (Fin D) ℂ` continuous; `StandingBase.faithful : Function.Injective ρ`.

**Conclusion** (`Main10_7.lean:135-171`, `MainConclusion`): fields `trajectory`, `lattice`, `a_word_e`, `a_joint`, `b`, `c_scalar`, `c_ope`, `d`, `f`. Each is literally `type_of% (clause theorem applied to inputs)`:
- `trajectory` ← `Main10_1.trajectory_main I.rg …` (refining family, coupling bounds, UV stability);
- `lattice` ← `Main10_2.lattice_main` (transfer operator eigenbasis, simple vacuum eigenvalue, B₄/translation invariance of μ_N);
- `a_word_e` ← `Main10_2.core_main I.core hρ` (convergence, E0′, E2 product form, E3, Θ/reality, translations, B₄ box sizes, derivative fields, inherited contacts, `os_space_standing`);
- `a_joint` ← `Main10_4.cschw_main I.mem hρ` (joint tempered limits, E0′ bound, B₄ and translation invariance);
- `b` ← `Main10_5.local_main I.LS I.fam5 I.t1 I.f21` (local fields);
- `c_scalar` ← `scalar_pair` (for every real pair `PairCond`: scalar short-distance law + positivity);
- `c_ope` ← `ope_main I.ope i` for `i : I.ope.ι`;
- `d` ← `ward_main I.ward`;
- `f` ← `nontrivial_main` for every test in the class.

**Named-input bundle (transitive; rough field counts from source parse):**

| Structure | Fields | Notes |
|---|---:|---|
| `BalabanTheorem.Package` (`BalabanTheorem.lean:69`) | 25 | clauses (B1)-(B4) on every box/admissible (κ,M); hypothesis, not axiom declaration; (B5),(B6) enter via `I.mem`, not `pkg` |
| `RGIn` (`MGw_8.lean:87`) | 33 | admissible point `p`; `0<γB≤1`, `δ1>0`, `T : TorusData`, `Dd : TwoLoopData`, `H0` data, `hH : ∀ m≥1, HeadInput …`, `ρs,kρ,A₁,A₂,c,κ,R₀,Aco,Acop,a,bh`, positivity fields, `hcG : 0 < Heat.cG a * log L`, **`hβB : 0 < p.b4c.βB`** (not guaranteed by printed (B4); `Main10_1.lean` notes βB=0 is allowed by (B4)) |
| `MainInputs6` (`MGw_9.lean:226`) | 11 | `msrc`, `mem`, `LS`, `hn`, `fam5`, `t1`, `f21`, `scal`, `cG`, `ope`, `ward` |
| `MSRConsts` (`Main10_4.lean:59`) | 24 | marked-construction constants + 9 positivity/inequality fields |
| `MSRMember` (`Main10_4.lean:114`), one per cutoff in `mem : Members'` | 52 | geometry, `MarkedConstr`, `hSP` (Condition (SP)), `hbase`, `hsmall` (B5/B6 step), `BE`/`hb₁`, `LF`/`hcost`/`hres` (B6 large-field named inputs), `hfac`, `hcard`, `ch` (chart), `hS`, `hadm`, `T : Terminal`, `huv : UVmod`, `hratio`, `hcells` |
| `LocalSetting` (`Main10_5.lean:61`) | 7 | `n`, `Gc : ColourSchur.CompactSimple n`, `R : LieRep n D Gc G`, `hR : R.ρ = ρ`, `hT : TrLift R`, `hc : R.Connected`, `hexp : ExpMem R` |
| `T1In` (`Main10_5.lean:74`) | 19 | constants of `s05:prop:T123`(T1) |
| `First21In` (`Main10_5.lean:98`) | 57 | operator data of `s05:thm:first21` (all (T1),(T2),(T3) fields) |
| `ScalarCutoff` (`Main10_3.lean:87`) | 12 | `K,hK,cG,hcG,E1,r₀,hr₀,Cbox,hCbox,WN,hfam,hW` - at-cutoff scalar law and Gaussian limit as hypotheses |
| `OPEData` (`Main10_3.lean:138`) | 26 | index set `ι`, `xR/xC/xM` cutoff values + limits + estimates (`hR,hC,hM`) as fields |
| `WardIn''` (`MGw_9.lean:168`) | 10 | `Prb,Ctx,B0,ft,LM,RM,hκsym,cal,rest,p3`; `rest : HypRest''` = 19 Prop fields (`MGw_9.lean:142`); `cal : CALIn` = 95 fields (`Main10_6.lean:48`); `p3 : P3Inputs` = 52 fields (`Ward7_6.lean:46`); `RM : RemModel` = 20 fields; `B0 : WardBase0` = 15 fields |
| `Members'`/`Members` | 1+4 per `mem` | `mem : ℕ → MSRMember`, `hN`, `hℓ`, `hβ`, `hL` |

So `thm_main6` is **not** "paper Theorem 1.1 with only Bałaban + (I1),(I2)". The paper's own `formal.tex:125-140` admits it: hypotheses include "the setting … a finite set 𝔉", "(B1)-(B4) … the package pkg, the inputs R of Theorem thm:trajectory … and a structure I of named inputs, one field for each input that the cited results still take. Parts (B5) and (B6) enter through I …". The paper's claim that discharging all named inputs yields Theorem 1.1 with Balaban (B1)-(B6) as only hypothesis is consistent, but the formal theorem itself is a composition of clause theorems each carrying many bridge inputs; the registry's named-input list (`BRIDGE_INPUTS.md`) is the authoritative count.

### 4.2 Clause-by-clause fidelity vs paper Theorem 1.1 and standard notions

| Paper Theorem 1.1 clause | Lean formal statement | Fidelity assessment |
|---|---|---|
| **Setting:** compact connected Lie group G with simple Lie algebra, faithful continuous unitary ρ, block factor L, h≥h_F, admissible countable set 𝔉 of scalar marks containing O_s, sides ℓ_N∈2M_Bℕ, ℓ_N→∞ | `G` compact connected Hausdorff second-countable topological group; faithful continuous unitary `ρ`; `Standing` has `P : LocParams` (`L`, `MB` odd), finite `𝔉 : Type` with `Countable`/`Fintype`, `marks : 𝔉 → ScalarMark fam ρ`, `Adm`, `Os`; `Family5`/`Dictionary5` provide gauge-invariant curvature polynomials separately; `LocalSetting` supplies `CompactSimple n`, `LieRep`, `TrLift`, `Connected`, `ExpMem` as inputs. | **Conditional/custom group notion.** No Mathlib Lie-group/simple-Lie-algebra structure; `CompactSimple` is a custom structure constants record (`ColourSchur.lean:34`: `f`, anti/skew, adjoint irreducibility, nonabelian) attached to `G` via `LieRep`. The simple-Lie content is assumed in `MainInputs6.LS`. **Finite 𝔉** in the theorem vs paper's countable 𝔉 (`formal.tex:135-136` acknowledges). `Os` is an abstract element of 𝔉, not tied in the conclusion to the Wilson-action/curvature density formula. |
| **(a) Euclidean Schwinger distributions:** convergence to tempered distributions, E0′ growth, E2 reflection positivity, E3 symmetry; translations; B₄ covariance with tensor laws; derivatives; inherited contact extension | `Main10_2.core_main` + `Standing.os_axioms_standing` (`S10_7.lean:83`): convergence of word limits `SN→Slim`; E0′ `‖Slim(mono m)‖ ≤ B·prodQ k m`; E2 for words `P_j∈Apos`; E3 permutation symmetry; Θ-reality; translations `τY`; `L k (b.σ μ)=L k μ` (B₄ box preservation); `Slim_deriv`; `Slim_inherited`. `a_joint` (`Main10_4.cschw_main`) gives tempered joint distributions with `exp(Bj Au)(n!)^11 Q_{31n}` bound and `S_n(τ_y(b·F))=S_n(F)` for all `y∈ℝ⁴,b∈B₄`. | **Matches the paper's clause (a)**, with details: B₄ covariance is in the joint form (`bact`), while `core_main` alone only records box preservation; full OS E1 continuous O(4) covariance and E4 clustering are **not** claimed (they require Hypothesis 10.16 in the paper too). Relative to the Clay target, this is weaker than OS/Wightman axioms: no E1, E4, no Wightman reconstruction. |
| **(b) Local fields:** V_d finite dim; O↦O_N linear, finite lower mixing, gauge-invariant bounded local; B₄-intertwining; derivative/normal-product compatibility; frame of 21 curvature bilinears; O_s not mixed; Schwinger distributions of dictionary match (a) | `Main10_5.local_main` (`Main10_5.lean:174`): finite-dimensional `V d`, `V 1..3=0`, `finrank V 4=21`, `V 4 = span FF`; `lf_jet` no-mixing jet projection `P_{≤d}W_O=O`; `fieldD_eq` finite lower mixing `∑_{4≤w≤d} a^{-w}realV(Zplus d a O)−cO`; bounded; gauge invariant; local; linear up to centring; `deriv_jet`; `normal_product`; `s05_prop_T123`(T1); `first21_flow` frame bounds. `LFw_3.local_fields` additionally pins `frame_basis`, `lf_ii`, `lf_iv` but says (`LFw_3.lean:47-49`) it is "(i), (ii), (iii) (without the `B₄`-intertwining of `Z` and the reference normalization) and (iv)". | **Classical geometry faithful** (`Dictionary5.V`/`Family5` are standard invariant multilinear forms of `D…F`); **formal omissions** relative to paper clause (b): (1) `LFw_3.lean:47-49` explicitly omits B₄-intertwining of `Z` and reference normalisation; (2) `MainConclusion.b` is only `local_main`, not `LFw.local_fields`, so it omits `LFw.lf_iv` (clause (iv) linking to (a)), `frame_basis`, `lf_ii`, and does not state scalar-line non-mixing or pseudoscalar/traceless membership (though `LFw.pseudo_mem/tless_mem` exist and are pinned in Outline for `thm:local-fields`); (3) `Family5.Inputs` takes `Za`, `Zplus`, `cO`, `c4`, `cs` as arbitrary data with no B₄-equivariance constraints. |
| **(c) Short distances:** scalar law `S(O_s(f1,r);O_s(f2,r)) = ḡ(r)^4 r^{-8}[3 dim g/π⁴ ∬ f1f2/|x-y|⁸ + o(1)]`, `ḡ(r)^-2 = c_G log(1/r)+h`; OPE with prescribed singularities/logs every order in running coupling, finite-order matching | `Main10_3.scalar_main` from `ScalarCutoff D`: `∃ o→0, Sc = gbar S.h D.cG r ^4 * (r^8)⁻¹*(I+o r)`; alternate form `((D.cG*log(1/r))^2)⁻¹ r^-8 I (1+o')`; positivity for nonnegative separated tests with `I = Ilead dimg f1 f2 = 3 dimg/π⁴ ∬ f1 f2 / r2^4`; `gbar h cG r = (h + cG log(1/r))^{-1/2}` (`Scalar6_4.lean:39-45`). `ope_main` from `OPEData O`: limit bounds `|xR0| ≤ Cn 2^n gbar^n Gr`, `|xC0| ≤ BC`, `|xM0| ≤ Ck 2^{k+1} gbar^{k+1} Bk`. | **Formula structure matches**, but: (1) **`c_G` is an arbitrary positive input** (`ScalarCutoff.hcG : 0 < cG`), not tied to the nonabelian one-loop coefficient `11N_ρC_A/(24π²T_ρ)`; no Lean formula for that coefficient exists (`Heat.cG a = a*11/(48π²)` is a different heat-trace coefficient). The paper's clause (c)/(f) "nonabelian coefficient c_G ∝ C_A ≠ 0" is not encoded. (2) The entire scalar convergence law (`AtCutoff`, Gaussian limit) is assumed in `ScalarCutoff`; `OPEData` assumes the cutoff estimates/limits, so OPE matching is not independently constructed or compared to perturbative coefficients. (3) `PairCond` requires supports separated by `σ0>0` (`r2(x−y)≥σ0²`) and real nonnegative continuous compactly supported tests; paper same. |
| **(d) Stress tensor:** symmetric dim-4 tensor in curvature frame; Ward identity on every probe of every scalar-sector list; conservation; translations; nonzero | `Main10_6.ward_main (W : WardIn)` (`Main10_6.lean:323`): ∃ probes `πc`, `c`, index contact `K`, `Tmap c` symmetric/equivariant; Ward identity (`c ⬝ Mlim π = B K π`); separated conservation; flux normalization `−∑ S[χ d f]`; nonzero on `p3 r` for small r; lattice approximation + invertibility bound. `WardIn''` feeds `FT` from `hrem_of`, `CAL` from `CALIn`, 19 `HypRest''` Prop fields, `P3Inputs`, `RemModel`. | **Statement matches paper structure**; conditional on enormous named-input structures (`CALIn` 95 fields, `P3Inputs` 52, `HypRest''` 19, `RemModel` 20, `WardBase0` 15, `FTIn`, `REM/Ward`). This is the paper's (I2)-dependent clause, but Lean assumes many more Ward/pairing inputs than I2. No unconditional stress tensor theorem. |
| **(e) Hilbert space and Hamiltonian:** completion ℋ, separable, Ω=[1]; semigroup e^{−tH} strongly continuous self-adjoint contractions, H≥0, HΩ=0; spatial translations e^{ia·P} unitary strongly continuous; P_i self-adjoint commuting with H, annihilating Ω | `Standing.os_space_standing` (`S10_7.lean:140`): `SeparableSpace H`, `‖Ω‖=1`, `⟨Ω,[P]⟩=Slim P`; `T t` maps `[P]→[τ_{te0}P]`, `‖T t‖≤1`, `IsSelfAdjoint`, `IsPositive`, `T 0=id`, semigroup law, strong continuity in `t:NNReal`, `T t Ω=Ω`; `U a` unitary, group law, continuous, commutes, fixes Ω, commutes with T; `S(ΘA·τ_yB)=⟨[A], T t (U a [B])⟩`. `S10_4.lean:14` docstring: "… as H is through its semigroup (Mathlib has no Stone theorem)". | **Faithful at semigroup/group level**, but **formal statement omits the unbounded generators `H`, `P_i`, the operator inequalities `H≥0`, `HΩ=0`, and the spectral statement**; these are only implicit in `T t` positivity/fixing Ω. This is a standard Mathlib limitation, but a literal statement-fidelity difference vs paper clause (e). |
| **(f) Nontriviality:** Ω⊥≠{0}; not free gauge theory; logarithmic factor `(c_G log 1/r)^-2` with nonabelian `c_G ∝ C_A ≠0`; no constant renormalisation removes it | `Main10_3.nontrivial_main`: for `f` with `supp f ⊆ B(y,1)`, `y₀>1`, `(Θf,f)` satisfying `PairCond`, the centred `v_r=[O_s(f_r)]−S(O_s(f_r))Ω ∈ Ω⊥ ∩ H0` for all r>0, nonzero for small r, `(ℂ ∙ Ω)ᗮ ≠ ⊥`; and `∀ lam≠0, ¬∀ᶠ r, lam² r⁸ S(O_s((Θf)_r);O_s(f_r)) = Cst`. `c_scalar` gives scalar law. | **Nontriviality/Ω⊥ and non-homogeneity match**; the specific claim `c_G ∝ C_A ≠0` is not proved (arbitrary positive cG input, §c above). `Nontriviality` also depends on `ScalarCutoff` named inputs; paper's clause (f) says no input beyond Balaban; in Lean it is `bridge`. |

**Net:** the Lean theorem faithfully mirrors the *paper's* existence-path clauses at the level of structure, up to documented omissions above. It is **not** a formalisation of the Clay target: even the paper's existence theorem gives only a subsequential limit, lacks continuous rotation covariance/E4/Wightman without Hypothesis 10.16, and depends on Bałaban + (I1),(I2); the Lean theorem additionally depends on the entire bridge-input bundle and uses custom group/Lie definitions.

### 4.3 The mass-gap half is not formalised

Evidence:
- No Lean declaration for `thm:main-gap`, `hyp:terminal`, `thm:rate`, `s09:prop:seed`, `s03:rem:seed`, `s03:cor:twist`, `thm:mass-gap`, clustering, Wightman, Poincaré covariance, or spectral gap. Searches for `10.16`, `10.76`, `10.18`, `4.37`, `4.44`, `2/137`, `3425`, `3416`, `0.99817`, `Hypothesis`, `Wightman`, `clustering`, `spectral gap`, `twist ratio` return no formal declarations. `hyp:terminal` appears once in a docstring (`S10_5.lean:3`) saying (E1)/(E4) under it are outside the existence path. `Poincar` hits are `BlockPoincare` (lattice Poincaré lemma).
- `companion_sec01.tex`: "Not used by Theorem thm:main: Theorem thm:main-gap, remark s01:rem:inputs." `companion_sec09.tex` excludes `Definition s09:def:test`, `Hypothesis hyp:terminal`, `Theorem thm:rate`, `Proposition s09:prop:seed`, `Theorem thm:mass-gap`, `Corollary s09:cor:jw` and dozens of terminal/Dobrushin/thermal statements. `companion_sec03.tex` excludes `Proposition s03:prop:twist`, `Corollary s03:cor:twist`, `s03:cor:twist-general`, `s03:prop:trace-seed`, `s03:rem:seed`, etc.
- Present near the mass-gap material:
  - `FixedBox5.lean:80` `def Dr (S : ℕ) [NeZero S] (r : ℕ) (h : ℝ) : ℝ := 16 * Real.log (Zr ρ F L S r h) - Real.log (Zr ρ F L (2*S) r h)`; `Zr = partition` (periodic Wilson partition function on side S·L^r torus at β_r(h)).
  - `FixedBox6.lean:342` `fixedbox_d` from `hS`/`h2S` log-`Ir` bounds gives `|D_N−D_K| ≤ (16ℓ₁⁻¹C₁+ℓ₂⁻¹C₂)e`; `fixedbox` (`:388`) proves Prop 4.32 clauses (a)-(d) + convergence under `FixedData`, `hT` (`TerminalBounds`), `hM` (`Matched`); `fixedbox_limits` (`FixedBox7.lean:26`). These are `s03:prop:fixedbox` (`bridge`) with named inputs (not `s03:rem:seed`).
  - `Restriction.lean` general operator gap-restriction lemma imports missing `UnitB.Setting`; not on Theorem 1.1 path.
  - `CCP_Components.lean:1-5`: "It is not a theorem that the full analytic construction or its mass-gap seed has been instantiated."
- **Therefore the answer to "Does the Lean theorem prove the actual conditional implication `D_N ≤ 2/137 ⇒ mass gap`?" is no - it is neither proved nor stated.** The Lean archive has zero declarations for `D_N ≤ 2/137`, the twist ratios, Hypothesis 10.16, Theorem 10.18, or any mass-gap/Hamiltonian-spectrum statement. The paper's conditional implication (`Lemma 10.75`, `Proposition 10.76`, `Remark 4.44`) exists only as human proof in the PDF/LaTeX. Note also that the actual Lean statement of `thm:main6` is existence-only (plus `s10` OS clauses), and its `Outline.lean` placeholder for `thm:main` is trivially true; neither is a mass-gap statement.

### 4.4 Standard-object fidelity summary (WP0 checklist mapping)

| WP0 checklist item | Smith Lean status |
|---|---|
| 1. "Compact simple gauge group" standard Lie-theoretic notion | **Custom**: `CompactSimple n` structure constants + `LieRep`/`TrLift`/`Connected`/`ExpMem` as named inputs; no Mathlib Lie group. Theorem typeclass context only topological compact connected group + faithful unitary rep. |
| 2. Axioms at least as strong as Wightman/OS | **No**: only partial OS E0′,E2,E3, translations/B₄ + semigroup Hilbert space on existence path; E1/E4/Wightman absent (even in paper until Hyp 10.16); no Wightman axiom schema formalised anywhere. |
| 3. Field ↔ gauge-invariant polynomials in F/derivatives | **Classical dictionary formalised** (`Dictionary5`, `Family5`), quantum renormalised fields conditional on `Family5.Inputs`/`First21In`; B₄-intertwining and reference normalisation documented omitted (`LFw_3.lean:47-49`); scalar O_s not tied to Wilson density in theorem. |
| 4. Short-distance AF/OPE/stress tensor | Scalar law formula present but `c_G` arbitrary positive input; OPE and stress tensor are named-input schemas (`ScalarCutoff`, `OPEData`, `WardIn''`) with conclusions conditional; no comparison to perturbation theory. |
| 5. Mass gap spectral statement + clustering consequence | **Absent**. No H generator/spectrum; no gap; no clustering. Only semigroup contraction. |
| 6. Non-triviality | Partly present (`nontrivial_main` non-homogeneity, Ω⊥≠{0}) conditional on scalar inputs; nonabelian coefficient identity not encoded. |
| 7. Correct quantification of G, a→0, infinite volume, Δ | Subsequential extraction along one RG family; finite mark set; no Δ; no uniformity in G beyond fixed `LS` data; `D_N`/gap not formalised. |
| 8. Provenance of definitions | All definitions are project-local (though many are mathematically standard); no definition comes from Mathlib for Lie group/OS/Wightman. |

---

## 5. Assessment: what we can bank for WP2, what to formalise, build/CI feasibility

### 5.1 What is bankable from this Lean companion

1. **Provenance + map**: verified archive (Zenodo MD5), 1,077-file inventory, `outline/dag.json` + `build_outline.py` status registry + `EXISTENCE_PATH.md` + `BRIDGE_INPUTS.md` (though registry statuses are author-reported, they are a precise map of paper result → Lean declarations → named inputs). Useful for WP1/WP2 planning and for auditing other claims.
2. **Definitions / small lemmas that could be reused after recovering the base library or reconstructing minimal stubs**:
   - Fixed-box defect: `FixedBox5.Dr` (`D_r(h;S) = 16 log Z_r(S) − log Z_r(2S)`), `FixedBox6.Dr_eq`, `fixedbox_d`, `fixedbox`, `FixedBox7.fixedbox_limits`; these match Prop 4.32(d) and the Cauchy tail behind Remark 4.44 (under `hT`/`hM` inputs).
   - Existence-side interface: `S10_5.os_E0/os_E2`, `S10_7.os_axioms_standing/os_space_standing`, `Scalar6_4.gbar/AtCutoff`, `Dictionary5.V/V_four/finrank_V_four`, `Marks.ScalarMark` (stencil polynomial + M1-M3).
   - Engineering pattern: `Outline.lean` + `build_outline.py` generator demonstrates a paper-to-Lean dependency map, but also warns that placeholder pins make `thm_main_outline` vacuous; we should not adopt placeholder pins in WP0/WP2 without an explicit "unformalized" flag.
3. **Nothing else for the mass-gap reduction**: no `D_N ≤ 2/137`, no twist ratio, no Hypothesis 10.16, no native long-time decay, no gap/spectrum/clustering/Wightman. `UnitA`/`UnitB` names hint the author may have an unreleased mass-gap unit; request the full repository if possible (see §5.3).

### 5.2 What WP2 would have to formalise ourselves

Assuming WP2 chooses the Smith reduction as candidate (compare also the cube estimate and conditioned-variance reduction):

1. **Setting and definitions**: compact simple G + faithful unitary rep (using WP0 frozen definitions, not Smith's custom structures); periodic Wilson lattice measure and `Z_N(h;ℓ)`; admissible sides `ℓ_0 ∈ 2M_Bℕ`, dyadic family `ℓ_N = 2^{j_N}ℓ_0`, `N·2^{-j_N}→0`; `D_N(h;ℓ_0)=16 log Z_N(ℓ_0) − log Z_N(2ℓ_0)`; native transfer matrix / Hamiltonian gap `Δ_N`; cutoff correlations `C_{N,P}(t)`; Definition 10.15/Hypothesis 10.16; spectral gap and unique vacuum; exponential clustering.
2. **The implication chain** (human proof only in Smith §10; must be re-derived line-by-line per WP2): `D_N ≤ 2/137 (N≥K)` + dyadic sides ⇒ uniform gap `≥ ℓ0^{-1} log(3425/3416)` via Lemma 10.75/Prop 10.76 ⇒ Hypothesis 10.16 ⇒ `ker H = CΩ`, `spec H ⊂ {0}∪[m,∞)` (Theorem 10.18) ⇒ clustering (Theorem 10.88/Cor 10.89). Also `Remark 4.44` one-cutoff propagation (`D_K ≤ 3/274` + `C_B e^{-dK} ≤ 1/274` ⇒ `D_N ≤ 2/137`), and optional Cor 4.37 twist-ratio consequence.
3. **Spectral theory bridge**: Smith Lean only has a self-adjoint contraction semigroup `T t`; we need either a definition of gap directly for `T` (`‖T t (1−P_Ω)‖ ≤ e^{-mt}`) or a Stone/generator construction (`H = -d/dt|_0`) and the equivalence to `spec H`; plus vacuum uniqueness.
4. **OS/Wightman layer** if WP2 claims the actual Clay theorem: Wightman axiom schema, OS reconstruction, E1 continuous O(4) covariance, E4 clustering, field-content/OPE/stress-tensor formalisation; not in Smith Lean at all.
5. **Discharging or explicitly naming inputs**: if reusing Smith's existence theorem, either formalise the 44 bridge results' named inputs (large) or take them as explicit hypotheses and compare with the paper's I1/I2; and note his `RGIn` extra `0<β_B`. For an independent WP2 reduction, define our own minimal hypothesis statement (fixed-box defect for all N≥K) and avoid the Smith bundle entirely.

### 5.3 Build/CI feasibility

**As uploaded: not buildable.** Reasons:
- No `lakefile`/`lean-toolchain`/`lake-manifest.json`; `build.py` is a per-file Windows `.exe` + `LEAN_PATH` script (uses `;` separator) requiring an existing `[local path]` tree with Mathlib+9 packages prebuilt.
- 13 external modules imported by `Existence/` files are absent (`Native*` 11 + `UnitB.Setting` + `UnitB.Thermal`); 5 more only in `CDX_AxiomAudit.lean`. `UnitA/UnitB` are not included; `UnitB.Thermal` defines `reflJoint` used by `LatticeRP.lean`, `UnitB.Setting` defines `Transfer`/`GapAt` used by `Restriction.lean`; `NativeRectangularWilson` supplies the actual lattice/Wilson measure types used everywhere.
- 18 files outside the axiom audit; some Nov 6 repair files note compilation deferred. Combined digest not reproduced.
- No `.olean`, `.log`, or `.receipt.json` included; the "verified/standard axioms" claims are therefore not machine-checkable from the archive alone.

**Feasible later only with full sources + proper pinning.** A build/CI plan:
1. Obtain from author/repository the missing `Native*`, `UnitA`, `UnitB` sources and exact dependency pins (`lake-manifest.json`), or reconstruct minimal `Workhouse.Native*` base modules from scratch (large: Wilson partition function, transfer operator, Haar/Wilson types). At minimum, `UnitB.Setting`/`UnitB.Thermal` are small operator/lattice-RP modules; `Native*` are substantial.
2. Create a Linux Lake project pinned to Lean `v4.34.0-rc1`, Mathlib commit `1f29011071772620f612bf5a06433775f06067b8`, and package commits from that Mathlib's manifest; fetch Mathlib olean cache (`lake exe cache get`) and compile 1,077 project modules with warnings-as-errors.
3. Disk/RAM estimate: Mathlib source + cache + `.lake` build typically several GB to ~10+ GB; project `.olean`s for 1,077 modules (many importing all of Mathlib) add ~1-3 GB; run on a Linux CI runner with ≥20-30 GB disk and ≥16 GB RAM (the current local disk has ~13 GB free, so local build is tight; prefer remote CI). Time: likely hours, parallelisable; without author base modules it cannot complete.
4. Verification targets for CI: `#print axioms` on `Existence.MGw.thm_main6`, `Main10.thm_main`, `FixedBox.fixedbox_d`, `S10.os_axioms_standing`, `S10.os_space_standing`; independent comparator/kernel check; confirm `s03:prop:uv` declarations/pin; check `Outline.lean` placeholder semantics explicitly.

---

## 6. Audit artifacts in this directory

- `archive/lean_companion_sources.tar.gz`, `archive/paper_source.tar.gz`, `archive/Smith_Yang-Mills_construction_2026-11-09.pdf` (MD5-matched to Zenodo);
- `archive/lean_companion/` (1,084 files extracted; read-only analysis), `archive/paper_source/` (31 files);
- `zenodo_record_24094978.json`, `zenodo_record_24094979.json` (API metadata);
- `extract_registry.py`, `registry_extract.json` (status/pin extraction from `build_outline.py`/`dag.json`);
- `static_token_audit.txt` (grep log);
- `SMITH_LEAN_AUDIT.md` (this report).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
